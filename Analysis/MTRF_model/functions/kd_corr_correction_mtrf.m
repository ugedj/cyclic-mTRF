function conf_model=kd_corr_correction_mtrf(stim,conf_model,nl,stim_datai)
% experimental function to separate the input of the model into different
% groups

%12.11.2025 KD


N_inputs=size(stim,2)+1;

temp= ones(1,nl(end));
for i=1:size(stim,2)
    temp(conf_model.independent_channel{i}+nl(i))=...
        zeros(1,size(conf_model.independent_channel{i},2));
end
conf_model.independent_channel=~temp;

if nargin < 4
    stim_datai=kd_aligne_stim_to_neural(stim,[],conf_model,'All');
end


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
index_stim=zeros(1,size(stim_datai.(['S',...
    num2str(conf_model.stories(1))]),1));
% adjust for stimulus modification
if isfield( conf_model, 'modifier_channel')
    ii=0;
    for i =1:size(conf_model.modifier_channel,2)
        if sum(conf_model.modifier_channel{i})~=0
            ii=ii+1;
            index_stim(nl(i)+conf_model.modifier_channel{i})=...
                ii*ones(1,size(conf_model.modifier_channel{i},2));
        end
    end
    conf_model.modifier_index=index_stim;
else
    conf_model.modifier_type='nan';
end

indep_chanel=conf_model.independent_channel & index_stim==0;
dep_chanel= (~conf_model.independent_channel) & index_stim==0;


i_min=1e10;
for i=conf_model.stories
    i_min= min(i_min,size(stim_datai.(['S' num2str(i)]),2));
end

try
    if iscell(conf_model.modifier_type)
        conf_model.modifier_type=conf_model.modifier_type{1};
    end
catch
    conf_model.modifier_typ='nan'
end
for i=conf_model.stories

    switch conf_model.modifier_type
        case{"audible_mod_scalar" "audible_mod_scalar_ortho" "audible_mod_scalar_diff" ...
                 "audible_V2_mod_scalar" "audible_V2_mod_scalar_ortho" "audible_V2_mod_scalar_diff"}
            mod=stim_datai.(['S' num2str(i)])(find(conf_model.modifier_index),1:i_min);
            mod=mod/max(mod);

            temp=cat(1,stim_datai.(['S' num2str(i)])(indep_chanel,1:i_min),...
                mod.*stim_datai.(['S' num2str(i)])(indep_chanel,1:i_min));
            %%padding
            x=cat(2,x,temp,...
                0*temp(:,1:index_tmax-index_tmin));
        case{"audible_add_merg_V1"}
            mod=stim_datai.(['S' num2str(i)])(find(conf_model.modifier_index),1:i_min);
           
            temp=cat(1,stim_datai.(['S' num2str(i)])(indep_chanel,1:i_min),...
                mod);
            %%padding
            x=cat(2,x,temp,...
                0*temp(:,1:index_tmax-index_tmin));

        otherwise
            x=cat(2,x,stim_datai.(['S' num2str(i)])(indep_chanel,1:i_min),...
                0*stim_datai.(['S' num2str(i)])(indep_chanel,1:index_tmax-index_tmin));
    end


    y=cat(2,y,stim_datai.(['S' num2str(i)])(dep_chanel,1:i_min),...
        0*stim_datai.(['S' num2str(i)])(dep_chanel,1:index_tmax-index_tmin));
    sobs=cat(2,sobs,i*ones(1,i_min),0*ones(1,index_tmax-index_tmin));
end



X_spect=lagGen( x.',[index_tmin:index_tmax],1,1);


fixed=logical(ones(1,size(X_spect,2)));

[Cxxi,Cxyi]=olscovmat_V3(X_spect,y.',sobs,sobs,fixed);
M = regmat(size(X_spect,2),'ridge')*conf_model.fs;

%optimize lamda
scale=size(conf_model.stories,2);
scale=(scale-1)/(scale-2);
figure
hold on
for i=conf_model.stories
    jj=0;
    %% Cross-validation to determine the optimal lambda.
    for ii= conf_model.stories(conf_model.stories~=i)
        jj=jj+1;
        Cxx=scale*squeeze(sum(Cxxi(logical((conf_model.stories~= i) .* (conf_model.stories~= ii)),:,:),1));
        Cxy=scale*squeeze(sum(Cxyi(logical((conf_model.stories~= i) .* (conf_model.stories~= ii)),:,:),1));
        if size(Cxy,1)==1
            Cxy=Cxy.';
        end
        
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
    if size(Cxy,1)==1
        Cxy=Cxy.';
    end
        
    % estimation
    w_est=(Cxx+lbest(i)*M)\Cxy;
    conf_model.w_red.(['S' num2str(i)])=w_est;

    % external override of the map


    if isfield (conf_model,'corr_correction_mtrf_map')
        if iscell(conf_model.corr_correction_mtrf_map)
            conf_model.corr_correction_mtrf_map=conf_model.corr_correction_mtrf_map{1};
        end

        if ~strcmp(conf_model.corr_correction_mtrf_map,'nan')
            load (conf_model.corr_correction_mtrf_map)
            conf_model.w_red.(['S' num2str(i)])=map.(['S' num2str(i)]);

        end
    end
end



%% adjust permuation settings

i=size(stim,2);

temp=conf_model.perm_fixed_channel;

if size(conf_model.perm_fixed_channel_temp ,1)>i
    temp2=ones(1,sum(dep_chanel));
    temp2(find(conf_model.perm_fixed_channel_temp{i+1}))=...
        zeros(1,size(conf_model.perm_fixed_channel_temp{i+1},2));
    
    temp3=ones(1,sum(indep_chanel));
    temp3(find(conf_model.perm_fixed_channel_temp{i+1}))=...
        zeros(1,size(conf_model.perm_fixed_channel_temp{i+1},2));
else
    temp2=ones(1,sum(dep_chanel));
    temp3=ones(1,sum(indep_chanel));
end

if strcmp(conf_model.perm_type, 'cycel_val_indep') conf_model.corr_correction_mtrf_replace
    temp2=0*temp2;
    temp3=0*temp3;
    if size(conf_model.perm_fixed_channel_temp ,1)>i && sum(conf_model.perm_fixed_channel_temp{i+1})~=0
        dis('Warning: cycel_val_indep does not suprot this  ')
    end
end
% adjustment for stimulus decomposition
if iscell(conf_model.corr_correction_mtrf_replace)
    conf_model.corr_correction_mtrf_replace=conf_model.corr_correction_mtrf_replace{1};
end
switch conf_model.corr_correction_mtrf_replace
    case {'remove'}
        temp=temp(indep_chanel|dep_chanel);
    case {'replace-dep','replace-dep-val'}
        temp=temp(indep_chanel);
        temp=[temp,~temp2];
    case {'replace-dep-val-multi'}
        temp=temp(indep_chanel);
        if isfield (conf_model,'independent_channel_sub_select')
            for im=1:size( conf_model.independent_channel_sub_select,2)
                temp=[temp,~temp2];
            end
        else
            for im=1:size( conf_model.independent_channel_sub,2)
                temp=[temp,~temp2];
            end
        end
    case {'replace-indep-append','reduce_dep-replace_indep-append','replace_indep-append'}
        temp=temp(dep_chanel);
        temp4=ones(1,sum(dep_chanel));
        temp4(find(conf_model.perm_fixed_channel_temp{i+2}))=...
            zeros(1,size(conf_model.perm_fixed_channel_temp{i+2},2));
        temp=[temp,~temp2,~temp4];
    case {'replace-indep' 'reduce_dep-replace_indep_merged'}
        temp=temp(dep_chanel);
        temp=[temp,~temp2];
    case {'append' }
        temp=temp(indep_chanel | dep_chanel);
        temp=[temp,~temp2];
    case {'remove-append-input'}
        temp=temp(indep_chanel | dep_chanel);
        temp=[temp,~temp3];
    case {'reduce_dep-append-input'}
        temp=[temp(dep_chanel),temp(indep_chanel),~temp3];
    case {'reduce_dep-append'}
        temp4=ones(1,sum(dep_chanel));
        temp4(find(conf_model.perm_fixed_channel_temp{i+2}))=...
            zeros(1,size(conf_model.perm_fixed_channel_temp{i+2},2));
        temp=[temp(indep_chanel),temp(dep_chanel),~temp4];
end

conf_model.perm_fixed_channel=temp;

conf_model.perm_shuffel_channel=~temp;
conf_model.modifier_channel=~(indep_chanel|dep_chanel);
conf_model.independent_channel=conf_model.independent_channel(indep_chanel|dep_chanel);
conf_model.mtrf_append_channel= logical(cat(2,zeros(size(indep_chanel)),ones(1, size(temp,2)-size(indep_chanel,2))));
end

