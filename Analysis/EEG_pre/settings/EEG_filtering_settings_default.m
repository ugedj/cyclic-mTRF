% The settings of the EEG preprocessing filter are implemented using 
% the EEGlab toolbox  

%***Warning****:This script configures the preprocessing should only be 
%considered an outline.

global conf_filt
%% EEG import setting 
conf_filt=struct();
conf_filt.name='EEG_filtering_settings_V1';  %The Name is used to keep track 
                                             % differnt filter settings chosen
                                             % as descriptive as possible 
conf_filt.reRefType = {'M1','M2'};  %reRefType = 'Avg'; % or 'Mastoids'
% Loading the channel locations for all electrodes 
conf_filt.Chanloc_path =  ['../../libs/eeglab/plugins/dipfit/' ...
                            'standard_BEM/elec/standard_1005.elc'];

%% Filter settings 
% 'filtfilthd' Zero-phase digital filtering with dfilt objects

conf_filt.bandpassFilterRange = [1,8];  
        % [highpass, lowpass] frequencies: Specify the desired cutoff 
        % frequencies for high-pass and low-pass filters. Set a frequency 
        % value to 0 if you wish to disable that particular filter.
          % e.g., [0,8] will apply only a low-pass filter  at 8 Hz
conf_filt.method='reflect'; % bidirectional filter 

%% Downsamplin frequenc 
conf_filt.downFs = 64; % Traget freqencz of the down sampling we remmend 
                       % ~64 as a good compremise bewen perfomance an accrauy  

%% optionla parameter(s)
% conf_filtt.rawEEGPath_filterd     Can be used to locally overwrite the 
%                                   save path specified in the config file.