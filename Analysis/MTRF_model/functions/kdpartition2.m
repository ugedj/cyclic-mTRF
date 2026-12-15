function [stim_data,sobs,neural,accepted,sobs_perm,inv_gram_matrix]= kdpartition2(stim_data,neural,index,index_pi,S_ID_l,conf_model)
%Implements the experimental decomposition of the input spaces and is a
% wrapper for the partition function


% ***Output
% -stim_data:  matrix containing the stimulus in the same shape as the
%              neural data
% - sobs       array indicationg weather a given time point is in the
%              validation set (-1) in one of the training sets (1-k)
%              or was rejected as an artifact (0)
% - neural     array of the neural data
% - sobs_perm  Array containing the information on how to construct
%              permutations used during the statistical analysis.


%% Setting a default empty array so that partitioning can also be used
% during the simulation of the lambda parameters.
if size(neural,1)~=0
    neurali=neural.data(index_pi);
else
    for j=1: size(index_pi,2)
        neurali(j) ={zeros(size(stim_data.(S_ID_l{j}),2),2)};
    end

end

%% fixing data structure in the case of merged stories
if isnumeric(stim_data)

    for j=1: size(index_pi,2)
        stim_data.(S_ID_l{j})=zeros(size(neurali{1},1),2).';
    end

end

%% main function
[stim_data,sobs,neural,accepted,sobs_perm]=...
    kdpartition(stim_data, ...
    S_ID_l,...
    neurali,...
    conf_model.folds, ...           % number or folds (k+1)
    conf_model.validation_label,... % label of the of the validation partition
    'partitiontype',...
    conf_model.partitiontype,...
    'zeropadd_partitions',...
    conf_model.zeropadd_partitions,...
    'zeropadd_partitions_length',...
    conf_model.zeropadd_partitions_length,...
    'subsegment_size',...
    conf_model.subsegment_size, ...
    'z_lim',...
    conf_model.z_lim,...
    'autocorr_padding',...
    conf_model.autocorr_padding,...
    'perm_an',...
    conf_model.perm_an,...
    'perm_N',...
    conf_model.perm_N);


%% mtrfcorrection(experimental)
inv_gram_matrix=[];
if  conf_model.corr_correction_mtrf

    tmin=conf_model.tmin/1000;
    tmax=conf_model.tmax/1000;
    fs=conf_model.fs;

    index_tmin=floor(tmin*fs);
    index_tmax=ceil(tmax*fs);

    switch conf_model.modifier_type
        case "nan"
            stim_data=stim_data(~conf_model.modifier_channel,:);
            xlag= stim_data(conf_model.independent_channel,:);
            xlag=lagGen( xlag.',[index_tmin:index_tmax],1,1);
            pred=xlag*conf_model.w_red.(S_ID_l{1});
            if strcmp(conf_model.corr_correction_mtrf_replace,'replace-dep-val-multi')
                predl=[];
                for i_sub=1:size(conf_model.w_red_L,2)
                    predl=cat(2, predl,xlag*conf_model.w_red_L(i_sub).(S_ID_l{1}));
                end
            end

            switch conf_model.corr_correction_mtrf_replace
                case 'nan'
                    % falls throught
                otherwise
                    if ~isfield (conf_model,'corr_correction_mtrf_replace_remove_type')
                        conf_model.corr_correction_mtrf_replace_remove_type='nan';
                    end

                    switch conf_model.corr_correction_mtrf_replace_remove_type
                        %This section implements the reduction the dependent variables in the input space. There are three options:
                        % 1. An orthogonal reduction based on the correct time-aligned prediction.
                        % 2. An orthogonal reduction based on all permutations of the predictions.
                        % 3. A simple subtraction of the correct time-aligned prediction.
                        case 'orto'
                            % 1. An orthogonal reduction based on the correct time-aligned prediction.
                            % scaling pred
                            d=mean(mean( pred.* pred));
                            pred= pred/sqrt(d);
                            temp_res=stim_data(~conf_model.independent_channel,:);

                            e=mean(mean( temp_res.* temp_res));
                            c=mean(mean( pred.* temp_res.'));
                            temp_res=sqrt(d)/sqrt(e-c*c/d)* temp_res.'  -sqrt(d/(e-c*c/d))*c/d * pred;
                            stim_data(~conf_model.independent_channel,:)=temp_res.';
                        case 'orto_perm_cycel_val'

                            % 2. An orthogonal reduction based on all permutations of the predictions.


                            lags=[index_tmin:index_tmax];

                            x=stim_data.';
                            xp1=x(end-index_tmax:end,:);
                            xp2=x(1:-index_tmin,:);
                            x=[0*xp2;xp1;x;xp2;0*xp1];
                            stim_data=x.';
                            fixed=~conf_model.independent_channel;




                            val_idex=sum(abs(x(:,~fixed)),2)~=0;
                            xv=x(val_idex,~fixed);

                            %xv=repmat(xv,1,nlags);


                            X_spect= lagGen(x,lags,1,1);

                            xi=val_idex*~fixed;
                            r_index=logical(lagGen(xi,lags,1,1));

                            r_index(:,1)=false;



                            N=conf_model.perm_N;
                            sobst= cat(2,zeros(1,size(lags,2)),ones(size(sobs)),zeros(1,size(lags,2)));
                            sobs= cat(2,zeros(1,size(lags,2)),sobs,zeros(1,size(lags,2)));

                            sindex = round((0 : N)/N* size(xv,1))+1;

                            sobs_permt=sobs;

                            kd_get_sobs_permt=@kd_get_sobs_no_perm;

                            switch conf_model.perm_type
                                case'cycel_val_indep'
                                    index_indep=logical([1,repmat(conf_model.independent_channel,...
                                        1,size(lags,2))] );
                            end

                            clear predt




                            % Computing the Gram matrix
                            % figure
                            % hold on


                            temp_res=x(:,~conf_model.independent_channel);
                          

                            X_spectt=X_spect;
                            for im = 0:N
                                if im==0
                                    A=temp_res;
                                else

                                   % X_spectt=X_spect;
                                    X_spectt(r_index)=repmat(cat(1,xv(sindex(im):end,:),...
                                        xv(1:sindex(im)-1,:)),...
                                        1,size(lags,2));
                                    A=X_spectt(:,index_indep)*conf_model.w_red.(S_ID_l{1});
                                    A=X_spectt(:,index_indep)*conf_model.w_red.(S_ID_l{1});

                                end
                                %A=A(sobs~=0,:);
                                %     d=mean(mean( A.* A));
                                %     A= A/sqrt(d);
                                for jm= im:N
                                    if jm==0
                                        B=temp_res;
                                    else

                                         % X_spectt=X_spect;
                                        X_spectt(r_index)=repmat(cat(1,xv(sindex(jm):end,:),...
                                            xv(1:sindex(jm)-1,:)),...
                                            1,size(lags,2));
                                        B=X_spectt(:,index_indep)*conf_model.w_red.(S_ID_l{1});

                                    end

                                    %B=B(sobs~=0,:);

                                    %=         e=mean(mean( B.* B));
                                    %         B= B/sqrt(e);
                                    D(im+1,jm+1)=mean(mean( A(sobs~=0,:).* B(sobs~=0,:)));
                                    D(jm+1,im+1)= D(im+1,jm+1);
                                end

                            end
                           
                            D=inv(D);
                            inv_gram_matrix=D;
                            % Extracting the reduced spectrogram.
                            temp_res=zeros(sum(sobst),size(A,2));
                            X_spectt=X_spect;
                            for im = 0:N
                                if im==0
                                    A=x(:,~conf_model.independent_channel);
                                else

                                    
                                    X_spectt(r_index)=repmat(cat(1,xv(sindex(im+1):end,:),...
                                        xv(1:sindex(im+1)-1,:)),...
                                        1,size(lags,2));
                                    A=X_spectt(:,index_indep)*conf_model.w_red.(S_ID_l{1});
                                    sobs_permt=sobs;

                                end
                                A=A(sobst==1,:);
                                % d=mean(mean( A.* A));
                                % A= A/sqrt(d);
                                if im==0
                                    pred=A;
                                end

                                temp_res= temp_res+ D(1,im+1)*A;
                            end
                            % nomalisation the reduced spectrogram.
                            d=mean(mean( temp_res.* temp_res));
                            temp_res= temp_res/sqrt(d);

                            % Saving the result.
                            stim_data=stim_data(:,sobst==1);
                            stim_data(~conf_model.independent_channel,:)=temp_res.';

                            sobs=sobs(sobst==1);

                        case 'orto_perm_cycel'


                            % 2. An orthogonal reduction based on all permutations of the predictions.

                            % loading the dependent variables
                            temp_res=stim_data(~conf_model.independent_channel,:);

                            % scaling the prediction
                            d=mean(mean( pred.* pred));
                            pred= pred/sqrt(d);
                            % prepating the permuation of the
                            N=conf_model.perm_N;
                            N_perm=size(pred,1);
                            sobs_perm= ceil(N_perm/N*(0:N-1)).';

                            clear predt

                            % Computing the Gram matrix
                            % figure
                            % hold on
                            for im = 0:N
                                if im==0
                                    A=temp_res.';
                                else
                                    A=pred(circshift(1:N_perm,sobs_perm(im)),:);
                                end
                                for jm= im:N
                                    if jm==0
                                        B=temp_res.';
                                    else
                                        B=pred(circshift(1:N_perm,sobs_perm(jm)),:);
                                    end
                                    D(im+1,jm+1)=mean(mean( A.* B));
                                    D(jm+1,im+1)= D(im+1,jm+1);
                                end
                            end

                            D=inv(D);
                            inv_gram_matrix=D;
                            % Extracting the reduced spectrogram.
                            temp_res=D(1,1)*temp_res.';
                            for im = 1:N
                                temp_res= temp_res+ D(1,im+1)*pred(circshift(1:N_perm,sobs_perm(im)),:);
                            end
                            % nomalisation the reduced spectrogram.
                            d=mean(mean( temp_res.* temp_res));
                            temp_res= temp_res.'/sqrt(d);

                            % Saving the result.
                            stim_data(~conf_model.independent_channel,:)=temp_res;
                        otherwise
                            % 3. A simple subtraction of the correct time-aligned prediction.
                            stim_data(~conf_model.independent_channel,:)=...
                                stim_data(~conf_model.independent_channel,:)-pred.';

                    end

            end
            switch conf_model.corr_correction_mtrf_replace
                case {'remove','nan'}
                    % falls throught
                case 'replace-indep'
                    stim_data=cat(1,stim_data(~conf_model.independent_channel,:),pred.');
                case {'replace-dep','replace-dep-val'}
                    stim_data=cat(1,stim_data(conf_model.independent_channel,:),pred.');

                case { 'replace-dep-val-multi'}
                   stim_data=cat(1,stim_data(conf_model.independent_channel,:),predl.');   
                case 'append'
                    stim_data=cat(1,stim_data,pred.');
            end
        otherwise
            switch conf_model.modifier_type

                case {"inaudible_mod_scalar" "inaudible_mod_scalar_ortho" "inaudible_mod_scalar_diff"}
                    mod=stim_data(conf_model.modifier_channel,:);
                    mod=mod/max(mod);

                    stim_data=stim_data(~conf_model.modifier_channel,:);

                    input1= stim_data(conf_model.independent_channel,:);
                    xlag=lagGen( input1.',[index_tmin:index_tmax],1,1);
                    pred1=xlag*conf_model.w_red.(S_ID_l{1});

                    input2= mod.*input1;
                    xlag=lagGen( input2.',[index_tmin:index_tmax],1,1);
                    pred2=xlag*conf_model.w_red.(S_ID_l{1});

                    predred=pred1;

                case {"audible_mod_scalar" "audible_mod_scalar_ortho" "audible_mod_scalar_diff"
                        "audible_V2_mod_scalar" "audible_V2_mod_scalar_ortho" "audible_V2_mod_scalar_diff"}

                    mod=stim_data(conf_model.modifier_channel,:);
                    mod=mod/max(mod);
                    stim_data=stim_data(~conf_model.modifier_channel,:);

                    input1= stim_data(conf_model.independent_channel,:);
                    input2=mod.*stim_data(conf_model.independent_channel,:);
                    input= cat(1,input1,input2);
                    xlag=lagGen( input.',[index_tmin:index_tmax],1,1);

                    pred1=xlag*conf_model.w_red.(S_ID_l{1});
                    input= cat(1,0*input1,input2);
                    xlag=lagGen( input.',[index_tmin:index_tmax],1,1);
                    pred2=xlag*conf_model.w_red.(S_ID_l{1});

                    predred=pred1;
                    if contains(conf_model.modifier_type,"_V2_")
                        pred1=pred1-pred2;
                    end
                case { "audible_add_merg_V1"}
                    mod=stim_data(conf_model.modifier_channel,:);

                    stim_data=stim_data(~conf_model.modifier_channel,:);

                    input1= stim_data(conf_model.independent_channel,:);
                    input2=mod
                    input= cat(1,input1,input2);
                    xlag=lagGen( input.',[index_tmin:index_tmax],1,1);

                    pred1=xlag*conf_model.w_red.(S_ID_l{1});
                    input= cat(1,0*input1,input2);
                    xlag=lagGen( input.',[index_tmin:index_tmax],1,1);
                    pred2=xlag*conf_model.w_red.(S_ID_l{1});

                    predred=pred1;


            end

            switch conf_model.modifier_type
                case {"inaudible_mod_scalar", "audible_mod_scalar", "audible_V2_mod_scalar"}
                    inputconst=input1;
                    inputmod=input2;
                    predmod=pred2;
                    preddep=predred-predmod;
                case {  "audible_add_merg_V1"}
                    inputconst=input1;
                    inputmod=input2;
                    predmod=pred2;
                    preddep=predred

                case{ "inaudible_mod_scalar_diff","audible_mod_scalar_diff","audible_V2_mod_scalar_diff"}
                    inputconst=input1;
                    inputmod=2*input2-input1;
                    predmod=2*pred2-pred1;
                    preddep=predred-predmod;

                case {"inaudible_mod_scalar_ortho","audible_mod_scalar_ortho","audible_V2_mod_scalar_ortho"}
                    % ortahonalis thh predictions
                    inputconst=input1;
                    d=mean(mean( input1.* input1));
                    e=mean(mean( input2.* input2));
                    c=mean(mean( input1.* input2));
                    inputmod=sqrt(d)/sqrt(e-c*c/d)* input2  -sqrt(d/(e-c*c/d))*c/d * input1;

                    d=mean(mean(pred1.*pred1));
                    e=mean(mean(pred2.*pred2));
                    c=mean(mean(pred1.*pred2));
                    predmod=sqrt(d)/sqrt(e-c*c/d)*pred2  -sqrt(d/(e-c*c/d))*c/d *pred1;
                    % fixed 4 13 2026 old   %preddep=predred-predmod;
                    preddep=pred1;





            end
            switch conf_model.corr_correction_mtrf_replace
                case 'reduce_dep-replace_indep-append'
                    stim_data=cat(1 ...
                        ,stim_data(~conf_model.independent_channel,:)-predred.'...
                        ,preddep.'...
                        ,predmod.');
                case 'reduce_dep-replace_indep_merged'
                    stim_data=cat(1 ...
                        ,stim_data(~conf_model.independent_channel,:)-predred.'...
                        ,predred.');
                case 'reduce_dep-append-input'
                    stim_data(~conf_model.independent_channel,:)=....
                        stim_data(~conf_model.independent_channel,:)-predred.';
                    stim_data=cat(1, ...
                        stim_data(~conf_model.independent_channel,:),...
                        inputconst, ...
                        inputmod);
                case 'reduce_dep-append-pred-mod'
                    stim_data(~conf_model.independent_channel,:)=....
                        stim_data(~conf_model.independent_channel,:)-predred.';
                    stim_data=cat(1, ...
                        stim_data(~conf_model.independent_channel,:),...
                        preddep.', ...
                        inputmod);
                case 'replace_indep-append'
                    stim_data=cat(1,...
                        stim_data(~conf_model.independent_channel,:)...
                        ,preddep.'...
                        ,predmod.');
                case 'replace_dep-append'
                    stim_data(~conf_model.independent_channel,:)=...
                        predred.';
                    stim_data=cat(1,...
                        stim_data,....
                        predmod.');
                case 'remove-append-input'
                    stim_data(~conf_model.independent_channel,:)=...
                        stim_data(~conf_model.independent_channel,:)-predred.';
                    stim_data=cat(1,stim_data,...
                        inputmod);
            end
    end




end

if strcmp(conf_model.perm_type,'cycel')
    N=conf_model.perm_N;
    N_perm=size(sobs,2);
    sobs_perm= ceil(N_perm/N*(0:N-1)).';
    sobs=cat(2,sobs,zeros(size(sobs)));

end

end