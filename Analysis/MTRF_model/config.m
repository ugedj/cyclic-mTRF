
global Model_name_L

Model_name_L = {'Speaker_modelV3\No_speaker_model_rt_chan_eval_eeg'}

% Model_name_L = {   'old_v2\ICA_SegmentaionV2',...
%     'Speaker_modelV2\No_speaker_model', ...
%     'Speaker_modelV2\No_speaker_model_eval_eeg', ....
%     'old_v2\Figure_old_audio_vs_phonems_V2',...
%     'old_v2\Segmentaion'}
for i=1:size(Model_name_L,2)

if ~isfile(['settings\' Model_name_L{i} '.m'])
x=1
end
end
%
%{'\Phon_val\Res_4\Adults_32_phon_val_V2_full_spec_test'}

% {'\Phon_val\Res_4\Adults_32_phon_val_V2_full_spec_test3'}




%% ------------------------------------------------------------------------
% defining parpoll settings
%--------------------------------------------------------------------------
global model_Threads_count pool_flag test_flag;
model_Threads_count=15;
pool_flag=true;%
test_flag=true;%

if test_flag
    pool_flag=false;%
end
