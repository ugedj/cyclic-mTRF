%% fixTriggersandSave
% *** Step 2 ***
% This is the first step in processing mTRF data.
% It imports raw BDF files, removes extraneous triggers, saves as an EEGLAB set

global Trig_fix rawEEGPath Sub PI trigger_fix_config  EEG_ref EEG_refoptions ...
rawEEGPath_sets EEG_target_event Trigger_per_strory Triger_fix_halt;

bdfFiles = dir(fullfile(rawEEGPath, '*.bdf'));

%% load settings

try

    run(['settings\' trigger_fix_config '.m'])
    if strcmp (trigger_fix_config ,'trigger_fix_default')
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
        run(['settings\trigger_fix_default.m'])
end



%% Main script

for iiSub = Sub                  % for each subject
    clear eeg
    % load raw data ()  
        rawFileName = char(strcat(PI.(sprintf( 'Sub%d', iiSub )).ParticipantID ,'.bdf'));
        EEG = pop_biosig(fullfile(rawEEGPath, rawFileName), 'ref', EEG_ref ,'refoptions',EEG_refoptions);
    % manuelly fixing trigger
        EEG = Manuel_trigger_fix(EEG,Trig_fix,iiSub);


    % Find the first trigger of each story.
    indexes = [];
    for i = 2:length(EEG.event)
        % Check if the current event matches EEG_target_event
        if strcmp(EEG.event(i).type, EEG_target_event)
            % Check if the previous event does not match EEG_target_event
            if ~strcmp(EEG.event(i-1).type, EEG_target_event)
                % Add the index to the array
                indexes = [indexes, i];
            end
        end
    end

    % check number of trigger
    indexes_check =[indexes ,size(EEG.event,2)];
    for jj=1:size(indexes_check,2)-1
        temp={EEG.event.type};
        
        count=sum(strcmp(temp(indexes_check(jj):indexes_check(jj+1)-1),EEG_target_event));
        if count~= Trigger_per_strory(jj)
            disp(sprintf(['Warning: Subject Sub%d in Story S%d expected ' ...
                '%d triggers but instead found %d triggers.']...
                , iiSub ,jj,Trigger_per_strory(jj) ,count))
            if Triger_fix_halt
                disp('Press any key to continue...');
                pause;
            end
        end
    

    end



    % Filter the EEG.event structure to keep only the identified indexes
    EEG.event = EEG.event(indexes);

    % save the data 
    pop_saveset(EEG,'filepath',rawEEGPath_sets,'filename',['Sub' int2str(iiSub) '.set']);



end