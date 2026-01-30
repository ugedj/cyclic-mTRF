function  [accepted,rAll,rAll_val,modelAll]= GPU_mtrf(stim_data,neural,neural_ICA,conf_model,jj)

%% The optimized  mTRF model is currently implemented as a CPU function, 
% but could be transferred to the GPU  

%12.11.2025 KD


%% setup the local variabesl 
conf_model.fs=neural.fs;
[index,index_pi,S_ID,S_ID_l]= get_label(stim_data,conf_model,jj);
[stim_data.(S_ID),sobs,neural.data{index},accepted,sobs_perm] ...
    = kdpartition2(stim_data,...
                    neural, ...
                    index, ...
                    index_pi, ...
                    S_ID_l, ...
                    conf_model);
[xlag,y,r,err,M,Cxxi,Cxyi,mix]...
    = setup_GUPU_variabels( stim_data.(S_ID), ...
                            neural.data{index}, ...
                            neural_ICA, ...
                            S_ID, ...
                            conf_model);
% translating times  into seconds  
tmin=conf_model.tmin/1000;
tmax=conf_model.tmax/1000;

%translating times  into sampels 
fs=conf_model.fs;
index_tmin=floor(tmin*fs);
index_tmax=ceil(tmax*fs);

nlags=index_tmax-index_tmin +1;
lambda=conf_model.lambdas;

scale=size(sobs,2)/size(sobs_perm,2);
full_shuffelflag= ~sum(conf_model.perm_fixed_channel);
index_folds=unique(sobs);
index_folds=sort(index_folds(index_folds~=0));

yt=y(sobs==-1,:);
xt=xlag(sobs==-1,:);
% selecting the permuation models 
  switch conf_model.perm_type
        case 'local_shuffel'
              kd_get_sobs_permt=@kd_get_sobs_perm;

        case 'cycel'
                kd_get_sobs_permt=@kd_get_sobs_perm_cycel;
                
       
       case 'nan'
                kd_get_sobs_permt=@kd_get_sobs_perm_nan;
  end


  stats=struct;
%% looping permutations 
for i_perm=1:conf_model.perm_N
    % setup for each i
    [sobs_permt,fixed]= kd_get_sobs_permt(sobs_perm(i_perm,:), ...
                                           scale, ...
                                           sobs, ...
                                           conf_model.perm_fixed_channel, ...
                                           nlags, ...
                                           1);
    [Cxxi,Cxyi]=olscovmat_V3(xlag,y,sobs,sobs_permt,fixed);
   %% Selecting the type of regularization method
    
    switch conf_model.lambdas_mode 
        %% numerical simulation 
        case 'simulation'
        bestLambda= conf_model.lambdas_best.(S_ID);
        %% corssvall
        case 'cross_validation'
            ii=0;
            rt=[];
            for i = index_folds(index_folds>0)
                ii=ii+1;
                % Training set
                   a=(conf_model.folds-1)/(conf_model.folds-2);% scale fix 

                   Cxx =a*squeeze(sum( Cxxi(logical((index_folds~=-1).* ...
                       (index_folds~=i)),:,:),1)) ;
                   Cxy =a*squeeze(sum( Cxyi(logical((index_folds~=-1).* ...
                       (index_folds~=i)),:,:),1)) ;
                    xtt=[];
                for j = 1:size(lambda,2)
                    % Fit linear model
                    w = (Cxx + lambda(j)*M)\Cxy;
              
                    % Predict output
                    
                    %shuufel channel
                    xtt(:,~fixed)=xlag(sobs_permt==i,~fixed);
                    %fixed cahnnel
                    xtt(:,fixed)=xlag(sobs==i,fixed);

                    pred = xtt*w;
                    ytt=y(sobs==i,:);
                    %%Evaluate performance
                    
                    errt=[];
                    [rt(ii,j,:),errt(ii,j,:)] =...
                        mTRFevaluate(ytt,pred,...
                        'corr','Pearson','error','mse');
                end
            end   
            %find otimal hyper perpamiters      
            stats.r(i_perm,:,:,:) =rt;
            [~,bestLambda] = 
            max(squeeze(mean(mean(stats.r(i_perm,:,:,:),2),4)).');
          
    end
    
    %mTRFtrain
    Cxx =squeeze(sum( Cxxi(index_folds~=-1,:,:),1)) ;
    Cxy =squeeze(sum( Cxyi(index_folds~=-1,:,:),1)) ;
    w = (Cxx + lambda(bestLambda)*M)\Cxy;

    xt(:,fixed)=xlag(sobs==-1,fixed);
    xt(:,~fixed)=xlag(sobs_permt==-1,~fixed);

    pred=xt*w;

    [r(i_perm,:),err(i_perm,:)] =...
        mTRFevaluate(yt,pred,...
        'corr','Pearson','error','mse');

    if i_perm==1
         
         model.conf=conf_model;
         modelAll = model;
    end
end

%% Configuring output.

    rAll_val=r;
        switch conf_model.lambdas_mode
            case 'cross_validation'
              rAll=reshape(mean(stats.r(:,:,:,:),2),size(stats.r,1,3,4));
            otherwise
                rAll=r;
        end

end








