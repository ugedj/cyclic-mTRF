% Example for possible settings (number of bands, frequency range, and 
% Nyquist filter) of the transformation of the auditory wave files found 
% at the path into spectrograms.
%
% ***Warning****:
% All spectrograms are also downsampled by a factor of 10 to speed up the 
% mTRF analysis. This might be a problem if the intended mTRF analysis 
% sampling exceeds 5% of the auditory sampling rate. 

%data paths
% input are all .wav files in the folder 
    path='..\..\..\paradigm\PsychoPy_Code_audio_presentation\';
% out put directore
    path_out='..\..\..\Data\auditory_phonetic_linguistic_feauturs\Sound_SPEC\V1';

mkdir(path_out)
% parameters---------------------------------------------------------------
% find all stories
    %d=dir(['..\' path]);
    %d=d(contains({d.name},'.wav'));
    %files={d.name}.';
    %clear d
    files={'funny-story-tone.wav',...
    'fantasy-story-tone.wav',...
    'boring-story-tone.wav',...
    'realistic-story-tone.wav',...
    'adventure-story-tone.wav',...
    'boring-story-2-tone.wav '};


% setup ant aliasing 
                    % Adjust to be compatible with the EEG sample rate
    f_low=32;       % fs/2 (Niquist limit)
    order=3;        % filter 3 Order(Antialiasing)
    label='Spec';   % Spec or Spec_comp with compression performed by 
                    % transforming each value, e.g., x = x^0.6.
% setup gamma ton filter bank                 
    gammaFiltBank = gammatoneFilterBank([150,8200],19,48000) ;
                    % ([min frequency, max frequency], number of bands, 
                    % sampling rate of stimulus)
