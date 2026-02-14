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


N_m=size(conf,2);
for i= 1:N_m
    if iscell(conf(i).suffel_stories)
        conf(i).suffel_stories=conf(i).suffel_stories{1};
    end
end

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




end

function conf=interate_out(conf,field,label)
conft=conf(1:0);
N_m=size(conf,2);

for i= 1:N_m
    temp=size(conf(1).(field),2);

    for j=(1:temp)
        conft=cat(2,conft,conf(1));
        if temp>1

            switch field
                case 'perm_fixed_channel'
                    conft(end).(field)=conf(1).(field)(:,j).';
                    conft(end).nammc= [conft(end).nammc '_' label '_' num2str(j)];
                case 'chansToRun'
                    conft(end).(field)=conf(1).(field){j};
                    conft(end).nammc= [conft(end).nammc '_' label '_' num2str(size(conf(1).(field){j},2))];
                case 'suffel_stories'
                    conft(end).(field)=conf(1).(field){j};
                    conft(end).nammc= [conft(end).nammc '_' label '_' conf(1).(field){j} ];
                case 'stimtype'
                    conft(end).(field)=conf(1).(field)(:,j);
                    conft(end).nammc= [conft(end).nammc '_' label '_' conf(1).(field){:,j} ];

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