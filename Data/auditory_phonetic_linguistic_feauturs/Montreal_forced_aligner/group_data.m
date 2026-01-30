clear all


fiels={'1_funny-story.mat' ,'2_fantasy-story.mat' ,...
    '3_boring-story.mat','4_realistic-story.mat',...
    '5_adventure-story.mat','6_boring-story-two.mat'};
stim=struct();
i=0
stim.type="event"
stim.lable="Phon_featur"
for  name=fiels
    i=i+1;
    data=load(name{1}).res.phones;
    if ~isfield(stim,'fs')
    stim.fs=data.fs;
    elseif   stim.fs~=data.fs
        disp("warning")
       
    end
    stim.(['S' num2str(i)])=data.event;

end
save('Phon_featur_V1',"stim")

for j=1:6 
[coeff,score,latent,tsquared,explained,mu]=pca(reshape([stim.(['S' num2str(j)]).vector], 18, size(stim.(['S' num2str(j)]),2)).');
 for i= 1:size(stim.(['S' num2str(j)]),2)
  stim.(['S' num2str(j)])(1,i).vector=score(i,:);
 end
end

save('Phon_featur_V1_PCA',"stim")



