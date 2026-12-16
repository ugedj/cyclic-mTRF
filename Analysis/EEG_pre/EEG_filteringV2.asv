%% EEG_filtering.m
% *** Step 3 ***
% Does some minor preprocessing of the dataSubX.matfiles 
% * Bandpassi filtering filtering (1-8 Hz etc)
% * downsampleing
% KD 14.07.2025
global EEG_filtering_settings_config conf_filt Sub rawEEGPath_filterd parpoolsize EEG_target_event

%% Preprocess EEG - Natural speech listening experiment
try
    pool=parpool('Processes',parpoolsize)   % suffer stories
catch
    delete(gcp('nocreate'))
    pool=parpool('Processes',parpoolsize)
end

close all
% load settings


%% load settings

try

    run(['settings\' EEG_filtering_settings_config '.m'])
    if strcmp (EEG_filtering_settings_config ,'EEG_filtering_settings_default')
        disp(sprintf(['[' 8 'Warning]' 8 ': No custom trigger fixing specified. Proceeding with:' ...
            ' <strong>"[' 8 'trigger_fix_default.m]' 8 ...
            '"</strong>. Please create it if\n necessary. Analysis will'...
            ' proceed with the default settings,\n  which might not'...
            ' be appropriate for your data sets.']));

    end
catch
    disp(sprintf(['[' 8 'Warning]' 8 ': Could not locate <strong>"[' 8 ...
        trigger_fix_config '.m]' 8 ...
        '"</strong>. Please create it if\n necessary. Analysis will'...
        ' proceed with the default settings,\n  which might not'...
        ' be appropriate for your data sets.']));
        run(['settings\EEG_filtering_settings_default.m'])
end



% check antialiasing 
if conf_filt.downFs < conf_filt.bandpassFilterRange(2)*2
    disp(['Warning: Be careful. The low-pass filter should use a cut-off' ...
        ' frequency smaller than downFs/2'])
end


conf_filtt=conf_filt;
Subt=Sub;
rawEEGPath_filterdt=rawEEGPath_filterd;
EEG_target_eventt=EEG_target_event;
%% parfor
for iiSubt = 1:size(Sub,2)
    iiSub=Subt(iiSubt)
    % Loading EEG data
   
    % load set file for this subject
    if contains(rawEEGPath_sets,"%s")
           path_temp=sprintf(rawEEGPath_sets,PI.(sprintf( 'sub%03d', iiSub )).ParticipantID);
           setName = [path_temp,'/Sub',num2str(iiSub),'.set'];

    else
    setName = [rawEEGPath_sets,'/Sub',num2str(iiSub),'.set']; 
    end
    disp(['Loading EEG data: ',setName])
    EEG = pop_loadset('filename',setName);
    % logging the fiter config 
    EEG.filter_conf= conf_filtt;

    % Remove everything up to 2s before the first audio file starts
    EEG = pop_rmdat( EEG, {EEG_target_eventt},[-2 Inf] ,0);
    EEG = pop_chanedit(EEG, 'lookup',conf_filtt.Chanloc_path);
    

    % Filtering - LPF (low-pass filter)
    if conf_filtt.bandpassFilterRange(2) > 0
        hd = getLPFilt(EEG.srate,conf_filtt.bandpassFilterRange(2));
        EEG.data = filtfilthd(hd,EEG.data.',conf_filtt.method).';   
    end
        % Filtering - HPF (high-pass filter)
    if conf_filtt.bandpassFilterRange(1) > 0 
        hd = getHPFilt(EEG.srate,conf_filtt.bandpassFilterRange(1));
        EEG.data = filtfilthd(hd,EEG.data.',conf_filtt.method).'; 
    end
    % Downsampling EEG and external channels
    
      EEG.data = downsample(EEG.data.',EEG.srate/conf_filtt.downFs).';
      EEG.srate=EEG.filter_conf.downFs; 
      EEG.times=1000/EEG.filter_conf.downFs*([1:size(EEG.times,2)]-1);
    

    %% Re-referencing EEG data
    EEG = pop_reref( EEG, conf_filtt.reRefType,'keepref' ,'on');
    
    if contains(rawEEGPath_filterdt,'%s')
          path_temp_save=sprintf(rawEEGPath_filterdt,PI.(sprintf( 'sub%03d', iiSub )).ParticipantID)
            mkdir(path_temp_save)
            pop_saveset(EEG,'filepath',path_temp_save,'filename',['Sub' int2str(iiSub) '.set']);
    else
     pop_saveset(EEG,'filepath',rawEEGPath_filterdt,'filename',['Sub' int2str(iiSub) '.set']);
    end
end
delete(gcp('nocreate'));
