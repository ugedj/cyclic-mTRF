%% step 1  (addPathDependencies.m)
%This script sets up the necessary libraries and defines the path to the
% data and also lods the participant information.
% KD 07.07.2025
restoredefaultpath()
%% loading configs
try
    run config.m
catch
    disp(sprintf(['[' 8 'Warning]' 8 ': Could not locate <strong>"[' 8 'config.m]' 8 ...
        '"</strong>. Please create it if\n necessary. Analysis will'...
        ' proceed with the default settings,\n  which might not'...
        ' be appropriate for your data sets.']));
    run config_defaults
end

%% loading subject info
global PI
load('../../Data/PI.mat')

%% loading libaries
global lib_path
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
addpath functions\

eeglab nogui;
