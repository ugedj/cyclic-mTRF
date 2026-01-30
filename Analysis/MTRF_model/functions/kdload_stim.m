function stim = kdload_stim(conf_model)
%This function loads the different stimuli. For testing purposes, it can 
% also rearrange the stimuli.

%12.09.2025 KD

%% loading the different types

for i= 1:size(conf_model.stimtype,1)
    if contains(conf_model.stimtype{i},'Env_V')
        stim{i}=load(['..\..\Data\auditory_phonetic_linguistic_feauturs\Sound_Envelop\' conf_model.stimtype{i} '.mat']).Env;
   end
    if contains(conf_model.stimtype{i} ,'Spec_V1')
        stim{i}=load(['..\..\Data\auditory_phonetic_linguistic_feauturs\Sound_SPEC\V1\' upper(conf_model.stimtype{i}) '.mat']).SPEC;
    end

    if contains(conf_model.stimtype{i},'Phon_featur_V1')
        stim{i}=load(['..\..\Data\auditory_phonetic_linguistic_feauturs\Montreal_forced_aligner\' conf_model.stimtype{i} '.mat']).stim;
    end
    
    for j=conf_model.stories
        if size(stim{i}.(['S' num2str(j)]),2)>size(stim{i}.(['S' num2str(j)]),1)...
                 &&  ~strcmp(stim{i}.type,"event") 
            stim{i}.(['S' num2str(j)])=stim{i}.(['S' num2str(j)]).'
        end
    end
end

% shuffel storys for test purposes(testing purposes only)
switch conf_model.suffel_stories
    case 'perm'
        %rearranges stimuli  
        disp('Warning  input has been intentinally reorderd')
        stim.S7=stim.S2;
        stim.S1=cat(1,stim.S3,stim.S4(1:270858 ,:));
        stim.S2=cat(1,stim.S4,stim.S5(1:270858 ,:));
        stim.S3=cat(1,stim.S5,stim.S6(1:270858 ,:));
        stim.S4=cat(1,stim.S6,stim.S7(1:270858 ,:));
        stim.S5=cat(1,stim.S7,stim.S1(270858 ,:));
        stim.S6=cat(1,stim.S1,stim.S3(270858 ,:));
        stim=rmfield(stim,'S7');
    case 'rand'
        % repalce stimuli by wight noise
        stim.S1=randn(size(stim.S1));
        stim.S2=randn(size(stim.S2));
        stim.S3=randn(size(stim.S3));
        stim.S4=randn(size(stim.S4));
        stim.S5=randn(size(stim.S5));
        stim.S6=randn(size(stim.S6));
    case 'reverse'
        stim.S1=stim.S1(end:-1:1,:);
        stim.S2=stim.S2(end:-1:1,:);
        stim.S3=stim.S3(end:-1:1,:);
        stim.S4=stim.S4(end:-1:1,:);
        stim.S5=stim.S5(end:-1:1,:);
        stim.S6=stim.S6(end:-1:1,:);

end



end