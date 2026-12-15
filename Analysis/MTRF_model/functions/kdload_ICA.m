function neural_ICA = kdload_ICA(conf_model,ID)

% Loade the ICA maix form a file

% KD 12.11.2025

if conf_model.ICA_space
    % if merge are loade later
    if ~conf_model.merge_stories
        if contains(conf_model.path_ICA,"%s") 
            temp_paths=sprintf('sub-%03d',str2num(ID(4:end)));
            temp_path = sprintf(conf_model.path_ICA,temp_paths);

             neural_ICA=load([temp_path '/' ID '.mat']).neural;
        else
            neural_ICA=load([conf_model.path_ICA ID '.mat']).neural;
        end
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