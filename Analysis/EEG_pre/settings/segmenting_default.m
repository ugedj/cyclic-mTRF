
%This script contains the settings used to segment continuous EEG data 
% into discrete story events. It ensures that each story is accurately 
% identified and separated for subsequent analysis.

%***Warning****:This script configures the preprocessing should only be 
%considered an outline.


%% EEG setup (please adjust to your experiment)
global conf_segmenting
conf_segmenting=struct();
conf_segmenting.fsEEG = 512;             % Recording frequency (Hz)
conf_segmenting.fsdown=64;               % downsamplind frequency a
conf_segmenting.eegChannelsIdxs = 1:64;  % idx of EEG scalp channels
conf_segmenting.eegOtherExt = 65:70;     % idx of other external channels
conf_segmenting.dataType = 'EEG';        % Specifies the data type used for 
                                         % the neural recording (e.g., EEG, 
                                         % MEG, or other modalities
conf_segmenting.deviceName = 'BioSemi ActiveTwo';
                                         % Provide ame for the recording 
                                         % device used, including the model
                                         % and manufacturer

%%  Indicate the correct sequence of stories.

conf_segmenting.audiofiles={'funny-story-tone.wav',...
                                   'fantasy-story-tone.wav',...
                                   'boring-story-tone.wav',...
                                   'realistic-story-tone.wav',...
                                   'adventure-story-tone.wav',...
                                   'boring-story-2-tone.wav '};

 

%% optionla parameter(s)
% conf_segmenting.EEGPath_dataCND   Can be used to locally overwrite the 
%                                   save path specified in the config file.


