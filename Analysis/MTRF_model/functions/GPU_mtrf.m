function  [accepted,rAll,rAll_val,modelAll]= GPU_mtrf(stim_data,neural,neural_ICA,conf_model,jj)

%% The optimized  mTRF model is currently implemented as a CPU function, 
% but could be transferred to the GPU  

%12.11.2025 KD


%% setup the local variabesl 
conf_model.fs=neural.fs;
[index,index_pi,S_ID,S_ID_l]= get_label(stim_data,conf_model,jj);
[stim_data.(S_ID),sobs,neural.data{index},accepted,sobs_perm,conf_model.inv_gram_matrix] ...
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


% selecting the permuation models 
  switch conf_model.perm_type
        
      
            case {'cycel_val','cycel_val_indep'}
           
            lags=[index_tmin:index_tmax];
            
            x=stim_data.(S_ID).';
            xp1=x(end-size(lags,2)+1 :end,:);
            xp2=x(1:size(lags,2),:);            
            x=[0*xp2;xp1;x;xp2;0*xp1];
            

            yp1=y(end-size(lags,2)+1 :end,:);
            yp2=y(1:size(lags,2),:);            
            y=[0*yp2;yp1;y;yp2;0*yp1];
            

            fixed=conf_model.perm_fixed_channel;
          
            
            
            val_idex=sum(abs(x(:,~fixed)),2)~=0;
            xv=x(val_idex,~fixed);

            if sum(val_idex)/size(x,1)>0.5
                error( "Warning:An unusually high number of events detected, which will result in slow value permutation performance ")
            end

            
            %xv=repmat(xv,1,nlags);


            xlag= lagGen(x,lags,1,1); 

            xi=val_idex*~fixed;
            r_index=logical(lagGen(xi,lags,1,1));

            r_index(:,1)=false;

           


            sobs= cat(2,zeros(1,2*size(lags,2)),sobs,zeros(1,2*size(lags,2)));


            yt=y(sobs==-1,:);
            sindex = round((0 : conf_model.perm_N)/(conf_model.perm_N)* size(xv,1))+1;

            sobs_permt=sobs;

            kd_get_sobs_permt=@kd_get_sobs_no_perm;
      
            switch conf_model.perm_type
                case'cycel_val_indep'
                    switch conf_model.corr_correction_mtrf_replace
                        case {'replace-dep-val','replace-dep-val-multi'}
                        index_indep=logical([1,repmat(conf_model.perm_shuffel_channel,...
                                1,size(lags,2))] );
                        case 'append'
                        index_indep=logical([1,repmat(conf_model.perm_shuffel_channel,...
                                1,size(lags,2))] );
                            
                        otherwise
                            index_indep=logical([1,repmat(conf_model.independent_channel,...
                                1,size(lags,2))] );
                            
                           
                    end 
                    xlagt=xlag;
                    
            end
      
      
      case 'local_shuffel'
              kd_get_sobs_permt=@kd_get_sobs_perm;
              yt=y(sobs==-1,:);
              xt=xlag(sobs==-1,:);

        case 'cycel'
                kd_get_sobs_permt=@kd_get_sobs_perm_cycel;
                
                yt=y(sobs==-1,:);
                xt=xlag(sobs==-1,:);
       case 'nan'
                kd_get_sobs_permt=@kd_get_sobs_perm_nan;
                yt=y(sobs==-1,:);
                xt=xlag(sobs==-1,:);
  end


  stats=struct;
%% looping permutations 

if ~isfield(conf_model,'r_t_flag')
    conf_model.r_t_flag= false;
end
if ~isfield(conf_model,'r_t_chan_flag')
    conf_model.r_t_chan_flag= false;
end

for i_perm=1:conf_model.perm_N
    % setup for each i

            switch conf_model.perm_type
        
            case 'cycel_val'
                   sobs_permt=sobs;
                
                fixed=logical(ones(1,size(xlag,2)));
                 xlag(r_index)=repmat(cat(1,xv(sindex(i_perm):end,:),...
                                                xv(1:sindex(i_perm)-1,:)),...
                                                1,size(lags,2));

             case 'cycel_val_indep'
                xlagt(r_index)=repmat(cat(1,xv(sindex(i_perm):end,:),...
                                                xv(1:sindex(i_perm)-1,:)),...
                                                1,size(lags,2));


                if strcmp(conf_model.corr_correction_mtrf_replace,'replace-dep-val-multi')
                    pred=[];
                    for i_sub=1:size(conf_model.w_red_L,2)
                        pred=cat(2, pred,xlagt(:,index_indep)*conf_model.w_red_L(i_sub).(S_ID_l{1}));
                    end
                else
                        pred=xlagt(:,index_indep)*conf_model.w_red.(S_ID_l{1});
                        % fixed 8.7.2026 permuation now also aplies to the non
                        % predictions 
                end
            


                xperm= x ;
                xperm(logical(xi))=cat(1,xv(sindex(i_perm):end,:),...
                                                xv(1:sindex(i_perm)-1,:));
                switch conf_model.corr_correction_mtrf_replace              
                    case 'remove'
                        xstim= xperm;     

                    case 'replace-indep'
                        xstim=cat(2,xperm(:,~conf_model.independent_channel),pred);
               
                    case 'replace-dep'
                        xstim=cat(2,xperm(:,conf_model.independent_channel),pred);
                    
                  
                    case 'append'
                        xstim= xperm;     
                        xstim(:,conf_model.mtrf_append_channel)=pred;
                    case {'pred','replace-dep-val','replace-dep-val-multi'}
                        xstim=pred;
                   
                    otherwise
                        disp("invalid corr_correction_mtrf_replace_val")
                        x=1/0
                        x(x)
                end
                xlag=lagGen(xstim,lags,1,1);    
                fixed=logical(ones(1,size(xlag,2)));
            otherwise
                [sobs_permt,fixed]= kd_get_sobs_permt(sobs_perm(i_perm,:), ...
                                                       scale, ...
                                                       sobs, ...
                                                       conf_model.perm_fixed_channel, ...
                                                       nlags, ...
                                                       1);
            end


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
            [~,bestLambda] = ...
            max(squeeze(mean(mean(stats.r(i_perm,:,:,:),2),4)).');
          
    end
    
    %mTRFtrain
    Cxx =squeeze(sum( Cxxi(index_folds~=-1,:,:),1)) ;
    Cxy =squeeze(sum( Cxyi(index_folds~=-1,:,:),1)) ;
    w = (Cxx + lambda(bestLambda)*M)\Cxy;

    xt(:,fixed)=xlag(sobs==-1,fixed);
    xt(:,~fixed)=xlag(sobs_permt==-1,~fixed);

    pred=xt*w;

    
   if conf_model.back_projection
        [r(i_perm,:),err(i_perm,:)] =...
        mTRFevaluate(yt*mix.',pred*mix.',...
        'corr','Pearson','error','mse');

        if conf_model.back_projection_save_ICA

           [r_ICA(i_perm,:),err(i_perm,:)] =...
            mTRFevaluate(yt,pred,...
            'corr','Pearson','error','mse');
        end

   else
    [r(i_perm,:),err(i_perm,:)] =...
        mTRFevaluate(yt,pred,...
        'corr','Pearson','error','mse');
   end

   if conf_model.r_t_flag
       n_chan=(size(w,1)-1)/nlags;
        
       index_time=cat(2,[0], reshape(ones(n_chan,1)*[1:nlags],1,[]) );
       for it=1:6
           for i=1:(nlags+1-it)
               w_temp=w;
               for iit=0:it-1
                    w_temp(index_time==i+iit,:)=zeros(n_chan,size(w,2) );
               end
               pred_temp=xt*w_temp;
               if conf_model.back_projection
                   [r_temp,~]=mTRFevaluate(yt*mix.',pred_temp*mix.',...
                       'corr','Pearson','error','mse');
                    if conf_model.back_projection_save_ICA
                       [r_temp_ICA,~]=mTRFevaluate(yt,pred_temp,...
                       'corr','Pearson','error','mse');
                    end
               else
                   [r_temp,~]=mTRFevaluate(yt,pred_temp,...
                       'corr','Pearson','error','mse');
               end
               r_t(i_perm,i,it)= mean(r_temp);
               if conf_model.back_projection_save_ICA
                   r_t_ICA(i_perm,i,it)= mean(r_temp_ICA);
               end

               if conf_model.r_t_chan_flag
                    r_t_chan(i_perm,i,it,:)= r_temp;
               end
           end
       end
   end


if conf_model.save_w
    if i_perm==1
        
         model.conf=conf_model;
         model.w=w;
         modelAll = model;
    else
        if i_perm==2
            model.wperm=1/(conf_model.perm_N-1)* w;
            modelAll = model;
            model.w_val=w;
        else

            model.wperm=model.wperm+1/(conf_model.perm_N-1)* w;
            modelAll = model;
        end
    end
else   
    if i_perm==1  
         model.conf=conf_model;
         modelAll = model;
    end
end
end
if conf_model.r_t_flag
 modelAll.r_t=r_t;
 if conf_model.r_t_chan_flag
     modelAll.r_t_chan=r_t_chan;
 end
 if conf_model.back_projection_save_ICA
     modelAll.r_t_ICA=r_t_ICA;
 end
end

 %% Configuring output.

    rAll_val=r;
        switch conf_model.lambdas_mode
            case 'cross_validation'
              rAll=reshape(mean(stats.r(:,:,:,:),2),size(stats.r,1,3,4));
            otherwise
                rAll=r;
                 if conf_model.back_projection_save_ICA
                     modelAll.r_ICA=r_ICA;
                 end
                
        end

end








