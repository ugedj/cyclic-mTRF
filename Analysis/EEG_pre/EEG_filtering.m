%% EEG_filtering.m
% *** Step 3 ***
% Does some minor preprocessing of the dataSubX.matfiles 
% * Bandpassi filtering filtering (1-8 Hz etc)
% * downsampleing
% KD 14.07.2025
close all
% load settings
global filer_settings 
temp_path=['settings\'  filer_settings '.m'];
run(temp_path)
global conf_filt

% check antialiasing 
if conf_filt.downFs < conf_filt.bandpassFilterRange(2)*2
    disp(['Warning: Be careful. The low-pass filter should use a cut-off' ...
        ' frequency smaller than downFs/2'])
end
global Sub
global rawEEGPath_filterd;
%% Preprocess EEG - Natural speech listening experiment
try
    pool=parpool('Processes',9)   % suffer stories
catch
    delete(gcp('nocreate'))
    pool=parpool('Processes',9)
end
conf_filtt=conf_filt;
Subt=Sub
rawEEGPath_filterdt=rawEEGPath_filterd
parfor iiSubt = 1:size(Sub,2)
    iiSub=Subt(iiSubt)
    % Loading EEG data
     %clear EEG    
    % load set file for this subject
    setName = [rawEEGPath_sets,'/Sub',num2str(iiSub),'.set']; 
    disp(['Loading EEG data: ',setName])
    EEG = pop_loadset('filename',setName);
    % logging the fiter config 
    EEG.filter_conf= conf_filtt;

    % Remove everything up to 2s before the first audio file starts
    EEG = pop_rmdat( EEG, {'condition 32'},[-2 Inf] ,0);
    EEG = pop_chanedit(EEG, 'lookup',conf_filtt.Chanloc_path);
    

    % Filtering - LPF (low-pass filter)
    if conf_filtt.bandpassFilterRange(2) > 0
        hd = getLPFilt(EEG.srate,conf_filtt.bandpassFilterRange(2));
        EEG.data = filtfilthd(hd,EEG.data,conf_filtt.method);   
    end
        % Filtering - HPF (high-pass filter)
    if conf_filtt.bandpassFilterRange(1) > 0 
        hd = getHPFilt(EEG.srate,conf_filtt.bandpassFilterRange(1));
        EEG.data = filtfilthd(hd,EEG.data,conf_filtt.method); 
    end
    % Downsampling EEG and external channels

      EEG.data = downsample(EEG.data.',EEG.srate/conf_filtt.downFs).';
      EEG.srate=EEG.filter_conf.downFs; 
      EEG.times=1000/EEG.filter_conf.downFs*([1:size(EEG.times,2)]-1);
    

    %% Re-referencing EEG data
    EEG = pop_reref( EEG, conf_filtt.reRefType);
    
    %% Replacing bad channels 
        % tbd
    %% ICA (not tested)
    %      EEG = pop_runica(EEG, 'icatype', 'picard', 'maxiter',500);
    %      EEG = pop_iclabel(EEG, 'default');
    %      EEG = pop_icflag(EEG, [NaN NaN;NaN NaN;0.9 1;NaN NaN;NaN NaN;NaN NaN;NaN NaN]);
    %      EEG = pop_subcomp( EEG, [], 0);

   
   if isfield(conf_filtt,'rawEEGPath_filterd')
    pop_saveset(EEG,'filepath',conf_filtt.rawEEGPath_filterd,'filename',['Sub' int2str(iiSub) '.set']);
   else
       pop_saveset(EEG,'filepath',rawEEGPath_filterdt,'filename',['Sub' int2str(iiSub) '.set']);
   end
end
