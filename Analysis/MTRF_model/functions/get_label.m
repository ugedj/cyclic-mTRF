function [index,index_pi,S_ID,S_ID_l]= get_label(stim_data,conf_model,jj)
%This function populates the loop variable used to analyze multiple stories
% or the merger of multiple stories 

%****Outputs*****

    %index, The index of the story or merged story (e.g., S1 or SM1), 
    % depending on whether merge mode is activated

    %index_pi, List of all indexes included in the current model input. 
    % For individual stories, this defaults to just the one story index.

    %S_ID: The name of the story or merged story (e.g., S1 or SM1), 
    % depending on whether merge mode is activated.

    %S_ID_l: List of all stories included in the current model input. 
    % For individual stories, this defaults to a single story.

S_ID=fieldnames(stim_data);
if conf_model.merge_stories
    S_ID=S_ID(contains(S_ID,'SM'));
    S_ID=S_ID{jj};
    S_ID=S_ID(1:3);
else
    S_ID=S_ID(~contains(S_ID,'corr').');
    S_ID=S_ID{jj};
end

S_ID_l={};
if conf_model.merge_stories
    index_pi=conf_model.merge_stories_def.(S_ID);
    index=jj +  max(conf_model.stories);
    for jjj= 1:size(index_pi,2)
        S_ID_l{jjj}=['S' num2str(index_pi(jjj)) ];
    end
else
    index=jj;
    index_pi=jj;
    S_ID_l={S_ID};
end
end