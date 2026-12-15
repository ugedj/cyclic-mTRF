%% segmenting.m
% *** Step 4 ***
%separates the different stories and formates the neural data to be
%compatible with the m-TRF library
% KD 14.07.2025

%% load settings
clear variables
close all
Number=0;
log={};
global Sub conf_segmenting rawAudioPath EEG_target_event ...
    rawEEGPath_filterd EEGPath_dataCND segmenting_settings_config...
    Trigger_per_strory 

try

    run(['settings\' segmenting_settings_config '.m'])
    if strcmp (segmenting_settings_config ,'segmenting_default')
        disp(sprintf(['[' 8 'Warning]' 8 ': No custom trigger fixing specified. Proceeding with:' ...
            ' <strong>"[' 8 'trigger_fix_default.m]' 8 ...
            '"</strong>. Please create it if\n necessary. Analysis will'...
            ' proceed with the default settings,\n  which might not'...
            ' be appropriate for your data sets.']));

    end
catch
    disp(sprintf(['[' 8 'Warning]' 8 ': Could not locate <strong>"[' 8 ...
        segmenting_settings_config '.m]' 8 ...
        '"</strong>. Please create it if\n necessary. Analysis will'...
        ' proceed with the default settings,\n  which might not'...
        ' be appropriate for your data sets.']));
        run('settings\segmenting_default.m');
end



%% loading timing of trigger

audioFiles = conf_segmenting.audiofiles;
nAudioFiles = length(audioFiles);           % number of audio files

% Get audio length and number
audioLengths = zeros(nAudioFiles,1);
all_audio_trigger=0;
for iiAudio = 1:nAudioFiles
    [xAudio,fsAudio] = audioread([rawAudioPath,audioFiles{iiAudio}]);
    audioLengths(iiAudio) = length(xAudio)/fsAudio; % seconds


    Trigger=xAudio(:,2).';
    temp=Trigger(2:end)-Trigger(1:end-1);
    index=find(temp>0.01);

    if isfield(conf_segmenting,'select_audiotrigger')
        index=index(conf_segmenting.select_audiotrigger);
    end
    index_b=[1,find(index(2:end)-index(1:end-1)>10000)+1];

    index=(index(index_b));
    all_audio_trigger=all_audio_trigger+size( index_b,2);
    Trigger_times.(['S' num2str(iiAudio)])= (index(1:end)-index(1))/fsAudio;
    %Cross-referencing the configuration file.
   if Trigger_per_strory(iiAudio)~= size(index_b,2)
          disp(sprintf(['Warning:in Story S%d expected ' ...
                '%d triggers but instead found %d triggers.']...
                ,iiAudio ...
                ,Trigger_per_strory(iiAudio) ...
                ,size(index_b,2)))
                disp('Press any key to continue...');
                pause;
         
   end
end

trigCode_audioStart =  1:nAudioFiles;
global PI

  %% segment the data an convert to the CND 'neural' format
for iiSub = Sub                  % for each subject
    clear EEG
    % load set file for this subject
    if ~isfield(conf_segmenting,'data_path')
        if contains(rawEEGPath_filterd ,"%s")
            path_temp=sprintf(rawEEGPath_filterd,PI.(sprintf( 'sub%03d', iiSub )).ParticipantID)
          
           setName = [path_temp,'/Sub',num2str(iiSub),'.set'];
        else
            setName = [rawEEGPath_filterd,'/Sub',num2str(iiSub),'.set'];
        end
        disp(['Loading EEG data: ',setName])
        EEG = pop_loadset('filename',setName);
    else
        setName = [conf_segmenting.data_path,'/Sub',num2str(iiSub),'.set'];
        disp(['Loading EEG data: ',setName])
        EEG = pop_loadset('filename',setName);
        % Remove everything up to 2s before the first audio file starts
        EEG = pop_rmdat( EEG, {'condition 32'},[-2 Inf] ,0);
    end
if strcmp(EEG.event(1).type,'boundary')
    EEG.event=EEG.event(2:end);
end





    %% checking trigger

    %finding the trigger candidates
    index=find(contains({EEG.urevent.type},EEG_target_event));
    % removing trigger form before the first story
    if all_audio_trigger~= size(index,2)
        try
            index_c=find(contains({EEG.urevent.type},'256'));
            index=index(find(index>index_c(1)));
        catch
            index_c=find(contains({EEG.urevent.type},'boundary'));
            index=index(find(index>index_c(1)));
        end
    end
    % Identifying the beginning and end of the story
    index_start=index([0,find(index(2:end)-index(1:end-1)>2)]+1);
    index_end=index([find(index(2:end)-index(1:end-1)>2),size(index,2)]);
    % checking nummber of triggers in each story
    temp=zeros(1,nAudioFiles);
    for ii_story=1:nAudioFiles
        temp(ii_story)=...
        sum((index>=index_start(ii_story)).*(index<=index_end(ii_story)))...
            -size(Trigger_times.(['S' num2str(nAudioFiles)]),2);
    end
    stories=find(temp==0);
    
    trigsCode=[];
    for ii_story=1:nAudioFiles
        if temp(ii_story)==0
            trigsCode = [trigsCode,find([EEG.event.urevent]==index_start(ii_story))];
        else
            trigsCode = [trigsCode,-1];
            log=cat(2,log,['sub' num2str(iiSub),'_' ,'',num2str(ii_story), conf_segmenting.audiofiles{ii_story}])
        end
    end
    neural.stories=stories;


    for ii_story=stories
        shift=EEG.urevent(index_start(ii_story)).latency-EEG.event(trigsCode(ii_story)).latency-1;
        temp=find((index>=index_start(ii_story)).*(index<=index_end(ii_story)));
        temp2=[EEG.urevent(index(temp)).latency]-shift;
        % observed time -expected time
        temp3=temp2-Trigger_times.(['S' num2str(ii_story)])*conf_segmenting.fsEEG;
        s=conf_segmenting.fsdown/conf_segmenting.fsEEG;
        temp4=round((temp3*s-floor(temp2(1)*s))/s);
        neural.audiotime_offset.(['S' num2str(ii_story)])=temp4/conf_segmenting.fsEEG;
    end
    if isfield(EEG,'filter_conf')
        neural.filter_conf=EEG.filter_conf;
    end
    neural.conf_segmenting=conf_segmenting;
    neural.Trigger_times=Trigger_times;
    % Info for eeg structure
    neural.dataType =  conf_segmenting.dataType;
    neural.deviceName = conf_segmenting.deviceName ;
  
    neural.fs = EEG.srate;
    neural.chanlocs = EEG.chanlocs;

    % Segment EEG based on trial length
    neural.data = cell(1,length(trigCode_audioStart));
    neural.extChan{1}.data = cell(1,length(trigCode_audioStart));
    neural.extChan{1}.description = 'Other external channels'; % you can change this so that it fits your experiment


        % time of the event 
    trigsSample = cell2mat({EEG.event(1:nAudioFiles).latency})';
    trigsSample = [trigsSample;1e10];
    for iiSegment = stories
        % Calculating which audio file and condition were used in this segment
        % this is superfluous because each story is only heard once but
        % could be used to accommodate fancier situations I guess
        iiAudio = mod(trigsCode(iiSegment)-1,nAudioFiles)+1; % e.g., trig 21 indicates audio 1 cond 2,
        % when only 20 audio files are involved
        iiCond = floor((trigsCode(iiSegment)-1)/nAudioFiles)+1;
        % Calculating samples for the chunking
        stimStart = uint32(floor(trigsSample(iiSegment)*EEG.srate/conf_segmenting.fsEEG));
        stimEnd = uint32(stimStart + audioLengths(iiAudio)*EEG.srate);
        % limeting to avialbel data
        
        stimEnd =min( stimEnd,floor(trigsSample(iiSegment+1)*EEG.srate/conf_segmenting.fsEEG));
        stimEnd=min( stimEnd,size(EEG.data,2));
        neural.data{iiSegment} = EEG.data(conf_segmenting.eegChannelsIdxs,stimStart:stimEnd)';
        neural.extChan{2}.data{iiSegment} = EEG.data(conf_segmenting.eegOtherExt,stimStart:stimEnd)';   % other external channels
    end
    fprintf('Done subject Sub%d\n',iiSub);
    %Save eeg
    if ~isfield(conf_segmenting, 'EEGPath_dataCND')
        if contains(EEGPath_dataCND,"%s")
            path_temp_save=sprintf(EEGPath_dataCND,PI.(sprintf( 'sub%03d', iiSub )).ParticipantID)
            mkdir(path_temp_save)
             save([path_temp_save,'/Sub',num2str(iiSub),'.mat'], 'neural');
        else
            save([EEGPath_dataCND,'/Sub',num2str(iiSub),'.mat'], 'neural');
        end
    else
        save([conf_segmenting. EEGPath_dataCND,'/Sub',num2str(iiSub),'.mat'], 'neural');
    end

end
clear variables




