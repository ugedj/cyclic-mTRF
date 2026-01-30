%% fixTriggersandSave
% *** Step 2 ***
% This is the first step in processing mTRF data.
% It imports raw BDF files, removes extraneous triggers, saves as an EEGLAB set
% TODO:
%  1) fix file/set naming to pair specific subject #s to specific BDF files to
%  import
%  2) fix the trigger rejection process so that it retains the original USB triggers
% KD 14.07.2025
eeglab nogui;

global rawEEGPath;

bdfFiles = dir(fullfile(rawEEGPath, '*.bdf'));
% which files to process, e.g., 1:12 processes subs 1-12
global Sub;
global PI
run('trigger_fix\V1.m')

for iiSub = Sub                  % for each subject
    clear eeg
    rawFileName = char(strcat(PI.(sprintf( 'S%03d', iiSub )).ParticipantID ,'.bdf'));
    % MFJ how to use the EEGLAB biosig import fn
    EEG = pop_biosig(fullfile(rawEEGPath, rawFileName), 'ref',[67 68] ,'refoptions',{'keepref','on'});

    % manuelly fixing trigger
    if isfield(Trig_fix.add,sprintf( 'S%03d', iiSub ))
        temp= Trig_fix.add.(sprintf( 'S%03d', iiSub ))
        for E=fields(temp).'
            index=[EEG.event.latency]>temp.(E{1}).latency
            EEG.urevent([false,index])=EEG.urevent(index);
            EEG.event([false,index])=EEG.event(index);
            for i=find([false,index])
                EEG.event(i).urevent=EEG.event(i).urevent+1;
            end
            i=min(find(index));
            EEG.urevent(i).type=temp.(E{1}).type;
            EEG.event(i).type=temp.(E{1}).type;

            EEG.urevent(i).edftype=temp.(E{1}).edftype;
            EEG.event(i).edftype=temp.(E{1}).edftype;

            EEG.urevent(i).latency=temp.(E{1}).latency;
            EEG.event(i).latency=temp.(E{1}).latency;


        end

    end


    if isfield(Trig_fix.rm,sprintf( 'S%03d', iiSub ))
        temp= Trig_fix.rm.(sprintf( 'S%03d', iiSub ))
        for E=fields(temp).'
            index=[EEG.event.latency]>temp.(E{1}).latency

            i=find([EEG.event.latency]==temp.(E{1}).latency)-1;

            EEG.urevent(i).type=temp.(E{1}).type;
            EEG.event(i).type=temp.(E{1}).type;

            EEG.urevent(i).edftype=temp.(E{1}).edftype;
            EEG.event(i).edftype=temp.(E{1}).edftype;

            EEG.urevent(i).latency=temp.(E{1}).latency;
            EEG.event(i).latency=temp.(E{1}).latency;


            EEG.urevent(index(2:end))=EEG.urevent(index);
            EEG.event(index(2:end))=EEG.event(index);

            EEG.urevent=EEG.urevent(1:(end-1));
            EEG.event=EEG.event(1:(end-1));


            for i=find(index(2:end))
                EEG.event(i).urevent=EEG.event(i).urevent-1;
            end

        end

    end




    % Initialize an empty array to store the indexes
    indexes = [];

    % Loop through the EEG.event structure starting from the second element
    for i = 2:length(EEG.event)
        % Check if the current event matches 'condition 32'
        if strcmp(EEG.event(i).type, 'condition 32')
            % Check if the previous event does not match 'condition 32'
            if ~strcmp(EEG.event(i-1).type, 'condition 32')
                % Add the index to the array
                indexes = [indexes, i];
            end
        end
    end

    % Create a logical array to keep only the identified indexes
    keepIndexes = false(1, length(EEG.event));
    keepIndexes(indexes) = true;




    sprintf( 'S%03d', iiSub )

    % Filter the EEG.event structure to keep only the identified indexes
    EEG.event = EEG.event(keepIndexes);
    samplesArray = [EEG.event.latency];
    % Initialize an empty cell array to store the time values
    timeArray = cell(1, length(samplesArray));

    % write the file -- this overwrites the original file!

    global rawEEGPath_sets;
    pop_saveset(EEG,'filepath',rawEEGPath_sets,'filename',['Sub' int2str(iiSub) '.set']);


    % %% this is just some sanity checking
    % % Loop through the samples array and convert each value
    % for i = 1:length(samplesArray)
    %     % Convert samples to total seconds
    %     totalSeconds = samplesArray(i) / EEG.srate;
    %
    %     % Extract minutes, seconds, and milliseconds
    %     minutes = floor(totalSeconds / 60);
    %     seconds = floor(mod(totalSeconds, 60));
    %     milliseconds = round((totalSeconds - floor(totalSeconds)) * 1000);
    %
    %     % Store the time value in the cell array
    %     timeArray{i} = sprintf('%02d:%02d:%03d', minutes, seconds, milliseconds);
    % end
    %
    %
    %
    % % Display the updated EEG.event structure
    % disp(iiSub);
    % disp(strjoin(timeArray, ', '));


end