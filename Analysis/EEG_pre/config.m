%This script configures the preprocessing of the EEG/MEG data; 
% it should only be considered an outline.
%------------------------------------------------------------------------
%% Please do NOT alter any field in this document directly, 
%------------------------------------------------------------------------
% as they will be overwritten by GitHub with the next pull request. 
% Instead, please create a local copy of the file named config.m 
% (this local version does not synchronize to GitHub).

%% subjectlist
global Sub;
Sub= sort([1,2,3,4,8,9,10,15,16,17,19,20,21,22,23,24,25,26,27,...
                        5,7,11,12,13,18,28,29,30],"descend");




%% Trigger settings 
global  EEG_target_event  Trigger_per_strory 

EEG_target_event='condition 32'; % Name of the trigger in the EEG recording 
                                 % that corresponds to the triggers in the 
                                 % second channel of the audio track.

Trigger_per_strory=[6,6,6,6,6,6];
                                 % Number of triggers that are expected to 
                                 % be found in each story.

%% setting version 
global segmenting_settings_config EEG_filtering_settings_config ...
    ICA_settings_config trigger_fix_config

    segmenting_settings_config='segmenting_config';
    EEG_filtering_settings_config='EEG_filtering_settings';
    ICA_settings_config='ICA_settings_V2';
    trigger_fix_config='trigger_fix';

%% library_path(default Paths)

global lib_path rawEEGPath rawEEGPath_sets rawEEGPath_filterd ...
    rawAudioPath EEGPath_dataCND import_type;
    lib_path='../../libs';

% data_path
    rawEEGPath = '..\..\Data\Raw_Data_BIDS'%
    %
    %  ['..\..\Data\Raw_Data\Raw_Unprocessed_EEG'];
        %;

    import_type = "bdf"%"bdf"% ;%

    rawEEGPath_sets = '../../Data/Processed_Data_BIDS/%s/EEG_sets';
    %'../../Data/EEG/Raw_Unprocessed_EEG_32_sets'
    rawEEGPath_filterd = '../../Data/Processed_Data_BIDS/%s/EEG_filterd';
    rawAudioPath= '../../paradigm/PsychoPy_Code_audio_presentation/' ;
    EEGPath_dataCND = '../../Data/Processed_Data_BIDS/%s/CND';

%% configure pool for parallel processing 
global  parpoolsize 
    parpoolsize=20;

%% EEG improt settings 
global EEG_ref EEG_refoptions 
    EEG_ref=[65 66];                % Specify which channels are the reference electrodes.
    EEG_refoptions={'keepref','on'};
