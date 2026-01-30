function conf= kdsetup_model(Model_name)
% If there are multiple options for parameters given in the settings file, 
% this script creates one model per choice by multiplying out all options.

% Warning: The number of models might grow exponentially, which can slow down performance.

% 12.11.2025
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

conf=interate_out(conf,'suffel_stories','shuffel');

conf=interate_out(conf,'stimtype','stimtype');

% iertae other variabels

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