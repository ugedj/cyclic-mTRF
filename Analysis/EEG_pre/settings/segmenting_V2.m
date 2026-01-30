
% EEG setup (please adjust to your experiment)
global conf_segmenting
conf_segmenting=struct();


conf_segmenting.data_path ='../../Data/EEG/Raw_Unprocessed_EEG_sets';

conf_segmenting.fsEEG = 512;             % Recording frequency (Hz)
conf_segmenting.fsdown=512 ;
conf_segmenting.eegChannelsIdxs = 1:64;  % idx of EEG scalp channels

conf_segmenting.eegOtherExt = 65:70;     % idx of other external channels

conf_segmenting.nCond = 1;                  % number of conditions, where conditions have the same audio-material
% (e.g., listening vs. imagery;
%        audio-visual vs. audio;
%        speech vs. vocoded speech)
% Specify nCond=1 if different stimuli for
% different conditions.


conf_segmenting.audiofiles={'funny-story-tone.wav',...
                                   'fantasy-story-tone.wav',...
                                   'boring-story-tone.wav',...
                                   'realistic-story-tone.wav',...
                                   'adventure-story-tone.wav',...
                                   'boring-story-2-tone.wav '};

conf_segmenting.EEGPath_dataCND ='../../Data/EEG/CND_raw';

