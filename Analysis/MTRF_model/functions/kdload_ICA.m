function neural_ICA = kdload_ICA(conf_model,ID)

% Loade the ICA maix form a file

% KD 12.11.2025

if conf_model.ICA_space
    % if merge are loade later
    if ~conf_model.merge_stories
        neural_ICA=load([conf_model.path_ICA ID '.mat']).neural;
    else
        for i=conf_model.merge_stories_list
            S_ID =['SM' num2str(i)]
            neural_ICA.(S_ID)=load([conf_model.path_ICA_merg.(S_ID) ID '.mat']).neural;
        end
    end
else
    neural_ICA=struct;
end
end