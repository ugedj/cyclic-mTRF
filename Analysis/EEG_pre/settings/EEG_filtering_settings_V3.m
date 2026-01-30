

global conf_filt

conf_filt=struct();
conf_filt.name='EEG_filtering_settings_V3';

conf_filt.rawEEGPath_filterd = '../../Data/EEG/EEG_filterd_1_40';

conf_filt.reRefType = {'M1','M2'};  %reRefType = 'Avg'; % or 'Mastoids'

%% 'filtfilthd' Zero-phase digital filtering with dfilt objects

conf_filt.bandpassFilterRange = [1,40]; % Hz (indicate 0 to avoid running the low-pass
                          % or high-pass filters or both)
                          % e.g., [0,8] will apply only a low-pass filter
                          % at 8 Hz
conf_filt.method='reflect';

%% Chanlocs
conf_filt.Chanloc_path =  '../../libs/eeglab/plugins/dipfit/standard_BEM/elec/standard_1005.elc';


conf_filt.downFs = 128; % Hz. *** fs/downFs must be an integer value ***