function [stim_data_all,stim_dis] = kd_aligne_stim_to_neural(stim,neural,conf,S_ID,ID)
%% This function aligns the stimulus to the neural data.
% Either by resamplining ther time trace of the stimulus to to the
% sample rate of the neural stimulus or by replacing
% or  by generating a time trace based on 'events'(eg. word onset) of the
% % In both cases, the alignment is either based on the first trigger or
% a liniear regression with all trigger time
%--------------------------------------------------------------------------
% inputs
% ***stim***
% is a 1xn struct of all the different stimuli  that will be aligned
% to the neural data  for a description of the description of the fields
% of the stims can be found in:
%    ~\Nerualentrainment\Data\auditory_phonetic_linguistic_feauturs\read_me
% ***neural***
% The pre porcced neueral data see
% ~\Nerualentrainment\Analysis\EEG_pre\segmanting
% ***conf***
% conf.aligne_type = chooses the alighmnet type
%--------------------------------------------------------------------------
% Outputs
% ***stim_data_all***
% is a mxN array with m beeing the total number of stimulus channels and N
% the number of time point in the nuerla data
% ***stim_dis***
% arry dicribing which channel contaiin wht type of stimulus information
% --------------------------------------------------------------------------
%***warning*** If a time trace is provided, this function assumes that it 
% was low-pass filtered during preprocessing to avoid aliasing. Therefore, 
% the function does not check for aliasing here.


if conf.merge_stories
    index_S_names_temp=[];
    for i=conf.index_S_names
        index_S_names_temp=...
            unique([index_S_names_temp,...
                    conf.merge_stories_def.(['SM' num2str(i)])]);
    end
else
    index_S_names_temp=conf.index_S_names;
end

%--------------------------------------------------------------------------
%% set defaults used for lamda simulation
%--------------------------------------------------------------------------
%***Warning*** This function is also called during the simulation of the 
% lambda parameter, during which no neural data is available. Therefore, 
% the first section creates dummy variables for the neural data to ensure 
% format compatibility between the two situations.


if size(neural,1)==0
   % no neural mean the analysis is hanadling a simulation 
    neural.stories=1:100;
    neural.fs=conf.fs;
    for ii_story= intersect(index_S_names_temp,neural.stories   )

        if strcmp(stim{1}.type,'time_trace');
            tmax=size(stim{1}.(['S' num2str(ii_story)]),1);
        else
            tmax=max([stim{1}.(['S' num2str(ii_story)]).latency]);
        end
        neural.data{ii_story}=zeros(floor(tmax*...
            neural.fs/stim{1}.fs),1);
        % assumes to clock drift is present beween the stimlus and redoder
        % data 
        neural.Trigger_times.(['S' num2str(ii_story)])=...
            conf.Trigger_times_sim  ;
        neural.audiotime_offset.(['S' num2str(ii_story)])= ...
        conf.audiotime_offset_sim;
    end

end

%--------------------------------------------------------------------------
%% main function 
%--------------------------------------------------------------------------

for ii_story= intersect(index_S_names_temp,neural.stories   )
    %% configureing the output struct
    stim_data_all.(['S' num2str(ii_story)])=[];
    stim_dis.(['S' num2str(ii_story)])={};
    %% This fits a linear model to account for potential clock drifts. It 
    %  is only applied when align_type is set to 'interpolate.'
   
    T_i=neural.Trigger_times.(['S' num2str(ii_story)]);       
                        % expect trigger times 
    T_0=T_i+neural.audiotime_offset.(['S' num2str(ii_story)]);
                        % observed trigger times 
    m=fitlm(T_0,T_i);   % olibear model  


    for i=1: size(stim,2)
        %Loops through all stimulus representations defined in the files 
        % stimpath, stimtype, and stimtype_label, and creates an array 
        % matching the size of the EEG recording, with the stimulus aligned
        % to the EEG data.
        % It can courrently aligne two types of inpuit the first being a 
        % time trace, and the other is a list of evenets 
        
        time_neural= 1/neural.fs*[0:size(neural.data{ii_story},1)-1];
        
        switch stim{i}.type
            case'time_trace'
                stim_data= stim{i}.(['S' num2str(ii_story)]);
          
                % Transposing if necessary to ensure consistent data shapes 
                if size(stim_data,1)>size(stim_data,2)
                    stim_data=stim_data.';
                end

                % Can be used to select a subsection of the stimulus channel, 
                % e.g., only the low frequencies of the spectrograms. 
                % Defaulst to all channel 
                if isfield(conf,'stimband')
                    stim_data=stim_data(:,conf.stimband{i});
                end
                % zero padding
                % this asumeing thas ther was no stimlus in the second
                % befr an aftler the stimulus
                stim_data=  cat(2,zeros(size(stim_data,1),stim{i}.fs),...
                    stim_data,...
                    zeros(size(stim_data,1),stim{i}.fs));
                % chechs for anti aliasing
                if(stim{i}.f_low*2>neural.fs)
                    disp('stim file as not be propperly lowpassfilter to prevent antialiacing')
                    return
                end

                % alignment based on the first trigger
                stim_data_fist=stim_data(:,round((time_neural+1)*stim{i}.fs));


                try
                    % Identify the sample points that fit best within
                    % the dataset.
                    temp=round((m.feval(time_neural)+1)*stim{i}.fs);
                    stim_data_inter=stim_data(:,temp);
                catch
                    disp(ID)
                    disp('aligmenet has fails')
                   
                end
            
            case 'event'
                cn=size(stim{i}.(['S' num2str(ii_story)])(1).vector,2);
                stim_data_fist=zeros(cn, size(neural.data{ii_story},1)+15);
                stim_data_inter=zeros(cn, size(neural.data{ii_story},1)+15);
                temp=stim{i}.(['S' num2str(ii_story)]);

              
                % Compute the optimal time points for the event at the 
                % MTRF model sampling rate  
                tf=round(([temp.latency]/stim{i}.fs)*neural.fs)+11;
                ti=round(m.feval([temp.latency]/stim{i}.fs)*neural.fs)+11;
                x=reshape([temp(:).vector],cn,size(temp,2));
                
                % Can be used to select a subsection of the stimulus channel, 
                % e.g., only the low frequencies of the spectrograms. 
                % Defaults to all channel 
                if isfield(conf,'stimband')
                    x=x(conf.stimband{i},:);
                end

                stim_data_fist(:,tf)=x;
                stim_data_inter(:,ti)=x;
                stim_data_fist= stim_data_fist(1:cn, 11:(10+size(neural.data{ii_story},1)));
                stim_data_inter= stim_data_inter(1:cn, 11:(10+size(neural.data{ii_story},1)));
                
                if isfield(conf,"eventmap")
                    if ~strcmp(conf.eventmap(i),'nan')
                        load(conf.eventmap{i})
                        

                        tmin=map.tmin/1000;
                        tmax=map.tmax/1000;
                        fs=map.fs;
                        
                        index_tmin=floor(tmin*fs);
                        index_tmax=ceil(tmax*fs);


                        xlag=lagGen( stim_data_fist.',[index_tmin:index_tmax],1,1);
                        stim_data_fist=(xlag*map.(['S' num2str(ii_story)])).';

                        xlag=lagGen( stim_data_inter.',[index_tmin:index_tmax],1,1);
                        stim_data_inter=(xlag*map.(['S' num2str(ii_story)])).';

                    


                    end
                end
             
            
        end

        %% chosing  which alignee menet typoe shoudl be 
        switch conf.aligne_type
            case 'first'
                stim_data=stim_data_fist;
            case 'interpolate'
                stim_data=stim_data_inter;
        end

        %Detrending the data.
        if size(conf.detrend_type_stim,1) ==1 && iscell(conf.detrend_type_stim )
            conf.detrend_type_stim=conf.detrend_type_stim{1}
        end

        if ~iscell(conf.detrend_type_stim )
            switch conf.detrend_type_stim
                case 'movmean'
                    stim_data =stim_data- movmean(stim_data.',conf.detrend_window_size).';

            end
        else
           switch conf.detrend_type_stim{i}
                case 'movmean'
                    stim_data =stim_data- movmean(stim_data.',conf.detrend_window_size).';
                case 'mean'
                    stim_data =stim_data- mean(stim_data,2);
           end
        end


        % Standardize neural data while preserving the ratio between 
        % channels of the same representation.
            stim_data_all.(['S' num2str(ii_story)])=...
            cat(1,stim_data_all.(['S' num2str(ii_story)]),...
            stim_data/mean(std(stim_data.')));


        % attaching the correct abount of lable to the out put
        for j=1:size(stim_data,1)
            stim_dis.(['S' num2str(ii_story)])=...
                cat(1,stim_dis.(['S' num2str(ii_story)]),stim{i}.lable);
        end
        corr_L=[];
        for j=1: size(stim_data,1)
            corr_L(j)=corr(stim_data_fist(j,:).',stim_data_inter(j,:).');
        end
        stim_data_all.(['S' num2str(ii_story) '_mean_corr'])=...
            mean(corr_L);

    end
end
    clear temp
    for jj=1:size(conf.index_S_names,2)
        temp(jj)=stim_data_all.(['S' num2str(conf.index_S_names(jj)) '_mean_corr']);
    end
    stim_data_all.([S_ID '_mean_corr'])= mean(temp);
    if conf.merge_stories
        for i=conf.merge_stories_list
            stim_data_all.(['SM' num2str(i)])=[];
            for ii =conf.merge_stories_def.(['SM' num2str(i)])
                stim_data_all.(['SM' num2str(i)])=cat(2,...
                    stim_data_all.(['SM' num2str(i)]),...
                    stim_data_all.(['S' num2str(ii)]));
            end

        end
    end
 





