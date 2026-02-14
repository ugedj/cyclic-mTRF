function stim = kdload_stim(conf_model)
%This function loads the different stimuli. For testing purposes, it can 
% also rearrange the stimuli.

%12.09.2025 KD

%% loading the different types

for i= 1:size(conf_model.stimtype,1)

        stim{i}=load(conf_model.stimpath{i}).(conf_model.stimtype_label{i});
   

    
    for j=conf_model.stories
        if size(stim{i}.(['S' num2str(j)]),2)>size(stim{i}.(['S' num2str(j)]),1)...
                 &&  ~strcmp(stim{i}.type,"event") 
            stim{i}.(['S' num2str(j)])=stim{i}.(['S' num2str(j)]).';
        end
    end
end



end