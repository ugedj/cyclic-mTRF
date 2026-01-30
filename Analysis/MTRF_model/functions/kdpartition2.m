function [stim_data,sobs,neural,accepted,sobs_perm]= kdpartition2(stim_data,neural,index,index_pi,S_ID_l,conf_model)
%Implements the experimental decomposition of the input spaces and is a 
% wrapper for the partition function 

% 12.11.2025KD

if size(neural,1)~=0
    neurali=neural.data(index_pi);
else
    for j=1: size(index_pi,2)
        neurali(j) ={zeros(size(stim_data.(S_ID_l{j}),2),2)};
    end

end

if isnumeric(stim_data)

    for j=1: size(index_pi,2)
        stim_data.(S_ID_l{j})=zeros(size(neurali{1},1),2).';
    end

end


[stim_data,sobs,neural,accepted,sobs_perm]=...
    kdpartition(stim_data, ...
    S_ID_l,...
    neurali,...
    conf_model.folds, ...           % number or folds (k+1)
    conf_model.validation_label,... % label of the of the validation partition
    'partitiontype',...
    conf_model.partitiontype,...
    'zeropadd_partitions',...
    conf_model.zeropadd_partitions,...
    'zeropadd_partitions_length',...
    conf_model.zeropadd_partitions_length,...
    'subsegment_size',...
    conf_model.subsegment_size, ...
    'z_lim',...
    conf_model.z_lim,...
    'autocorr_padding',...
    conf_model.autocorr_padding,...
    'perm_an',...
    conf_model.perm_an,...
    'perm_N',...
    conf_model.perm_N);

%corrleation correction(experimental)
if conf_model.corr_correction && sum(conf_model.perm_fixed_channel)>0
    %corr(stim_data(conf_model.perm_shuffel_channel,:).',stim_data(conf_model.perm_fixed_channel,:).')
    model=mvregress(stim_data(conf_model.perm_fixed_channel,:).',...
        stim_data(conf_model.perm_shuffel_channel,:).');

    stim_data(conf_model.perm_shuffel_channel,:)=stim_data(conf_model.perm_shuffel_channel,:)...
        -model.'*stim_data(conf_model.perm_fixed_channel,:);


    %rms(stim_data(conf_model.perm_shuffel_channel,:))
    % corr(stim_data(conf_model.perm_shuffel_channel,:).',stim_data(conf_model.perm_fixed_channel,:).')

end

% mtrfcorrection(experimental)

if  conf_model.corr_correction_mtrf
    %corr(stim_data(conf_model.perm_shuffel_channel,:).',stim_data(conf_model.perm_fixed_channel,:).')


    tmin=conf_model.tmin/1000;
    tmax=conf_model.tmax/1000;
    fs=conf_model.fs;

    index_tmin=floor(tmin*fs);
    index_tmax=ceil(tmax*fs);

    xlag= stim_data(conf_model.independent_channel,:);


    xlag=lagGen( xlag.',[index_tmin:index_tmax],1,1);
    pred=xlag*conf_model.w_red.(S_ID_l{1});
    stim_data(~conf_model.independent_channel,:)=...
        stim_data(~conf_model.independent_channel,:)-pred.';

    switch conf_model.corr_correction_mtrf_replace
        case 'remove'
            % falls throught
        case 'replace'
            stim_data=cat(1,stim_data(~conf_model.independent_channel,:),pred.');
        case 'append'
            stim_data=cat(1,stim_data,pred.');
    end



end




if strcmp(conf_model.perm_type,'cycel')

    N=conf_model.perm_N;
    N_perm=size(sobs,2);
    sobs_perm= ceil(N_perm/N*(0:N-1)).';

    sobs=cat(2,sobs,zeros(size(sobs)));

end

end