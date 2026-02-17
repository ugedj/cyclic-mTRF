function [stim,conf_model,lamda_model]=kd_prep_model(conf_model)
% This function prepares the model by 
% * loading the stimulus files
% * configuring the permutation analysis
% * decomposing the input space 
% * simulating ride parameter(lambda) 
disp(['Starting model preparation:'])

%% loading the stimulus files
disp(['loading stimulus file ...'])
stim = kdload_stim(conf_model);

%% configuring the permutation analysis
% this finds the correct logical indexining for the perm
% anaysis
% total number of channels of all stimulus representations
% (will be populated below) 
    n_s_c=0;
% nl ->Array containing the total number of stimulus channels preceding 
% each stimulus representation. For example, [0,10] means there are 0 
% channels before the first and 10 channels before the second stimulus 
% representation.
%(will be populated below)
    nl=[];
% populating the values 
for i=1:size(stim,2)
    nl(i)=n_s_c;
    if strcmp(stim{i}.type,'time_trace')
        if isfield(conf_model,'stimband')
            n_s_c=size(conf_model.stimband{i},2);
        else
            n_s_c= n_s_c+size(stim{i}.S1,2);
        end
    elseif strcmp(stim{i}.type,'event')
        if isfield(conf_model,'stimband')
            n_s_c=size(conf_model.stimband{i},2);
        else
            n_s_c= n_s_c+size(stim{i}.S1(1).vector,2);
        end
    end
end
% Adjusting the permutation parameter values in case the analysis is done 
% with decomposing the input space. This feature is currently experimental.

if conf_model.corr_correction_mtrf
    N_inputs=size(stim,2)+1;
    nl(i+1)=n_s_c;
    temp= ones(1,n_s_c);
    for i=1:size(stim,2)
        temp(conf_model.independent_channel{i}+nl(i))=...
            zeros(1,size(conf_model.independent_channel{i},2));
    end
    conf_model.independent_channel=~temp;

    n_s_c=n_s_c+ sum(temp) ; 
else
    N_inputs=size(stim,2);
    conf_model.independent_channel=logical(ones(1,n_s_c));
end


%% Computing an index array indicating which of the stimulus channels will 
% be permuted.(relines on the variabels n_s_c an nl)
% Which channel to permute is defined in the 'perm_fixed_channel' field of 
% the config object. See example settings for a detailed description.

if conf_model.perm_an
    disp(['Configuring permatation analysis'])
    temp= ones(1,n_s_c);
    for i=1:N_inputs
        temp(conf_model.perm_fixed_channel{i}+nl(i))=...
            zeros(1,size(conf_model.perm_fixed_channel{i},2));
    end

    N=sum(~conf_model.independent_channel);
    % adjustment for stimulus decompensation
    switch conf_model.corr_correction_mtrf_replace
        case 'remove'
            temp=temp(1:nl(N_inputs));
        case 'replace'
            temp=temp([find(~conf_model.independent_channel),...
                (nl(N_inputs)+1):n_s_c]);
        case 'append'
            % falls throught
    end

    conf_model.perm_shuffel_channel=logical(temp);
    conf_model.perm_fixed_channel=~temp;
else
    conf_model.perm_fixed_channel=logical(ones(1,n_s_c));
end


%%  decomposing the input space (experimenetla feature)
if conf_model.corr_correction_mtrf
    conf_model=kd_corr_correction_mtrf(stim,conf_model)    
end

%%  Simulating ride parameter(lambda) 
% Starts the simulation of the optimal ridge paramter see settings file 
% for details description of the prapameters

if strcmp(conf_model.lambdas_mode, "simulation")
    disp(['simulating ridg paramter'])
    lamda_model=kdsimulate_lambda(stim,conf_model);
    for f=fields(lamda_model).'
        [~,i]=max(mean(lamda_model.(f{1}),2));
        conf_model.lambdas_best.(f{1})=i;
    end
    figure
    hold on
    for f=fields(lamda_model).'
        plot(conf_model.lambdas, mean(lamda_model.(f{1}),2))
        xscale log
    end
else
    % catches cases without permuation analysis 
    lamda_model=[];
end



end