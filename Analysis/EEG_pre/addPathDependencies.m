%% step 1  (addPathDependencies.m)
%This script sets up the necessary libraries and defines the path to the 
% data and also lods the participant information.
% KD 07.07.2025 
%% Paths
% Restoring MATLAB to its default path settings.
%restoredefaultpath
% library_path 
lib_path='../../libs';
% data_path 
global rawEEGPath;
rawEEGPath = '..\..\Data\Raw_Data\Raw_Unprocessed_EEG';
global rawEEGPath_sets;
rawEEGPath_sets = '../../Data/EEG/Raw_Unprocessed_EEG_sets';
global rawEEGPath_filterd
rawEEGPath_filterd = '../../Data/EEG/EEG_filterd';

global rawAudioPath
rawAudioPath= '../../paradigm/PsychoPy_Code_audio_presentation/' ;

global EEGPath_dataCND
EEGPath_dataCND = '../../Data/EEG/CND';

%% loading subject info 
global PI
load('../../Data/PI.mat')

%% loading libaries 

addpath (strcat(lib_path, '/cnsp_utils'))
addpath (strcat(lib_path, '/cnsp_utils/cnd'))
addpath (strcat(lib_path, '/mTRF-Toolbox/mtrf'))
addpath (strcat(lib_path, '/NoiseTools'))
addpath (strcat(lib_path, '/eeglab'))
addpath (strcat(lib_path, '/eeglab/plugins/firfilt'))
addpath (strcat(lib_path, '/eeglab/plugins/dipfit'))
addpath (strcat(lib_path, '/eeglab/plugins/clean_rawdata'))
addpath (strcat(lib_path, '/eeglab/plugins'))
addpath (strcat(lib_path, '/eeglab/functions/supportfiles'))
addpath (strcat(lib_path, '/eeglab/functions/miscfunc'))
addpath (strcat(lib_path, '/eeglab/functions/timefreqfunc'))
addpath (strcat(lib_path, '/eeglab/functions/statistics'))
addpath (strcat(lib_path, '/eeglab/functions/popfunc'))
addpath (strcat(lib_path, '/eeglab/functions/studyfunc'))
addpath (strcat(lib_path, '/eeglab/functions/guifunc'))
addpath (strcat(lib_path, '/eeglab/functions/sigprocfunc'))
addpath (strcat(lib_path, '/eeglab/functions'))
addpath (strcat(lib_path, '/eeglab/functions/adminfunc'))

clear lib_path

eeglab nogui;
