%--------------------------------------------------------------------------
%%***Warning****:This script should only be considered an outline.
%--------------------------------------------------------------------------
    % experminatl feature are not fully supported, and thus might not work
    % correctly
%% ------------------------------------------------------------------------
% Exampel settings
%--------------------------------------------------------------------------

%This document provides an example configuration for the forward model 
%settings of the optimized mTRF model. It includes all relevant settings 
%alongside a brief description for each. For further questions, please 
% contact the corresponding author.


%--------------------------------------------------------------------------
%%***Warning****:This script should only be considered an outline.
%--------------------------------------------------------------------------

%% ------------------------------------------------------------------------
% defining the cohort 
% -------------------------------------------------------------------------    
    % List containing the number of subjects all in the cohort that should 
    % be inclued in the cohort.Do not include the 'Sub' prefix, as the 
    % number of subjects is determined automatically. While subject numbers 
    % do not need to be sequential, they must be listed in strictly 
    % ascending order to ensure accurate processing and data integrity.
    
    conf_model.Sub=sort([1,2,3,4,8,9,10,15,16,17,19,20,21,22,23,24,25,26,27,...
                        5,7,11,12,13,18,28,29,30],"descend");   %8

    % the field below is automatically determined do not change
    conf_model.numSubjects = length(conf_model.Sub); 
    
%% ------------------------------------------------------------------------
% definge out put path 
%--------------------------------------------------------------------------
conf_model.out_path_model='..\..\Data\model\new_mtrf_v2\' ;
  
    
%% ------------------------------------------------------------------------
% defining the neuraldata input to the mode (EEG/MEG)
%--------------------------------------------------------------------------

   
    %Specifies the sampling rate of the EEG data used for mTRF modeling. 
    % Warning: This rate must match the sampling rate used during EEG 
    % preprocessing, as there is no automated consistency check 
    % implemented. Discrepancies may result in errors or invalid model 
    % results.
        conf_model.fs=64;    
    % Which subset of channels to use
        conf_model.chansToRun = 1:64;%{1:64,1:32}
     % Where to find the neural data
        
        conf_model.Input_data='../../Data/Processed_Data_BIDS/%s/CND';


    % configuring ICA space  
        conf_model.ICA_space=true;  % ture -> analysis in ICA space
                                    % false -> analysis in (EEG/MEG)sensor space
    % Where to find the ICA data 
      
        conf_model.path_ICA='../../Data/Processed_Data_BIDS/%s/CND_ICA';
    % Detrending the data.
        conf_model.detrend_type='nan';      % detrend_type (option):
                                                % "movmean" (moeving mean)
                                                % "nan"    (no detrending)

        conf_model.detrend_window_size=320 ;    % size a detrending window
                                                % eg. 5*fs+320
                                                % (only used in case move mean)
%% ------------------------------------------------------------------------
% defining the stimulus
%--------------------------------------------------------------------------
%This section specifies the different speech representations used as input 
% features for the mTRF model (e.g., spectrogram, phonetic features).   
% The stimpath field contains the path to the files separated by a ';' 
% eg.{'path1/file.mat';'path2/file2.mat'}..
        conf_model.stimpath(:,1)= {.....
            ['..\..\Data\auditory_phonetic_linguistic_feauturs\' ...
                'Sound_SPEC\V1\Spec_64.mat'];...
            ['..\..\Data\auditory_phonetic_linguistic_feauturs\' ...
                'Montreal_forced_aligner\Phon_featur_V1.mat']};


%The 'stimtype_label' field specifies the unique identifier or field 
% name for each input file
        conf_model.stimtype_label={'SPEC';'stim'};
        
% Name of the stim file in during the analysis
        conf_model.stimtype = {'Spec_V1';'Phon_featur_Vrand'};

% detrending of the stim data       
        conf_model.detrend_type_stim='nan';
        
%The 'stimband' field specifies a subset of stimulus channels to include 
% in the analysis. If not defined, all available channels from each 
% stimulus file will be used by default. When it is used for one file, 
% it is necessary to explicitly define 'stimband' for every stimulus 
% file included in the analysis.       
        %conf_model.stimband = {[1:15],[1:15]}; % selet
%--------------------------------------------------------------------------
%% selecting stoires 
%--------------------------------------------------------------------------
%The cyclic mtrf toolbox allows for either processing a selection of i
% ndividual stories or processing groups of multiple stories within the 
% same models. However, merged stories are currently only supported in the 
% ICA space and NOT in the PCA space.

   % A)  selecting individual stories 
        % Which stories should be used? Each story is fitted with a 
        % different model. 
        conf_model.stories=[1,2,3,4,5,6];

   % B) merging stoire 
        % Which story list should be used? Each story list is fitted with a
        % different model.  Each story list has to be defined as a field 
        % in struct conf_model.merge_stories_def.
    
        conf_model.merge_stories=false;     % set to true to preoses 
                                            % merged stoires 
        %conf_model.merge_stories_list=[1]; % Specfies wwhich list of merges 
                                            % should be anyslies  
        
        %Defining tghe lists of stores    

        %conf_model.merge_stories_def.SM1=[1,2,3,4,5,6];  
                                            % (all stories merged)
        %conf_model.merge_stories_def.SMX=[x,x,x,x];      
                                            % (only stories x,x,x,x merged)

%% ------------------------------------------------------------------------
% defining how the stimulus is alight to the neural dat
%-------------------------------------------------------------------------
    %The toolbox aligns EEG/MEG or other neural recordings to the auditory 
    % stimuli using either only the first trigger or by interpolating all 
    % triggers. Using all triggers is generally recommended to safeguard 
    % against possible clock drifts.
   
    conf_model.aligne_type ='interpolate';  % options 'interpolate" 'first' 

                     
    % Note: Regardless of downsampling, alignment is performed using the 
    % recording's sampling rate. Therefore, it can benefit from stimulus 
    % representations at a higher frequency than the mTRF model's sampling 
    % rate.
             
%% ------------------------------------------------------------------------
% mTRF Model perameter 
%--------------------------------------------------------------------------
 %The toolbox contains two modeling approaches. The older model transforms 
 % and configures a conventional mTRF model, executing it using the 
 % original toolbox provided by Crosse et al. However, this only works 
 % if the original toolbox supports the selected settings. It is intended 
 % primarily for cross-referencing old results.

 %In contrast, the new mode uses recently written functions to optimize the 
 % analysis for modern computer hardware and supports most settings providet 
 % here  
    conf_model.mode='new';
  
    % TRF hyperparameters
        conf_model.tmin = -200; %(in ms)
        conf_model.tmax = 600;  %(in ms)
    % chosing the model type (currently only avilabel in the old mode)    
        conf_model. dirTRF = 1; % 1=Forward TRF model  
                                % -1=backwards TRF model 
   %Seiiting relatetd to how the data is sperated in k-kolds   
        conf_model.folds=[6];
        conf_model.partitiontype='multiwindow_denoise';  
   %'standard'(k segmants comprsing each only of on sub-segment)
        conf_model.subsegment_size=64;  % in sampel  
   % artifactrejection 
        conf_model.z_lim=5;  

   % settings used fore testing(pleas ignore)     
        conf_model.zeropadd_partitions=false;    
        % all subsegements are zero padded(only) 
        conf_model.zeropadd_partitions_length=53;
        % length of the zero padding in sampel points   
        conf_model.autocorr_padding=false;       
        % only intend for testing 



%% ------------------------------------------------------------------------                                                           
% regularisation settings (lambda) 
%--------------------------------------------------------------------------
   %The cyclic MTRF model in the new processing framework supports two 
   % estimation methods: k-fold cross-validation and numerical simulation. 
   % For reasons outlined in the accompanying manuscript, we generally 
   % recommend using numerical simulation.
    
    conf_model.lambdas_mode="simulation";  % Method used to determine the 
                                           % optimal ridge parameter.
                                           % "cross_validation",
                                           % "simulation"
   %Candidate values for the ride parameter: Both numerical simulation and 
   % cross-validation can only select from this set of values. To ensure 
   % robust results, manually verify that the estimated ride parameter 
   % does not always fall at the edge of the value set. Note: Using a 
   % larger set of lambda values can significantly slow down computation. 
   % If you do not wish to use OLS, set the lambda value to 0.
    conf_model.lambdas = cat(2,10.^(-2:1/3:9));
 
%% simulation settings (will be ignored in cross-validation)
%The settings used during the simulation of the ridge regression parameter. 
% See the Methods section of the publication for a detailed description.
   
        conf_model.lambda_settings.N=36;   % number of permuation used in 
                                           % the analysis 
       
        conf_model.lambda_settings.w_type="rand";
        %w-Type determines which type of convolution kernel is assumed 
        % during the simulation of the ride parameter  
        %   -"rand" fully random(nomral) matrix  (recommended)  
        %   -"experimantal" matrix comprised of 4 generators 
        conf_model.lambda_settings.noisetype='normal';
           % - normal (recommended) 
           % - unifom
           % - crosscorrelated (experimenetal) 
        conf_model.lambda_settings.Noise_level=16;
       
        
        % Trigger defaults 
        % Enter the average trigger offset times here to adjust for 
        % clock drifts. If unsure, do not change the preset values.
        conf_model.Trigger_times_sim=[1,2,3,4,5,6];
        conf_model.audiotime_offset_sim=[0,0,0,0,0,0];
        conf_model.validation_label=1;
%% ------------------------------------------------------------------------
% Permutaion setting
%--------------------------------------------------------------------------
    % Configures the settings of the permutation analysis. 
    % Please refer to the accompanying manuscript for a detailed explanation
    % of how to adjust these appropriately.
    conf_model.perm_an=true;  
    % works only in  the combination of mode "new" 
    conf_model.perm_type='cycel';  
    % Choose the permutation mode 
    % cycel supported (recommended)  
    % "local_shuffel" (experminetal) 
    % 'nan' no permuation
    conf_model.perm_N=100;%100 
    % Number of permuation (Please consider the longest autocorrelation 
    % length of the stimulus representation when adjusting this parameter.)

    conf_model.perm_fixed_channel =  {[1:19],[]...      % first  model
                                      ;[],[1:18]... % second model 
                                     ;[],[] }.';...
    % Determins which input should not be permuted. Each column 
    % corresponds to a different model, and each row corresponds 
    % to a different input type. The index array identifies which 
    % channel of the multichannel input should be considert. 
 
%% ------------------------------------------------------------------------
% Decomposing input spaces (experimental)
%-------------------------------------------------------------------------- 
    %Warning: This section contains only experimental approaches to 
    % regrouping the input channels. They are not fully supported yet and 
    % should be used only after careful review of the code.
    % 
    conf_model.corr_correction_mtrf=false;  % These two parameters should 
    conf_model.corr_correction=false;       % remain set to FALSE unless 
                                            % you are certain of their purpose.



    %% These parameters will be ignored if the above parameters are set to false.

    % Determines which input should consider as independe inputs. Each column 
    % corresponds to a different model, and each row corresponds 
    % to a different input type. The index array identifies which 
    % channel of the multichannel input should be considert. 
   