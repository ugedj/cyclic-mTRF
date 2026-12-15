function [neural] = kdload_neural(conf_model,ID)
%This function loads the EEG data, neuralizes it, and detrends it for 
%configurations, see the settings file 

% 12.11.2025 KD

disp(['Loading the preprocessed EEG data for the participant(' ID ').' datestr(now)])
if contains(conf_model.Input_data,"%s")

    temp_paths=sprintf('sub-%03d',str2num(ID(4:end)));
    temp_path = sprintf(conf_model.Input_data,temp_paths);


    neural = load([temp_path '/' ID '.mat']).neural;
else
  neural = load([conf_model.Input_data ID '.mat']).neural;
end
% Standardise neural data (preserving the ratio between channels)
neural = cndNormalise(neural);
if ~ isfield(neural,'stories')
    neural.stories=conf_model.stories;
end
if ~ isfield(neural,'Trigger_times')&& strcmp(conf_model.aligne_type,'first')
    %% tdb dispaly waring
    for i =conf_model.stories
    neural.Trigger_times.(['S' num2str(i)])=[0,1,2];
    neural.audiotime_offset.(['S' num2str(i)])=[0,0,0];
    end
end


for jj =  intersect(neural.stories, conf_model.stories)
    % preprocessing the data / removion  mean and selcting
    % channels
    neural.data{:,jj} = neural.data{:,jj}(:,conf_model.chansToRun);
    neural.chanlocs = neural.chanlocs(conf_model.chansToRun);
    switch conf_model.detrend_type
        case 'movmean'
            neural.data{:,jj} =neural.data{:,jj}- movmean(neural.data{:,jj},conf_model.detrend_window_size);
    end
end

end