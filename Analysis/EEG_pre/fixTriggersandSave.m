%% fixTriggersandSave
% *** Step 2 ***
% This is the first step in processing mTRF data.
% It imports raw BDF files, removes extraneous triggers, saves as an EEGLAB set

global Trig_fix rawEEGPath Sub PI trigger_fix_config  EEG_ref EEG_refoptions ...
    rawEEGPath_sets EEG_target_event Trigger_per_strory Triger_fix_halt import_type;
switch import_type
    case "bdf"
        bdfFiles = dir(fullfile(rawEEGPath, '*.bdf'));
    case "fif"
        load(fullfile(rawEEGPath, 'data_list.mat'))
end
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

    switch import_type
        case "bdf"
            try
                try
                    rawFileName = char(strcat(PI.(sprintf( 'Sub%d', iiSub )).ParticipantID ,'.bdf'));
                catch
                    rawFileName = char(strcat(PI.(sprintf( 'S%03d', iiSub )).ParticipantID ,'.bdf'));

                end
            catch
                try
                    temp_name=strcat(PI.(sprintf( 'sub%03d', iiSub )).ParticipantID);
                    rawFileName = [temp_name '\eeg\'  temp_name  '_task-listening_eeg.bdf'];

                catch
                    rawFileName = char(sprintf( 'Sub%d.bdf', iiSub ));
                end
            end
            try
                EEG = pop_biosig(fullfile(rawEEGPath, rawFileName), ...
                    'ref', EEG_ref ,...
                    'refoptions',EEG_refoptions);
            catch
                rawFileName = char(sprintf( 'Sub%d_1.bdf', iiSub ));

                EEG = pop_biosig(fullfile(rawEEGPath, rawFileName), ...
                    'ref', EEG_ref ,...
                    'refoptions',EEG_refoptions);
                sub_f_n=1;
                while true
                    sub_f_n=sub_f_n+1
                    rawFileName = char(sprintf( 'Sub%d_%d.bdf', iiSub ,sub_f_n));
                    try
                        EEGt = pop_biosig(fullfile(rawEEGPath, rawFileName), ...
                            'ref', EEG_ref ,...
                            'refoptions',EEG_refoptions);
                        EEG=pop_mergeset(EEG,EEGt);
                    catch
                        break
                    end
                end

            end

            % manuelly fixing trigger


            EEG = Manuel_trigger_fix(EEG,Trig_fix,iiSub);
            events = struct2table(EEG.event);
            if sum(strcmp(events.type,'condition 32'))==sum(Trig_fix.Triger_per_story)
                events=events(strcmp(events.type,'condition 32'),:)
                events.duration = zeros(height(events),1);
                iie = 0;
                iis = 0;
                for f=Trig_fix.audiofiles
                    iis=iis+1;
                    for jj =1:Trig_fix.Triger_per_story(iis)
                        iie=iie+1;
                        temp_event=split(f{1},'.')
                        temp_event=[temp_event{1} '_trigger_' num2str(jj)]
                        events(iie,:).type{1}=temp_event 
                        events(iie,:).duration=0;
                    end
                end
                events.latency
                events.Properties.VariableNames{'latency'} = 'onset';
                events.Properties.VariableNames{'type'} = 'trial_type';
            else
                x=1
            end

           events = movevars(events, 'duration', 'Before', 1);
           events = movevars(events, 'onset', 'Before', 1);
            save_path= [rawEEGPath sprintf('\\sub-%03d\\eeg\\sub-%03d_task-listening_events.tsv',iiSub,iiSub)]
            writetable(events, save_path, ...
                'FileType', 'text', 'Delimiter', '\t');
      



            EEG = pop_chanedit(EEG, 'lookup',Trig_fix.Chanloc_path);
         
            subID = sprintf('sub-%03d', iiSub);

            % Channel names
            name = string({EEG.chanlocs.labels})';

            % Channel types
            type = upper(string({EEG.chanlocs.type})');
            type(type == "" | ismissing(type)) = "EEG";

            % Units (assuming EEG.data is in microvolts)
            units = repmat("uV", EEG.nbchan, 1);

            % Sampling frequency
            sampling_frequency = repmat(EEG.srate, EEG.nbchan, 1);

            % Status
            status = repmat("good", EEG.nbchan, 1);

            % Status description
            status_description = repmat("n/a", EEG.nbchan, 1);

            % Create BIDS table
            T = table(name, type, units, sampling_frequency, ...
                status, status_description);

            % Save as TSV
           
            save_path= [rawEEGPath sprintf('\\sub-%03d\\eeg\\sub-%03d_task-listening_channels.tsv',iiSub,iiSub)]
            writetable(T(1:64,:), save_path, ...
                'FileType', 'text', ...
                'Delimiter', '\t');


            clear T
            subID = sprintf('sub-%03d', iiSub);

            % Electrode names
            name = string({EEG.chanlocs(1:64).labels})';

            % Electrode coordinates
            x = [EEG.chanlocs(1:64).X]';
            y = [EEG.chanlocs(1:64).Y]';
            z = [EEG.chanlocs(1:64).Z]';

            % Create BIDS table
            T = table(name, x, y, z);

            % Save TSV
          
            save_path= [rawEEGPath sprintf('\\sub-%03d\\eeg\\sub-%03d_electrodes.tsv',iiSub,iiSub)]
            writetable(T, save_path, ...
                'FileType', 'text', ...
                'Delimiter', '\t');
        %%
                coordsystem.EEGCoordinateSystem = 'Other';
                coordsystem.EEGCoordinateUnits = 'mm';
                coordsystem.EEGCoordinateSystemDescription = ...
                    'Cartesian electrode coordinates exported from EEGLAB.';
                
                % Convert structure to JSON
                jsonText = jsonencode(coordsystem, PrettyPrint=true);
                
                % Save JSON file

                filename= [rawEEGPath sprintf('\\sub-%03d\\eeg\\sub-%03d_coordsystem.json',iiSub,iiSub)];
                fid = fopen(filename, 'w');
                fprintf(fid, '%s', jsonText);
                fclose(fid);

%%
         clear events
            % events.onset.Description = 'Event onset';
            % events.onset.Units = 'smaple';
            % 
            % events.duration.Description = 'Event duration';
            % events.duration.Units = 'smaple';
            % 
            events.edftype.Description = ...
                'Original event type from the EEG recording file.';
            events.urevent.Description = ...
                'Original urevent type from the EEG recording file.';
            jsonText = jsonencode(events, PrettyPrint=true);
            
           filename= [rawEEGPath sprintf('\\sub-%03d\\eeg\\sub-%03d_task-listening_events.json',iiSub,iiSub)];
           
            fid = fopen(filename, 'w');
            fprintf(fid, '%s', jsonText);
            fclose(fid);
            


        case "fif"
            clear EEGt
            EEG=struct();
            iif=0;
            temp=struct();
            for f= data_list.(sprintf( 'Sub%d', iiSub ))
                rawFileName = f{1};
                iif=iif+1;
                EEGt = pop_fileio(fullfile(rawEEGPath, rawFileName),...
                    'dataformat','auto');
                EEGt= pop_reref(  EEGt, EEG_ref ,...
                    'keepref',EEG_refoptions{2});
                temp(1,1).type= 'boundary';
                temp(1,1).duration=1;
                temp(1,1).latency=1;
                temp(1,1).urevent=1



                temp(1,2).type= EEG_target_event;
                temp(1,2).duration=1;
                temp(1,2).latency=Trig_fix.auto_delays(iif);
                temp(1,2).urevent=2

                temp(1,3).type= 'Non';
                temp(1,3).duration=1;
                temp(1,3).latency=size(EEGt.data,2)-1;
                temp(1,3).urevent=3

                EEGt.event=temp;
                EEGt.urevent=temp;
                try
                    EEG=pop_mergeset(EEG,EEGt)
                catch
                    EEG=EEGt
                end
                clear EEGt
            end


    end
    %% fixining chanel labels
    global Chan_fix

    if isfield(Trig_fix,"Chan_fix")

        for ct=fields(Trig_fix.Chan_fix).'
            it=str2num(ct{1}(2:end))

            for ii= 1:size(EEG.chanlocs,1)
                % updating ref_chanells

                EEG.chanlocs(ii).ref=replace(EEG.chanlocs(ii).ref ...
                    , EEG.chanlocs(it).labels  ...
                    ,Trig_fix.Chan_fix.(ct{1}).label)
            end


            EEG.chanlocs(it).labels = Trig_fix.Chan_fix.(ct{1}).label ;
            EEG.chanlocs(it).type = Trig_fix.Chan_fix.(ct{1}).type ;
            EEG = eeg_checkset(EEG);



        end
    end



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

    indexes_check =[indexes ,size(EEG.event,2)];
    % check number of stories


    if size(indexes_check,2)-1 ~=size(Trigger_per_strory,2)
        disp(sprintf(['Warning: Subject Sub%d %d stoires expected  but ' ...
            '%d instead found %d stories.']...
            , iiSub ,size(Trigger_per_strory,2) ,size(indexes_check,2)-1))
        disp('Press any key to continue...');
        pause;
    end

    % check number of trigger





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
    try
        if contains(rawEEGPath_sets,"%s")
            path_temp_save=sprintf(rawEEGPath_sets,PI.(sprintf( 'sub%03d', iiSub )).ParticipantID)
            mkdir(path_temp_save)

            pop_saveset(EEG,'filepath',path_temp_save,'filename',['Sub' int2str(iiSub) '.set'])
        else
            pop_saveset(EEG,'filepath',rawEEGPath_sets,'filename',['Sub' int2str(iiSub) '.set']);
        end
    catch
        disp([rawEEGPath_sets 'Save path not found Press any key to continue(data will not be saved)...']);
        pause;
    end

end