function [stim_data,sobs,neural,accepted,sobs_perm]= kdpartition2(stim_data,neural,index,index_pi,S_ID_l,conf_model)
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

            
            stim_data(~conf_model.independent_channel,:)=...
                stim_data(~conf_model.independent_channel,:)-pred.';

            switch conf_model.corr_correction_mtrf_replace
                case 'remove'
                    % falls throught
                case 'replace-indep'
                    stim_data=cat(1,stim_data(~conf_model.independent_channel,:),pred.');
                case 'replace-dep'
                    stim_data=cat(1,stim_data(conf_model.independent_channel,:),pred.');
                case 'append'
                    stim_data=cat(1,stim_data,pred.');
            end

        case "inputMultiplier"
            mod=stim_data(conf_model.modifier_channel,:);
            mod=mod/max(mod);


            stim_data=stim_data(~conf_model.modifier_channel,:);

            input1= stim_data(conf_model.independent_channel,:);
            xlag=lagGen( input1.',[index_tmin:index_tmax],1,1);
            pred1=xlag*conf_model.w_red.(S_ID_l{1});

            input2= mod.*input1;
            xlag=lagGen( input2.',[index_tmin:index_tmax],1,1);
            pred2=xlag*conf_model.w_red.(S_ID_l{1});


            switch conf_model.corr_correction_mtrf_replace
               case 'reduce_dep_replace-indep-append'
                    stim_data=cat(1 ...
                        ,stim_data(~conf_model.independent_channel,:)-pred1...
                        ,pred1.'...
                        ,pred2.');
        
                case 'replace-indep-append'
                    stim_data=cat(1, stim_data(~conf_model.independent_channel,:),pred1.',pred2.');
                case 'replace-dep-append'
                    stim_data(~conf_model.independent_channel,:)=pred1.';
                    stim_data=cat(1,stim_data,pred2.');
                case 'remove-append-input'
                    stim_data(~conf_model.independent_channel,:)=stim_data(~conf_model.independent_channel,:)-pred1.';
                    stim_data(conf_model.independent_channel,:)=input1;
                    stim_data=cat(1,stim_data,input2);
            end
        case "inputMultiplier_V2"
            mod=stim_data(conf_model.modifier_channel,:);
            mod=mod/max(mod);



            stim_data=stim_data(~conf_model.modifier_channel,:);


            input1= stim_data(conf_model.independent_channel,:);
            xlag=lagGen( input1.',[index_tmin:index_tmax],1,1);
            pred1=xlag*conf_model.w_red.(S_ID_l{1});



            input2= mod.*input1;
            xlag=lagGen( input2.',[index_tmin:index_tmax],1,1);
            pred2=xlag*conf_model.w_red.(S_ID_l{1});


            switch conf_model.corr_correction_mtrf_replace


                case 'replace-dep-append'
                    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
                    stim_data(~conf_model.independent_channel,:)=pred1.'-pred2.';
                    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
                    stim_data=cat(1,stim_data,pred2.');
                case 'remove-append-input'
                    stim_data(~conf_model.independent_channel,:)=stim_data(~conf_model.independent_channel,:)-(pred1-pred2).';
                    stim_data(conf_model.independent_channel,:)=(input1-input2);
                    stim_data=cat(1,stim_data,input2);
            end
        case "inputMultiplier_V3"
            mod=stim_data(conf_model.modifier_channel,:);
            mod=mod/max(mod);



            stim_data=stim_data(~conf_model.modifier_channel,:);


            input1= stim_data(conf_model.independent_channel,:);
            xlag=lagGen( input1.',[index_tmin:index_tmax],1,1);
            pred1=xlag*conf_model.w_red.(S_ID_l{1});


            input2= mod.*input1;
            xlag=lagGen( input2.',[index_tmin:index_tmax],1,1);
            pred2=xlag*conf_model.w_red.(S_ID_l{1});


            switch conf_model.corr_correction_mtrf_replace
                case 'replace-dep-append'
                    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
                    stim_data(~conf_model.independent_channel,:)=pred1.';
                    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
                    stim_data=cat(1,stim_data,pred2.');
                case 'remove-append-input'
                    stim_data(~conf_model.independent_channel,:)=stim_data(~conf_model.independent_channel,:)-pred1.';
                    stim_data(conf_model.independent_channel,:)=(input1-input2);
                    stim_data=cat(1,stim_data,input2);
            end
        case "inputMultiplier_V4"
            mod=stim_data(conf_model.modifier_channel,:);
            mod=mod/max(mod);



            stim_data=stim_data(~conf_model.modifier_channel,:);


            input1= stim_data(conf_model.independent_channel,:);
            xlag=lagGen( input1.',[index_tmin:index_tmax],1,1);
            pred1=xlag*conf_model.w_red.(S_ID_l{1});


            input2= mod.*input1;
            xlag=lagGen( input2.',[index_tmin:index_tmax],1,1);
            pred2=xlag*conf_model.w_red.(S_ID_l{1});


            switch conf_model.corr_correction_mtrf_replace
                case 'replace-indep-append'
                    stim_data=cat(1, stim_data(~conf_model.independent_channel,:),pred1.',(2*pred2-pred1).');
                case 'remove-append-input'
                    stim_data(~conf_model.independent_channel,:)=stim_data(~conf_model.independent_channel,:)-pred1.';
                    stim_data(conf_model.independent_channel,:)=(input1);
                    stim_data=cat(1,stim_data,2*input2 -input1);
            end
        case "inputMultiplier_Ortho"
            mod=stim_data(conf_model.modifier_channel,:);
            mod=mod/max(mod);


            stim_data=stim_data(~conf_model.modifier_channel,:);


            input1= stim_data(conf_model.independent_channel,:);
            xlag=lagGen( input1.',[index_tmin:index_tmax],1,1);
            pred1=xlag*conf_model.w_red.(S_ID_l{1});


            input2= mod.*input1;
            xlag=lagGen( input2.',[index_tmin:index_tmax],1,1);
            pred2=xlag*conf_model.w_red.(S_ID_l{1});
            % ortahonalis thh predictions
            d=mean(mean(pred1.*pred1))
            e=mean(mean(pred2.*pred2))
            c=mean(mean(pred1.*pred2))
            pred3=sqrt(d)/sqrt(e-c*c/d)*pred2  -sqrt(d/(e-c*c/d))*c/d *pred1

            % mean(mean(pred1.*pred3))
            % mean(mean(pred3.*pred3))-d


            switch conf_model.corr_correction_mtrf_replace
                case 'reduce_dep_replace-indep-append'
                    stim_data=cat(1 ...
                        ,stim_data(~conf_model.independent_channel,:)-pred1...
                        ,pred1.'...
                        ,pred3.');
                case 'replace-indep-append'
                    stim_data=cat(1, stim_data(~conf_model.independent_channel,:),pred1.',pred3.');
                case 'remove-append-input'
                    stim_data(~conf_model.independent_channel,:)=stim_data(~conf_model.independent_channel,:)-pred1.';
                    stim_data(conf_model.independent_channel,:)=(input1);
                    stim_data=cat(1,stim_data,2*input2 -input1);
            end
        case "inputMultiplier_audibel_V1"
             
            mod=stim_data(conf_model.modifier_channel,:);
            mod=mod/max(mod);

            stim_data=stim_data(~conf_model.modifier_channel,:);


            input1= cat(1,stim_data(conf_model.independent_channel,:),...
                0* mod.*stim_data(conf_model.independent_channel,:));
            xlag=lagGen( input1.',[index_tmin:index_tmax],1,1);
            pred1=xlag*conf_model.w_red.(S_ID_l{1});

            input2= cat(1,0*stim_data(conf_model.independent_channel,:),...
                 mod.*stim_data(conf_model.independent_channel,:));
            xlag=lagGen( input2.',[index_tmin:index_tmax],1,1);
            pred2=xlag*conf_model.w_red.(S_ID_l{1});
    end







    if strcmp(conf_model.perm_type,'cycel')
        N=conf_model.perm_N;
        N_perm=size(sobs,2);
        sobs_perm= ceil(N_perm/N*(0:N-1)).';
        sobs=cat(2,sobs,zeros(size(sobs)));

    end

end