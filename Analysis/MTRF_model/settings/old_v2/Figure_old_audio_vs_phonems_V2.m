
% defining the cohort 
    conf_model.Sub=sort([1,2,3,4,9,10,15,16,17,19,20,21,22,23,24,25,26,27,5,7,8,11,12,13,18,28,29,30]);  
    % Number of subjects in the cohort
        conf_model.numSubjects = length(conf_model.Sub);  
%% ------------------------------------------------------------------------
% defining the EEG
%--------------------------------------------------------------------------
    % Which subset of electrodes to use
        conf_model.chansToRun = 1:64;%{1:64,1:32}
        conf_model.Input_data='../../Data/Processed_Data_BIDS/%s/CND';
        conf_model.fs=64;
    %  
        conf_model.detrend_type='nan';
        conf_model.detrend_type_stim='nan';
        conf_model.detrend_window_size=320 ;% 5*fs
    %
        conf_model.ICA_space=false;
        conf_model.path_ICA='../../Data/Processed_Data_BIDS/%s/CND_ICA';
        %conf_model.path_ICA_merg.SM1='..\..\Data\EEG\CND_ICA_merg\';
%% ------------------------------------------------------------------------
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
            'nan'};
        conf_model.stimpath(:,2)= {'nan';.....
            ['..\..\Data\auditory_phonetic_linguistic_feauturs\' ...
                'Montreal_forced_aligner\Phon_featur_V1.mat']...
                };

        conf_model.stimpath(:,3)= {.....
            ['..\..\Data\auditory_phonetic_linguistic_feauturs\' ...
                'Sound_SPEC\V1\Spec_64.mat'];...
            ['..\..\Data\auditory_phonetic_linguistic_feauturs\' ...
                'Montreal_forced_aligner\Phon_featur_V1.mat']};
%

%The 'stimtype_label' field specifies the unique identifier or field 
% name for each input file
        conf_model.stimtype_label={'SPEC';'stim'};
        
% Name of the stim file in during the analysis
           conf_model.stimtype = {'Spec_V1';
                                  'Phon_featur_V1'};

% detrending of the stim data       
        conf_model.detrend_type_stim='nan';
        

% detrending of the stim data       
        conf_model.detrend_type_stim='nan';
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
% Model perameter 
%--------------------------------------------------------------------------
    conf_model.mode='new';
    % TRF hyperparameters
        conf_model.tmin = -200; %(in ms)
        conf_model.tmax = 600;  %(in ms)
        conf_model. dirTRF = 1; % 1=Forward TRF model  
                                %-1=backwards TRF model 
   %Seiiting relatetd to how the data is sperated in k-kolds   
        conf_model.folds=[6];
        conf_model.partitiontype='standard';  
   %'standard'(k segmants comprsing each only of on sub-segment)
        %conf_model.subsegment_size=64;  % in sampel  
   % artifactrejection 
        %conf_model.z_lim=5;  
   % settings used fore testing(pleas irgnor)     
        %conf_model.zeropadd_partitions=false;    %  all subsegements are zero padded(only) 
        %conf_model.zeropadd_partitions_length=53;%  length of the zero padding in sampel points   
        %conf_model.autocorr_padding=false;       %  only intend for testing 
                                                           
% lambda optimation settionn
    conf_model.lambdas_mode="cross_validation"; % "cross_validation","simulation"
    conf_model.lambdas = cat(2,10.^(-2:1/3:9));% test 
        % a larger set of lambdas is slower.lambdas=0 corresponsd to OLS
    conf_model.validation_label=1;
    % simulation setting
        % conf_model.lambda_settings.N=36;
        % conf_model.lambda_settings.w_type="rand";
        % conf_model.lambda_settings.noisetype='normal';
        % %conf_model.lambda_settings.chan_N=64;
        % conf_model.lambda_settings.Noise_level=16;

%% ------------------------------------------------------------------------
%Permutaion setting
%--------------------------------------------------------------------------
    conf_model.perm_an=false %true;  % works onlz in  the combination of mode "new" and "mutli"
    conf_model.perm_N=1 % 00; 

    conf_model.perm_type='nan';  % works onlz in  the combination of mode "new" and "mutli"
    %conf_model.perm_N=100; 
    

     conf_model.corr_correction=false;

    conf_model.corr_correction_mtrf=false;
    conf_model.corr_correction_mtrf_replace='append';

    conf_model.out_path_model='..\..\Data\model\' ;



















