%This script configures the preprocessing of the EEG/MEG data; 
% it should only be considered an outline.

%% Please do NOT alter any field in this document directly, 
% as they will be overwritten by GitHub with the next pull request. 
% Instead, please create a local copy of the file named config.m 
% (this local version does not synchronize to GitHub).


%% subjectlist
global Sub;
Sub=[28,29,30];  % List of subect to be preproceed   


%%
global EEG_ref EEG_refoptions EEG_target_event parpoolsize Trigger_per_strory
 %
EEG_target_event='condition 32';
Trigger_per_strory=[6,6,6,6,6,6];

%% 

parpoolsize=9;


EEG_ref=[67 68];    % Specify which channels are the reference electrodes.
EEG_refoptions={'keepref','on'};


%% setting version 
global segmenting_settings_config EEG_filtering_settings_config ICA_settings_config trigger_fix_config
segmenting_settings_config='segmenting_default';
EEG_filtering_settings_config='EEG_filtering_settings_default';
ICA_settings_config='ICA_settings_default';
trigger_fix_config='trigger_fix';

%% default Paths
% library_path 
global lib_path
lib_path='../../libs';
% data_path 
global rawEEGPath rawEEGPath_sets rawEEGPath_filterd ...
    rawAudioPath EEGPath_dataCND;
rawEEGPath = '..\..\Data\Raw_Data\Raw_Unprocessed_EEG';
rawEEGPath_sets = '../../Data/EEG/Raw_Unprocessed_EEG_sets';
rawEEGPath_filterd = '../../Data/EEG/EEG_filterd';
rawAudioPath= '../../paradigm/PsychoPy_Code_audio_presentation/' ;
EEGPath_dataCND = '../../Data/EEG/CND';




