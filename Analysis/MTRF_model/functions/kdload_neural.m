function [neural] = kdload_neural(conf_model,ID)
%This function loads the EEG data, neuralizes it, and detrends it for 
%configurations, see the settings file 

% 12.11.2025 KD

disp(['Loading the preprocessed EEG data for the participant(' ID ').'])
neural = load([conf_model.Input_data ID '.mat']).neural;

% Standardise neural data (preserving the ratio between channels)
neural = cndNormalise(neural);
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