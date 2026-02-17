function lamda_model= kdsimulate_lambda(stim,conf_model)
% This function numerically simulates the ridge  parameter. First, it loads
% and partitions the stimulus, next it generates surrogate data before 
% using the surrogate data to compute the optimal lambda value.
% The configurations of the simulation are determined by the settings file. 
% See the example for details.   


% aligning the stimuli to the sampling rate of the model 
stim_datai=kd_aligne_stim_to_neural(stim,[],conf_model,'All');
conf=conf_model.lambda_settings;



for jj= conf_model.index_S_names
    [index,index_pi,S_ID,S_ID_l]= get_label(stim_datai,conf_model,jj);
    disp(['Starting simulation for the regularization parameter used ' ...
        'during mTRF modeling of story ' S_ID '.'] )
    

    %% The setup model:
    %  automatically uses the same mTRF settings as the main experiment.
    tmin=conf_model.tmin/1000;
    tmax=conf_model.tmax/1000;
    fs=conf_model.fs;
    number_channel=size(conf_model.chansToRun,2);
    index_tmin=floor(tmin*fs);
    index_tmax=ceil(tmax*fs);
    nlags=index_tmax-index_tmin +1;
    
    %% Partitioning the stimulus for the numerical simulation of the  rider
    % regression parameter
    conf_modelt=conf_model;
    conf_modelt.perm_N=conf.N+1;
    [stim_data,sobs,~,~,sobs_perm]= kdpartition2(stim_datai,...
                                                [],...
                                                index,...
                                                index_pi,...
                                                S_ID_l,...
                                                conf_modelt);


    n_x=size(stim_data,1);             % size of the stimulus input

    % Defines the convolution kernel used to compute the signal component 
    % of the surrogate data. The toolbox currently supports two types: 
    % a fully random version ("rand"), and a version with a forced distinct
    %  generator ("experimental").

 
    switch conf.w_type
        case "experimantal"
            w1=  exp(-((index_tmin:index_tmax) -15).^2/50);
            w2= 0.5*((index_tmin:index_tmax)-15).*exp(-((index_tmin:index_tmax) -15).^2/50);
            w3= exp(-((index_tmin:index_tmax) -25).^2/20);
            w4= ((index_tmin:index_tmax)-25).*exp(-((index_tmin:index_tmax) -25).^2/20)...
                -0.2*((index_tmin:index_tmax)-5).*exp(-((index_tmin:index_tmax) -5).^2/20);

            w=zeros(n_x*((index_tmax-index_tmin) +1),number_channel);
            Mw=(rand(n_x,number_channel,4)-0.5);
            for i=(index_tmin:index_tmax)+13 +1
                ii=n_x*(i-1)+(1:n_x);
                for j= 1:number_channel
                    w(ii,j)= squeeze(Mw(:,j,:))*[w1(i);w2(i);w3(i);w4(i)];
                end
                %
                % [w1(i),w2(i);w3(i),w4(i)];
            end
        case "rand"
            w=randn(size(stim_data,1)*nlags,number_channel);
    end

    wt=w;
    %% compleeten the cycel
    switch conf_model.perm_type
        case'cycel'
            stim_data=cat(2,stim_data(:,end-index_tmax:end),...
                            stim_data,...
                            stim_data(:,1:-index_tmin-1));
            X_spect=lagGen( stim_data.',[index_tmin:index_tmax],0,1);

            X_spect= cat(1,X_spect,X_spect);
            kd_get_sobs_permt=@kd_get_sobs_perm_cycel;
            sobs=cat(2,sobs,zeros(size(sobs)));
        case 'local_shuffel'

            X_spect=lagGen( stim_data.',[index_tmin:index_tmax],1,1);
            kd_get_sobs_permt=@kd_get_sobs_perm;
        case 'nan'
            X_spect=lagGen( stim_data.',[index_tmin:index_tmax],1,1);
            kd_get_sobs_permt=@kd_get_sobs_no_perm;
            sobs_perm=zeros(conf.N+1,1);

    end


    M = regmat(size(X_spect,2),'ridge')*conf_model.fs;
    n_lamda= size(conf_model.lambdas,2);
    result=zeros(n_lamda,conf.N);

    index_folds=unique(sobs);
    index_folds=index_folds(index_folds~=0);

    scale=size(sobs,2)/size(sobs_perm,2);
    clear fixed w Y X_test nt
  
    % evaluation of teh permuatrions
    parfor iperm= 1:conf.N
        %disp(iperm)
        [sobs_permt,fixed]=  kd_get_sobs_permt(sobs_perm(iperm+1,:),...
            scale,...
            sobs,...
            conf_model.perm_fixed_channel,...
            nlags,...
            1);
        %% caluclate the response
        switch conf.w_type
            case 'rand'
                w=randn(size(wt));
        end

        w_m=cat(1,zeros(1,number_channel),w);
        % switch conf_model.perm_type
        %     case 'local_shuffel'
        Xt=zeros(sum(sobs_permt==-1),size(X_spect,2));
        for ind=index_folds

            %%shuffel channel
            Xt(:,~fixed)=X_spect(sobs_permt==ind,~fixed);
            % fixed channel
            Xt(:,fixed)=X_spect(sobs==ind,fixed);
            Y(sobs==ind,:)= Xt*w_m;

            if ind==-1
                X_test=Xt;
            end
        end


        switch conf.noisetype
            case 'normal'
                % normal noise
                nt=randn(size(Y));
            case 'unifom'
                % unifom noise
                nt= (rand(size(Y))-0.5)/(2*sqrt(3));
            case 'crosscorrelated'
                % crosscorrelated noise
                nt=randn(size(Y,1),3);
                R=randn(3,size(Y,2));
                nt=nt*R + 0.01*randn(size(Y));
                nt=nt-mean(nt);
                nt=nt/mean(rms(nt));
        end

        Y_test=Y(sobs==-1,:);
        Y= Y+ mean(rms(Y))*conf.Noise_level*nt;

        % switch conf_model.perm_type
        %     case 'local_shuffel'
        [Cxxi,Cxyi]=olscovmat_V3(X_spect,Y,sobs,sobs_permt,fixed);
        %     case 'cycel'
        %         [Cxxi,Cxyi]=olscovmat_V3(Xt,Y,sobs,sobs_permt,fixed);
        %
        % end
        index=unique(sobs);
        index=sort(index(index~=0));

        Cxx=squeeze(sum(Cxxi(index>0,:,:),1));
        Cxy=squeeze(sum(Cxyi(index>0,:,:),1));

        resultt=zeros(1,n_lamda);
        for j = 1:n_lamda

            %fitmodel
            w_est=(Cxx+conf_model.lambdas(j)*M)\Cxy;

            y_est=X_test*w_est;

            temp=zeros(1,number_channel);
            for i_x=1:number_channel
                temp(i_x)=corr(y_est(:,i_x),Y_test(:,i_x));
            end
            resultt(j)= mean(temp);
            if resultt(j)<0
                x=1
            end

        end

        result(:,iperm)=resultt;
    end
    lamda_model.(S_ID)=result;
end



end























