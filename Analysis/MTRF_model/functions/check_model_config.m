function conf_model = check_model_config(conf_model)
%  setting default for missing values in config

%12.12.2025

if ~isfield(conf_model,'folds')
    conf_model.folds=6; % corresponds to 5 fold cossvalidation
end
% detrending
if ~isfield(conf_model,'detrend_type')
    conf_model.detrend_type='none' ;
    disp('lack of demaning might negative effect modle perfomance')
end
% shuffeling
if ~isfield(conf_model,'suffel_stories')
    conf_model.suffel_stories= false;
end
if ~isfield(conf_model,'z_lim')
    conf_model.z_lim=5;
end
if ~isfield(conf_model,'autocorr_padding')
    conf_model.autocorr_padding=false;
end
if ~isfield(conf_model,'validation_label')
    conf_model.validation_label=1;
end
if ~isfield(conf_model,'merge_stories')
    conf_model.merge_stories=false;
end

if ~isfield(conf_model,'ICA_space')
    conf_model.ICA_space=false;
end

if ~isfield(conf_model,'perm_an')
    conf_model.perm_an=false;
    conf_model.perm_N=1;
    conf_model.perm_type='nan'
end

if ~isfield(conf_model,'fs')
    conf_model.fs=64;
end
if ~isfield(conf_model,'corr_correction')
    conf_model.corr_correction=false;
end

if conf_model.perm_an && ~isfield(conf_model,'perm_fixed_channel')
    conf_model.perm_fixed_channel={[]};
end
if ~isfield(conf_model,'zeropadd_partitions')
    conf_model.zeropadd_partitions=false;
    conf_model.zeropadd_partitions_length=0;
end
if ~isfield(conf_model,'subsegment_size')
    conf_model.subsegment_size=0;
end


end