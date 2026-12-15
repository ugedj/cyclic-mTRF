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

    %% Defines the convolution kernel used to compute the signal component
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
            switch conf_model.perm_type
                case 'cycel_val_indep'

                    switch conf_model.corr_correction_mtrf_replace
                        case {'remove','remove_nr'}
                            nvar = (sum(~conf_model.independent_channel)+sum(conf_model.independent_channel))*nlags;
                        case {'replace-indep','replace-indep_nr'}
                            nvar = 2*sum(~conf_model.independent_channel)*nlags;
                        case 'replace-dep'
                            nvar = (sum(~conf_model.independent_channel)+sum(conf_model.independent_channel))*nlags;
                        case {'append', 'append_nr'}
                            nvar = (2*sum(~conf_model.independent_channel)+sum(conf_model.independent_channel))*nlags;
                        case {'pred','replace-dep-val'}
                            nvar = sum(~conf_model.independent_channel)*nlags;
                         case {'replace-dep-val-multi'}
                            nvar = size( conf_model.w_red_L,2)*sum(~conf_model.independent_channel)*nlags;

                    end
                    w=randn(nvar,number_channel);
                otherwise
                    w=randn(size(stim_data,1)*nlags,number_channel);
            end
    end

    wt=w;
    %% Computing the 'sobs' matrix, which is used during the permutation of
    % the stimuli using the same functions that are also used during the
    % main experimenet
    sindex=[];
    r_index=[];
    xv=[];
    lags=[];
    index_indep=[];
    x=[];
    xi=[];
    switch conf_model.perm_type
        case'cycel'
            stim_data=cat(2,stim_data(:,end-index_tmax:end),...
                stim_data,...
                stim_data(:,1:-index_tmin-1));
            X_spect=lagGen( stim_data.',[index_tmin:index_tmax],0,1);

            X_spect= cat(1,X_spect,X_spect);
            kd_get_sobs_permt=@kd_get_sobs_perm_cycel;
            sobs=cat(2,sobs,zeros(size(sobs)));

            %xv=zeros(conf.N,1);
            sindex =zeros(conf.N+1,1);
        case {'cycel_val','cycel_val_indep'}

            lags=[index_tmin:index_tmax];

         

            x=stim_data.';
   
            % xp1=x(end-index_tmax:end,:);
            % xp2=x(1:-index_tmin,:);

            xp1=x(end-size(lags,2)+1:end,:);
            xp2=x(1:size(lags,2),:);

            x=[0*xp2;xp1;x;xp2;0*xp1];

            fixed=conf_model.perm_fixed_channel;



            val_idex=sum(abs(x(:,~fixed)),2)~=0;
            if sum(val_idex)/size(x,1)>0.5
                error( "Warning:An unusually high number of events detected, which will result in slow value permutation performance ")
            end
            xv=x(val_idex,~fixed);

            %xv=repmat(xv,1,nlags);


            X_spect= lagGen(x,lags,1,1);

            xi=val_idex*~fixed;
            r_index=logical(lagGen(xi,lags,1,1));

            r_index(:,1)=false;




            sobs= cat(2,zeros(1,2*size(lags,2)),sobs,zeros(1,2*size(lags,2)));
            sindex = round((0 : conf.N)/(conf.N+1)* size(xv,1))+1;

            sobs_permt=sobs;

            kd_get_sobs_permt=@kd_get_sobs_no_perm;

            switch conf_model.perm_type
                case'cycel_val_indep'
                    switch conf_model.corr_correction_mtrf_replace
                        case {'replace-dep-val','replace-dep-val-multi'}
                        index_indep=logical([1,repmat(conf_model.perm_shuffel_channel,...
                                1,size(lags,2))] );
                            
                        otherwise
                            index_indep=logical([1,repmat(conf_model.independent_channel,...
                                1,size(lags,2))] );
                            
                           
                    end 
            end

        case 'local_shuffel'
            X_spect=lagGen( stim_data.',[index_tmin:index_tmax],1,1);
            kd_get_sobs_permt=@kd_get_sobs_perm;
        case 'nan'
            X_spect=lagGen( stim_data.',[index_tmin:index_tmax],1,1);
            kd_get_sobs_permt=@kd_get_sobs_no_perm;
            sobs_perm=zeros(conf.N+1,1);

    end
    %%

    switch conf_model.perm_type
        case'cycel_val_indep'



            M = regmat( nvar +1,'ridge')*conf_model.fs;

        otherwise
            M = regmat(size(X_spect,2),'ridge')*conf_model.fs;
    end

    n_lamda= size(conf_model.lambdas,2);
    result=zeros(n_lamda,conf.N);

    index_folds=unique(sobs);
    index_folds=index_folds(index_folds~=0);

    scale=size(sobs,2)/size(sobs_perm,2);
    clear fixed w X_test nt

    % evaluation of the permuatrions

    % parfor iperm= 1:conf.N
   parfor iperm= 1:conf.N
        %disp(iperm)


        switch conf.w_type
            case 'rand'
                w=randn(size(wt));
        end

        w_m=cat(1,zeros(1,number_channel),w);


        switch conf_model.perm_type

            case {'cycel_val' 'cycel_val_indep'}





                X_spectt=X_spect;
                X_spectt(r_index)=repmat(cat(1,xv(sindex(iperm+1):end,:),...
                    xv(1:sindex(iperm+1)-1,:)),...
                    1,size(lags,2));

                sobs_permt=sobs;

                switch conf_model.perm_type
                    case'cycel_val_indep'

                        if strcmp(conf_model.corr_correction_mtrf_replace,'replace-dep-val-multi')
                            pred=[];
                            for i_sub=1:size(conf_model.w_red_L,2)
                                pred=cat(2, pred,X_spectt(:,index_indep)*conf_model.w_red_L(i_sub).(S_ID_l{1})); 
                            end
                        else
                                pred=X_spectt(:,index_indep)*conf_model.w_red.(S_ID_l{1});
                     
                        end
                          


                        %X_spectt=lagGen(cat(2,x(:,~conf_model.independent_channel)-pred,pred),lags,1,1);
                        xperm= x ;
                        xperm(logical(xi))=cat(1,xv(sindex(iperm):end,:),...
                            xv(1:sindex(iperm)-1,:));

                        switch conf_model.corr_correction_mtrf_replace

                            case 'remove'
                                xstim= xperm;



                            case 'replace-indep'
                                xstim=cat(2,xperm(:,~conf_model.independent_channel),pred);

                            case 'replace-dep'
                                xstim=cat(2,xperm(:,conf_model.independent_channel),pred);


                            case 'append'
                                xstim= xperm;
                                xstim(:,conf_model.mtrf_append_channel)=pred;
                            case {'pred','replace-dep-val','replace-dep-val-multi'}
                                xstim=pred;
                        

                            otherwise
                                disp("invalid corr_correction_mtrf_replace")
                                xerror=1/0
                                xerror(xerror)

                        end
                        X_spectt=lagGen(xstim,lags,1,1);
                end
                fixed=logical(ones(1,size(X_spectt,2)));

                %% caluclate the response
                Xt=zeros(sum(sobs==-1),size(X_spectt,2));
                Y= zeros(sum(sobs~=0),number_channel);
                for ind=index_folds

                    %%shuffel channel
                    Xt(:,:)=X_spectt(sobs==ind,:);
                    Y(sobs==ind,:)= Xt*w_m;
                    if ind==-1
                        X_test=Xt;
                    end
                end


            otherwise
                [sobs_permt,fixed]=  kd_get_sobs_permt(sobs_perm(iperm+1,:),...
                    scale,...
                    sobs,...
                    conf_model.perm_fixed_channel,...
                    nlags,...
                    1);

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
        Y(sobs~=0,:)= Y(sobs~=0,:)+ mean(rms(Y(sobs~=0,:)))*conf.Noise_level*nt(sobs~=0,:);


        switch conf_model.perm_type
            % tbd
            case {'cycel_val' 'cycel_val_indep' }
                [Cxxi,Cxyi]=olscovmat_V3(X_spectt,Y,sobs,sobs_permt,fixed);
            otherwise
                [Cxxi,Cxyi]=olscovmat_V3(X_spect,Y,sobs,sobs_permt,fixed);
        end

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
                %x=1
            end

        end

        result(:,iperm)=resultt;
    end
    lamda_model.(S_ID)=result;
end



end























