
%--------------------------------------------------------------------------
%%***Warning****:This script should only be considered an outline.
%--------------------------------------------------------------------------


%% ------------------------------------------------------------------------
% Exampel settings
%--------------------------------------------------------------------------

%This document provides an example configuration for the forward model 
%settings of the optimized mTRF model. It includes all relevant settings 
%alongside a brief description for each. For further questions, please 
% contact the corresponding author.

%12.11.2025 KD


%%***Warning****:This script should only be considered an outline.

%% ------------------------------------------------------------------------
% defining the cohort 
% -------------------------------------------------------------------------    
    conf_model.Sub=[1];  
    % Number of subjects in the cohort
    conf_model.numSubjects = length(conf_model.Sub);  
%% ------------------------------------------------------------------------
% defining the EEG
%--------------------------------------------------------------------------
    % Which subset of electrodes to use
        conf_model.chansToRun = 1:64;%{1:64,1:32}
        conf_model.Input_data = '..\..\Data\EEG\CND\';
        conf_model.fs=64;
    % Detrending the data.
        % option:
        % "movmean" (meoping mean)
        % ""nan"    (no detrending)
        conf_model.detrend_type='movmean';
        % detrednig of the EEG  data

        conf_model.detrend_window_size=320 ;% 5*fs
        % windwo size of deterandin(only used in case move mean)
    % configuring ICA space  
        conf_model.ICA_space=true;
        conf_model.path_ICA='..\..\Data\EEG\CND_ICA\';
%% ------------------------------------------------------------------------
% defining the stimulus
%--------------------------------------------------------------------------
        conf_model.detrend_type_stim='nan';
        % detrednig of the stim  data
        conf_model.stimtype = {'Spec_V1';'Phon_featur_V1'};
        %conf_model.stimband = {[1:15]}; % selet
    % which Stimuli or combination of stimuli should be used 
        conf_model.stories=[1,2,3,4,5,6];
    % setting related to mergeing stiumli
        conf_model.merge_stories=false;
        %conf_model.merge_stories_list=[1];
        %conf_model.merge_stories_def.SM1=[1,2,3,4,5,6];
    % How the stimulus is alight to the neural dat: eg. using only
    %  the first trigger'first' or an interolation of all 'interpolate'
        conf_model.aligne_type ='interpolate';
    % stories are randomly reorder (onlyused for testing) 
        conf_model.suffel_stories= "nan";  %'perm','rand', 'reverse'
                                  
%% ------------------------------------------------------------------------
% mTRF Model perameter 
%--------------------------------------------------------------------------
    conf_model.mode='new';
    % TRF hyperparameters
        conf_model.tmin = -200; %(in ms)
        conf_model.tmax = 600;  %(in ms)
        conf_model. dirTRF = 1; % 1=Forward TRF model  
                                %-1=backwards TRF model 
   %Seiiting relatetd to how the data is sperated in k-kolds   
        conf_model.folds=[6];
        conf_model.partitiontype='multiwindow_denoise';  
   %'standard'(k segmants comprsing each only of on sub-segment)
        conf_model.subsegment_size=64;  % in sampel  
   % artifactrejection 
        conf_model.z_lim=5;  
   % settings used fore testing(pleas irgnor)     
        conf_model.zeropadd_partitions=false;    
        % all subsegements are zero padded(only) 
        conf_model.zeropadd_partitions_length=53;
        % length of the zero padding in sampel points   
        conf_model.autocorr_padding=false;       
        % only intend for testing 
%% ------------------------------------------------------------------------                                                           
% regularisation settings (lambda) 
%--------------------------------------------------------------------------
    conf_model.lambdas_mode="simulation"; 
    % "cross_validation","simulation"

    conf_model.lambdas = cat(2,10.^(-2:1/3:9));
        % test values of the  
        % WARNING a larger set of lambdas is slower.
        % lambdas=0 corresponsd to OLS
    conf_model.validation_label=1;
    % simulation setting
        conf_model.lambda_settings.N=36;
        conf_model.lambda_settings.w_type="rand";
        %w-Type determines which type of convolution kernel is assumed 
        %during the simulation of the ride parameter  
        %   -"rand" fully random(nomral) matrix  
        %   -"rand" fully random(nomral) matrix
        conf_model.lambda_settings.noisetype='normal';
        %conf_model.lambda_settings.chan_N=64;
        conf_model.lambda_settings.Noise_level=16;

%% ------------------------------------------------------------------------
% Permutaion setting
%--------------------------------------------------------------------------
    conf_model.perm_an=true;  
    % works only in  the combination of mode "new" 
    conf_model.perm_type='cycel';  
    % currently only cycel supported 
    % "local_shuffel" ()experminetal 
    % 'nan' no permuation
    conf_model.perm_N=100; 
    % Number of permuation 
    conf_model.perm_fixed_channel = {[1:19],[],[]
                                      ;[],[1:18],[]}.';...
    % Determines which input should not be permuted. Each column 
    % corresponds to a different model, and each row corresponds 
    % to a different input type. The index array identifies which 
    % channel of the multichannel input should be considert. 
 
   
%% ------------------------------------------------------------------------
% Decomposing input spaces (experimental)
%-------------------------------------------------------------------------- 
    conf_model.corr_correction_mtrf=true;
    conf_model.corr_correction_mtrf_replace='append';
    %Determines whether the predicted dependent channel should be appended 
    %to the input ('append'), have the original dependent channel replaced 
    %('replace'), or be removed from the model(remove).
    conf_model.independent_channel={[];[1:18]};
    % Determines which input should consider as independe inputs. Each column 
    % corresponds to a different model, and each row corresponds 
    % to a different input type. The index array identifies which 
    % channel of the multichannel input should be considert. 
    conf_model.corr_correction=false;
    % experminatl feature not fully supported 

