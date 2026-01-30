function [stim,conf_model,lamda_model]=kd_prep_model(conf_model)
% This function prepares the model by 
% * loading the stimulus files
% * configuring the permutation analysis
% * decomposing the input space 
% * simulating ride parameter(lambda) 

%12.09.2025 KD


disp(['Starting model preparation:'])

%% loading the stimulus files
disp(['loading stimulus file ...'])
stim = kdload_stim(conf_model);

%% configuring the permutation analysis
% this finds the correct logical indexining for the perm
% anaysis
n_s_c=0;
nl=[];

for i=1:size(stim,2)
    nl(i)=n_s_c;
    if strcmp(stim{i}.type,'time_trace')

        if isfield(conf_model,'stimband')
            n_s_c=size(conf_model.stimband{i},2)
        else
            n_s_c= n_s_c+size(stim{i}.S1,2);
        end
    elseif strcmp(stim{i}.type,'event')
        if isfield(conf_model,'stimband')
            n_s_c=size(conf_model.stimband{i},2)
        else
            n_s_c= n_s_c+size(stim{i}.S1(1).vector,2);
        end

    end

end

%% adjusting permutation analysis for decomposing the input space 

if conf_model.corr_correction_mtrf
    N_inputs=size(stim,2)+1;
    nl(i+1)=n_s_c;

    disp(['configuring permatation aalysis'])
    temp= ones(1,n_s_c);
    for i=1:size(stim,2)
        temp(conf_model.independent_channel{i}+nl(i))=zeros(1,size(conf_model.independent_channel{i},2));
    end
    conf_model.independent_channel=~temp;

    n_s_c=n_s_c+ sum(temp) ; 
else
    N_inputs=size(stim,2);
    conf_model.independent_channel=logical(ones(1,n_s_c));
end


%% configuring the permutation analysise 
if conf_model.perm_an
    disp(['configuring permatation aalysis'])
    temp= ones(1,n_s_c);
    for i=1:N_inputs
        temp(conf_model.perm_fixed_channel{i}+nl(i))=zeros(1,size(conf_model.perm_fixed_channel{i},2));
    end
    N=sum(~conf_model.independent_channel);
    switch conf_model.corr_correction_mtrf_replace
        case 'remove'
            temp=temp(1:nl(N_inputs));
        case 'replace'
            temp=temp([find(~conf_model.independent_channel),(nl(N_inputs)+1):n_s_c]);
        case 'append'
            % falls throught
    end


    conf_model.perm_shuffel_channel=logical(temp);
    conf_model.perm_fixed_channel=~temp;

else

    conf_model.perm_fixed_channel=logical(ones(1,n_s_c));
end


%%  decomposing the input space 

if conf_model.corr_correction_mtrf

    conf_model=kd_corr_correction_mtrf(stim,conf_model)

    
end

%%  simulating ride parameter(lambda) 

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
    lamda_model=[];

end




end