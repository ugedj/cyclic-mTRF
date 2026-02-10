

path ='..\..\..\Data\auditory_phonetic_linguistic_feauturs\Montreal_forced_aligner';

path_map=['..\..\..\Data\auditory_phonetic_linguistic_feauturs\',....
                  'Montreal_forced_aligner\phon_mapping.txt'];

path_out='..\..\..\Data\auditory_phonetic_linguistic_feauturs\Montreal_forced_aligner';



phones_c.fs=100;
words_c.fs=100;


fiels={'1_funny-story.mat' ,'2_fantasy-story.mat' ,...
    '3_boring-story.mat','4_realistic-story.mat',...
    '5_adventure-story.mat','6_boring-story-two.mat'};
stim=struct();
i=0;
stim.type="event";
stim.lable="Phon_featur";