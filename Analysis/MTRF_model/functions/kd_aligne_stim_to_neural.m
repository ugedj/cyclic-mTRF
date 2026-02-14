function [stim_data_all,stim_dis] = kd_aligne_stim_to_neural(stim,neural,conf,S_ID)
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
%***warning*** in the case of a time trace being given this function
% assumes that the time trace was lowpass filter
% 14.07.2025 KD 
% stiluis are fix  of stim_timetraces are alwasy asumend to have
% less channels Ttahn sampel points
% 31.07.2025 KD 
% corrleation betwen diffent stimuls types
% 12.11.2025 KD (improved coments) 
%--------------------------------------------------------------------------
%% set defaults used for lamda simulation
%--------------------------------------------------------------------------
if size(neural,1)==0
   % no neural mean the analysis is hanadling a simulation 
    neural.stories=1:6;
    neural.fs=conf.fs;
    for ii_story= intersect(conf.index_S_names,neural.stories   )

        if strcmp(stim{1}.type,'time_trace');
            tmax=size(stim{1}.(['S' num2str(ii_story)]),1);
        else
            tmax=max([stim{1}.(['S' num2str(ii_story)]).latency]);
        end
        neural.data{ii_story}=zeros(floor(tmax*...
            neural.fs/stim{1}.fs),1);
        neural.Trigger_times.(['S' num2str(ii_story)])=[1,2,3,4,5,6];
        neural.audiotime_offset.(['S' num2str(ii_story)])=[0,0,0,0,0,0];
    end

end

%--------------------------------------------------------------------------
%% main function 
%--------------------------------------------------------------------------

for ii_story= intersect(conf.index_S_names,neural.stories   )
    % configureing the outpu struct
    stim_data_all.(['S' num2str(ii_story)])=[];
    stim_dis.(['S' num2str(ii_story)])={};
    % This fits a linear model to account for any potential
    % clock drifts.
    T_i=neural.Trigger_times.(['S' num2str(ii_story)]);
    T_0=T_i+neural.audiotime_offset.(['S' num2str(ii_story)]);
    m=fitlm(T_0,T_i);
    for i=1: size(stim,2)
        time_neural= 1/neural.fs*[0:size(neural.data{ii_story},1)-1];
        switch stim{i}.type
            case'time_trace'
                stim_data= stim{i}.(['S' num2str(ii_story)]);
                if isfield(conf,'stimband')
                    stim_data=stim_data(:,conf.stimband{i});
                end
                % TRansposing if nessary
                if size(stim_data,1)>size(stim_data,2)
                    stim_data=stim_data.';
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
                    disp('aligmenet has fails')
                end
            case 'event'

                cn=size(stim{i}.(['S' num2str(ii_story)])(1).vector,2);
                stim_data_fist=zeros(cn, size(neural.data{ii_story},1)+15);
                stim_data_inter=zeros(cn, size(neural.data{ii_story},1)+15);
                temp=stim{i}.(['S' num2str(ii_story)]);


                tf=round(([temp.latency]/stim{i}.fs)*neural.fs)+11;
                ti=round(m.feval([temp.latency]/stim{i}.fs)*neural.fs)+11;
                x=reshape([temp(:).vector],cn,size(temp,2));
                if isfield(conf,'stimband')
                    x=x(conf.stimband{i},:);
                end

                stim_data_fist(:,tf)=x;
                stim_data_inter(:,ti)=x;
                stim_data_fist= stim_data_fist(1:cn, 11:(10+size(neural.data{ii_story},1)));
                stim_data_inter= stim_data_inter(1:cn, 11:(10+size(neural.data{ii_story},1)));
             
            
        end

        switch conf.aligne_type
            case 'first'
                stim_data=stim_data_fist;
            case 'interpolate'
                stim_data=stim_data_inter;
        end

        %Detrending the data.
        switch conf.detrend_type_stim
            case 'movmean'
                stim_data =stim_data- movmean(stim_data.',conf.detrend_window_size).';

        end


        %  Standardise neural data (preserving the ratio between channels of)
  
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
    %stim_data_all.(S_ID )= mean(temp);





