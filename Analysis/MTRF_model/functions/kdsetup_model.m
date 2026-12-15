function conf= kdsetup_model(Model_name)
% If there are multiple options for parameters given in the settings file, 
% this script creates one model per choice by multiplying out all options.

% If multiple parameter options are specified in the settings file, 
% this script automatically generates one model for every possible 
% combination by multiplying all parameter options. This enables a 
% comprehensive grid search across different configurations.

%Warning: The number of models increases exponentially with each 
% additional parameter, which may significantly slow down performance and 
% require substantial computational resources.

%%Currently, parameter search is supported in the following dimensions:
%-the number of folds ('kf');
%-List of stories to merge ('merge_stories_list', 'Sm');
%-Subset of EEG channels to use ('chansToRun', 'N_CH');
%-Channel to fix during permutation ('perm_fixed_channel', 'fixed_chan');
%-Whether the analysis is performed in ICA space ('ICA');
%-Which input representations are used ('stimtype', 'stimtype');

%%Warining I never checked all combination of these iterations actually 
% works, so I recommend checking the output of the function if you used 
% it or using multipel differnt setting fiels  


%If your project requires grid search in any additional dimension, please 
% consider extending this function or contact me via email. 
% I am happy to help you find a suitable solution.
try
    temp=['settings\' Model_name(1:9) '\' Model_name '.m'];
    run(temp );
catch
    try
    temp=['settings\' Model_name(1:8) '\' Model_name '.m'];
    run(temp );
    catch
        temp=['settings\'  Model_name '.m'];
        run(temp );
    end
end
conf=conf_model;
global test_flag
    if test_flag
        conf_model.Sub=conf_model.Sub(1:2);

        if isfield(conf_model,'lambda_settings')
                    conf_model.perm_N=2;
            conf_model.lambda_settings.N=2;
        end
        conf_model.lambdas=conf_model.lambdas(1:8:end);
  
    end
if ~isfield(conf,'lambda_settings')
  conf.save_w=false;  
end
if ~isfield(conf,'back_projection')
  conf_model.back_projection=false;
end

conf= check_model_config(conf_model);
conf.namm= Model_name;
conf.nammc= Model_name;
%% iterate kf



conf=interate_out(conf,'folds','kf');
if conf(1).merge_stories
    conf=interate_out(conf,'merge_stories_list','Sm');
end
if iscell(conf(1).chansToRun)
    conf=interate_out(conf,'chansToRun','N_CH');
end
if conf(1).perm_an
    conf=interate_out(conf,'perm_fixed_channel','fixed_chan');
end
conf=interate_out(conf,'ICA_space','ICA');
conf=interate_out(conf,'corr_correction','corr_correction');
conf=interate_out(conf,'stimtype','stimtype');
if ~strcmp(class(conf(1).('partitiontype')),'char')
    conf=interate_out(conf,'partitiontype','partitiontype');
end
if conf_model.corr_correction_mtrf
    
    conf=interate_out(conf,'corr_correction_mtrf_replace','replace_type');
    if isfield(conf,'modifier_type')
            conf=interate_out(conf,'modifier_type','modifier_type');
            
    end
end



conf=interate_out(conf,'perm_type','perm_type');
for i=1:size(conf,2);
       if strcmp(class(conf(i).perm_type),'cell')
           conf(i).perm_type=conf(i).perm_type{1}
       end
end

if isfield(conf,'independent_channel_sub_scale')
    conf=interate_out(conf,'independent_channel_sub_scale','sub_scale');
end
if isfield(conf,'lambda_settings')
    conf=interate_out(conf,'lambda_settings','Noise_level');
end
if isfield(conf,'corr_correction_mtrf_map')
    conf=interate_out(conf,'corr_correction_mtrf_map','corr_correction_mtrf_map');
end
conf=interate_out(conf,'stimpath','stimpath');

N_m=size(conf,2);
for i= 1:N_m
    itemp=~strcmp(conf(i).stimpath,'nan').';
    conf(i).stimpath=conf(i).stimpath(itemp);
    conf(i).stimtype=conf(i).stimtype(itemp);
    conf(i).stimtype_label=conf(i).stimtype_label(itemp);
end


N_m=size(conf,2);
for i= 1:N_m
    if iscell(conf(i).suffel_stories)
        conf(i).suffel_stories=conf(i).suffel_stories{1};
    end


    if ~isfield(conf(i),'save_w')
    conf(i).save_w= false;

    end
    % if isfield(conf(i),'corr_correction_mtrf_replace_val')
    %     if    iscell(conf(i).corr_correction_mtrf_replace_val)
    %         conf(i).corr_correction_mtrf_replace_val=conf(i).corr_correction_mtrf_replace_val{1};
    %     end
    % 
    %     if strcmp(conf(i).perm_type,'cycel_val_indep') && ...
    %         ~strcmp(conf(i).corr_correction_mtrf_replace,'append')
    % 
    %         conf(i).corr_correction_mtrf_replace='append';
    % 
    %        error(sprintf(['Warning: When using permutation type cycle_val_indep, \n ', ...
    %             'set corr_correction_mtrf_replace to "append". Otherwise, \n ' , ...
    %             'the value will be overwritten in the config object.\n ' ...
    %             '                Please check your settings file.']))
    %     end
    % 
    % end
end

N_m=size(conf,2);
%% geting labels
for i= 1:N_m
    if conf(i).merge_stories
        index_s=conf(i).merge_stories_list;
    else
        index_s=conf(i).stories;
    end
    S_names={};
    for jj =  index_s

        if conf_model.merge_stories
            conf(i).S_names(jj)={['SM' num2str(jj)]};
        else
            conf(i).S_names(jj)={['S' num2str(jj)]};
        end
    end
    conf(i).index_S_names=index_s;
end

N_m=size(conf,2);
for i= 1:N_m
    conf(i).nammc=split(conf(i).nammc,'\');
    conf(i).nammc=conf(i).nammc{end};
end

end

function conf=interate_out(conf,field,label)
conft=conf(1:0);
N_m=size(conf,2);

for i= 1:N_m
    switch field
         case {'lambda_settings'}
                 temp=size(conf(1).(field).(label),2);
        case{'corr_correction_mtrf_replace','perm_type'}
            if iscell(conf(1).(field))
                temp=size(conf(1).(field),2);
            else
                temp=1;
            end
            
        otherwise
                temp=size(conf(1).(field),2);
    end
    for j=(1:temp)
        conft=cat(2,conft,conf(1));
        if temp>1

            switch field
                case 'perm_fixed_channel'
                    conft(end).(field)=conf(1).(field)(:,j);
                    conft(end).nammc= [conft(end).nammc '_' label '_' num2str(j)];
              case 'stimpath'
                    conft(end).(field)=conf(1).(field)(:,j);
                    conft(end).nammc= [conft(end).nammc '_' label '_' num2str(j)];
                case {'chansToRun'}%
                    conft(end).(field)=conf(1).(field){j};
                    conft(end).nammc= [conft(end).nammc '_' label '_' num2str(size(conf(1).(field){j},2))];
                case {'suffel_stories' 'partitiontype',}
                    conft(end).(field)=conf(1).(field){j};
                    conft(end).nammc= [conft(end).nammc '_' label '_' conf(1).(field){j} ];
                case {'corr_correction_mtrf_map'}
                    conft(end).(field)=conf(1).(field){j};
                       trmp_txt= split(conf(1).(field){:,j},{'\','.'}) 
                       if size(trmp_txt,1)>1
                           conft(end).nammc= [conft(end).nammc '_' label '_' trmp_txt{end-1}];
                       else
                           conft(end).nammc= [conft(end).nammc '_' label '_' conf(1).(field){j} ];
                       end
                case {'stimtype','perm_type'}
                    conft(end).(field)=conf(1).(field)(:,j);
                 
                    conft(end).nammc= [conft(end).nammc '_' label '_' conf(1).(field){:,j} ];
                case {'corr_correction_mtrf_replace', 'modifier_type'}
                    conft(end).(field)=conf(1).(field)(:,j);
                    conft(end).nammc= [conft(end).nammc '_' label '_' conf(1).(field){:,j} ];
                case {'lambda_settings'}
                    conft(end).(field).(label)=conf(1).(field).(label)(j);
                    conft(end).nammc= [conft(end).nammc '_' label '_' num2str(conf(1).(field).(label)(j)) ];
                case {'independent_channel_sub_scale'}
                    conft(end).(field)=conf(1).(field)(:,j);
                    conft(end).nammc= [conft(end).nammc '_' label '_' num2str(j)];

                otherwise
                    conft(end).(field)=conf(1).(field)(j);
                    conft(end).nammc= [conft(end).nammc '_' label '_' num2str(conf(1).(field)(j))];
            end


        end

    end
    conf=conf(2:end);

end




conf=conft;


end