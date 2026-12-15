

clear all
load("Phon_featur_V1.mat")

load("Phon_featur_V1.mat")
for i=1:6
    S=['S' num2str(i)]
    temp=stim.(S);
    perm=randperm(size(stim.(S),2));
    for j=1:size(stim.(S),2);
       stim.(S)(j).vector=[1];
    end

end

%save("Phon_featur_Vonset.mat",'stim')


%%%%
load("Phon_featur_V1.mat")
for i=1:6
    S=['S' num2str(i)]
    temp=stim.(S);
    perm=randperm(size(stim.(S),2));
    for j=1:size(stim.(S),2);
       stim.(S)(j).vector=temp(perm(j)).vector;
    end

end

%save("Phon_featur_Vrand.mat",'stim')

