function [index,index_pi,S_ID,S_ID_l]= get_label(stim_data,conf_model,jj)


%Configures loop indices.

%12.11.2025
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
    index=jj +6;
    for jjj= 1:size(index_pi,2)
        S_ID_l{jjj}=['S' num2str(index_pi(jjj)) ];
    end
else
    index=jj;
    index_pi=jj;
    S_ID_l={S_ID};
end
end