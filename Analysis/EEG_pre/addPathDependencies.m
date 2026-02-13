%% Step 1  (addPathDependencies.m)
%This script initializes all required libraries, sets up the working 
% environment, and defines the path to the data directory.

%***Warning***  There are local overwrite options for the output file in 
% the configs, intended for rapid iteration. If Toolbox does not respond 
% to changes here, check that these options are deactivated.


restoredefaultpath()    % Remove all other libraries from the path to
                        % prevent conflicts during execution.

%% loading configs
global lib_path  PI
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
%% adding the function of this tool box 
addpath functions\
addpath ..\MTRF_model\functions
%% starting eeglab 
eeglab nogui;
