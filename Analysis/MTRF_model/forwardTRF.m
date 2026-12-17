
%%% main script of  cyclic-mTRF model
% This is the main script for the cyclic permutation-based analysis of mtrf
% out of the article.  This script is distributed under a  "license xxxx"
% and is intended for academic use only. It should be cited as(xxx).
%
% This script assumes that the data has already been preprocessed and that
% an ICA has been performed. The data structure is given as an example on
% the GUIT due to data protection law, only surrogate data is provided in
% the GUIT hub, which should therefore not be analyzed
%
% If you have any problems using this script, please read the associated
% publication. If the questions remain unresolved, do not hesitate to
% contact me directly via e-mail.  Please include "cyclic-mTRF"
% in the subject line of your email.
% "kodap95gmail.com"
%

%% Some basic setup
% loads all relevant functions

try
     run("config.m")
catch
    run("config_default.m")
end


run("functions\setup.m")
global Model_name_L pool_flag ;
for Model_name=Model_name_L
    % loops diffent settings files
    
    conf_model_a=kdsetup_model(Model_name{1}); 
    for i=  1:size(conf_model_a,2)
        % loops diffent moddels in the same setting files

        tic
        disp(datetime)

        [stim,conf_model,lamda_model]=kd_prep_model(conf_model_a(i));
        % Loading Stimulus data
        clear rAll rAllElec modelAll StimeCorrAll rAll_val accepted
        [rAll,rAll_val,modelAll,accepted] = kd_setup_structs(conf_model);

        %% parfor
        disp(datetime)
        if  pool_flag
            parfor (iiSub_l = 1:size(conf_model.Sub,2))
                %runs multiple participants in parallel, adjust "setup.m" 
                % If memory is not properly utilized

                iiSub=conf_model.Sub(iiSub_l);
                if ~isfield(conf_model,'Sub_prefix')
                    ID=['Sub' num2str(iiSub)];
                else
                    ID= sprintf(conf_model.Sub_prefix, iiSub);
                end
                [rAll_temp,rAll_val_temp,modelAll_temp,accepted_temp]=...
                    kd_setup_structs(conf_model);
                % load ICA martix
                neural_ICA = kdload_ICA(conf_model,ID);
                % Loading preprocessed EEG
                neural = kdload_neural(conf_model,ID);
                for jj = conf_model.index_S_names
                    S_ID=conf_model.S_names{jj};
                    disp(['The analysis of the subject(' ID ') story' S_ID ' is started.'])
                    try
                        % temporally aligning neueral stimulus data and 
                        % downsamplin simulus and
                        stim_data=...
                         kd_aligne_stim_to_neural(stim,neural,...
                                                   conf_model,...
                                                   S_ID,ID);
                        % TRF crossvalidation - determining optimal 
                        % regularisation parameter
                        if ~strcmp(conf_model.mode,'new')
                            [accepted_temp.(S_ID),...
                             rAll_temp.(S_ID),...
                             rAll_val_temp.(S_ID),...
                             modelAll_temp.(S_ID)] = ...
                                old_mtrf(stim_data,neural,conf_model,jj);

                        else     %new% method of proccessing
                            % run a optimiyed mTRF model
                            [accepted_temp.(S_ID),...
                             rAll_temp.(S_ID),...
                             rAll_val_temp.(S_ID),...
                             modelAll_temp.(S_ID)] = ...
                            GPU_mtrf(stim_data,neural,neural_ICA,conf_model,jj);
                        end

                    catch
                        %% error hanlding
                        x=1;%log(S_ID)=1
                    end
                end
                disp(['The analysis of the subject(' ID ') is completed.'])
                rAll(iiSub_l) = rAll_temp;
                rAll_val(iiSub_l)=rAll_val_temp;
                modelAll(iiSub_l)=modelAll_temp;
                accepted(iiSub_l)=accepted_temp;
            end
        else
            for (iiSub_l = 1:size(conf_model.Sub,2))
                %runs multiple participants in parallel, adjust "setup.m" 
                % If memory is not properly utilized

                iiSub=conf_model.Sub(iiSub_l);
                if ~isfield(conf_model,'Sub_prefix')
                    ID=['Sub' num2str(iiSub)];
                else
                    ID= sprintf(conf_model.Sub_prefix, iiSub);
                end
                [rAll_temp,rAll_val_temp,modelAll_temp,accepted_temp]=...
                    kd_setup_structs(conf_model);
                % load ICA martix
                neural_ICA = kdload_ICA(conf_model,ID);
                % Loading preprocessed EEG
                neural = kdload_neural(conf_model,ID);
                for jj = conf_model.index_S_names
                    S_ID=conf_model.S_names{jj};
                    disp(['The analysis of the subject(' ID ') story' S_ID ' is started.'])
                    try
                        % temporally aligning neueral stimulus data and 
                        % downsamplin simulus and
                        stim_data=...
                         kd_aligne_stim_to_neural(stim,neural,...
                                                   conf_model,...
                                                   S_ID,ID);
                        % TRF crossvalidation - determining optimal 
                        % regularisation parameter
                        if ~strcmp(conf_model.mode,'new')
                            [accepted_temp.(S_ID),...
                             rAll_temp.(S_ID),...
                             rAll_val_temp.(S_ID),...
                             modelAll_temp.(S_ID)] = ...
                                old_mtrf(stim_data,neural,conf_model,jj);

                        else     %new% method of proccessing
                            % run a optimiyed mTRF model
                            [accepted_temp.(S_ID),...
                             rAll_temp.(S_ID),...
                             rAll_val_temp.(S_ID),...
                             modelAll_temp.(S_ID)] = ...
                            GPU_mtrf(stim_data,neural,neural_ICA,conf_model,jj);
                        end

                    catch
                        %% error hanlding
                        x=1;%log(S_ID)=1
                    end
                end
                disp(['The analysis of the subject(' ID ') is completed.'])
                rAll(iiSub_l) = rAll_temp;
                rAll_val(iiSub_l)=rAll_val_temp;
                modelAll(iiSub_l)=modelAll_temp;
                accepted(iiSub_l)=accepted_temp;
            end
        end
        %saving the result
        kdsave(conf_model,accepted,rAll,rAll_val,modelAll,lamda_model);
        t=seconds(toc);
        t.Format="hh:mm:ss";
        disp(t)

    end

end

% shut down the  pool
delete(gcp('nocreate'))

return;


