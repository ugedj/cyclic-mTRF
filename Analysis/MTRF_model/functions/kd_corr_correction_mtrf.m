function  conf_model=kd_corr_correction_mtrf(stim,conf_model)
% experimental function to separate the input of the model into different 
% groups

%12.11.2025 KD

stim_datai=kd_aligne_stim_to_neural(stim,[],conf_model,'All');

% stup of the model 
tmin=conf_model.tmin/1000;
tmax=conf_model.tmax/1000;
fs=conf_model.fs;
number_channel=size(conf_model.chansToRun,2);
index_tmin=floor(tmin*fs);
index_tmax=ceil(tmax*fs);


x=[];
y=[];
sobs=[];

chanel=conf_model.independent_channel;
i_min=1e10;
for i=conf_model.stories
    i_min= min(i_min,size(stim_datai.(['S' num2str(i)]),2));
end

for i=conf_model.stories
    x=cat(2,x,stim_datai.(['S' num2str(i)])(chanel,1:i_min),...
        0*stim_datai.(['S' num2str(i)])(chanel,1:index_tmax-index_tmin));
    y=cat(2,y,stim_datai.(['S' num2str(i)])(~chanel,1:i_min),...
        0*stim_datai.(['S' num2str(i)])(~chanel,1:index_tmax-index_tmin));
    sobs=cat(2,sobs,i*ones(1,i_min),0*ones(1,index_tmax-index_tmin));
end



X_spect=lagGen( x.',[index_tmin:index_tmax],1,1);


fixed=logical(ones(1,size(X_spect,2)));

[Cxxi,Cxyi]=olscovmat_V3(X_spect,y.',sobs,sobs,fixed);
M = regmat(size(X_spect,2),'ridge')*conf_model.fs;

%optimize lamda
scale=size(conf_model.stories,2)
scale=(scale-1)/(scale-2)
figure
hold on
for i=conf_model.stories
    jj=0;
    %% Cross-validation to determine the optimal lambda.
    for ii= conf_model.stories(conf_model.stories~=i)
        jj=jj+1;
        Cxx=scale*squeeze(sum(Cxxi(logical((conf_model.stories~= i) .* (conf_model.stories~= ii)),:,:),1));
        Cxy=scale*squeeze(sum(Cxyi(logical((conf_model.stories~= i) .* (conf_model.stories~= ii)),:,:),1));
        X_test=X_spect(sobs==ii,:);
        y_test=y(:,sobs==ii).';
        j=0;
        for lamb= conf_model.lambdas
            j=j+1;
            w_est=(Cxx+lamb*M)\Cxy;

            y_est=X_test*w_est;
            [temp,~] =...
                mTRFevaluate(y_test,y_est,...
                'corr','Pearson','error','mse');
            r(j,jj)=mean(temp);

        end
    end

    rm=mean(r,2);
    [~,i_max]=max(rm);
    lbest(i)=conf_model.lambdas(i_max);
    plot(rm)
end
for i=conf_model.stories
    %training 
    Cxx=squeeze(sum(Cxxi(logical((conf_model.stories~= i) ),:,:),1));
    Cxy=squeeze(sum(Cxyi(logical((conf_model.stories~= i) ),:,:),1));
    % estimation 
    w_est=(Cxx+lbest(i)*M)\Cxy;
    conf_model.w_red.(['S' num2str(i)])=w_est;

end

end

