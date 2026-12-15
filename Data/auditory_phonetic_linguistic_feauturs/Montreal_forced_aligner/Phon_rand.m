

clear all
%%
if false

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

end
%%
if false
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
end


if true

    load("Phon_featur_V1.mat")
    for i=1:6
        S=['S' num2str(i)]
        temp=...
        round((stim.(S)(end).latency-stim.(S)(1).latency)* sort(rand(size(stim.(S))))) ...
            +stim.(S)(1).latency;
     
        for j=1:size(stim.(S),2);
            stim.(S)(j).latency=temp(j);
        end

    end
   % save("Phon_featur_Vrand_temp.mat",'stim')
end