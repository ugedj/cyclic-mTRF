clear all
load("Phon_featur_V1.mat")
load("res_N_39_2.mat")
load("L.mat")

V_ETF=res.V18
V_ETF=cat(2,V_ETF,zeros(18,2))

for i=1:6
    SID=['S' num2str(i)];
    
    for j= 1:size(stim.(SID),2)        
       stim.(SID)(j).vector= V_ETF(:,strcmp(L,stim.(SID)(j).lable_simpel)).';

    end

end

save("Phon_featur_VETF2.mat","stim")


load("Phon_featur_Vrand.mat")
for i=1:6
    SID=['S' num2str(i)];
    perm=randperm(size(stim.(SID),2)) ;
    for j= 1:size(stim.(SID),2)        
       stim.(SID)(j).vector= V_ETF(:,strcmp(L,stim.(SID)(perm(j)).lable_simpel)).';

    end

end


save("Phon_featur_VETF2rand.mat","stim")

%% -------------------------------------------------

clear all
load("Phon_featur_V1.mat")
load("res_N_39_2.mat")
load("L.mat")

V_ETF=res.V18

V_ETF= cat(1,V_ETF,ones(1,39)) %% addoning onest componenet 

V_ETF=cat(2,V_ETF,zeros(19,2))



for i=1:6
    SID=['S' num2str(i)];
    
    for j= 1:size(stim.(SID),2)        
       stim.(SID)(j).vector= V_ETF(:,strcmp(L,stim.(SID)(j).lable_simpel)).';

    end

end
save("Phon_featur_VETF2ON.mat","stim")


load("Phon_featur_Vrand.mat")
for i=1:6
    SID=['S' num2str(i)];
    perm=randperm(size(stim.(SID),2)) ;
    for j= 1:size(stim.(SID),2)        
       stim.(SID)(j).vector= V_ETF(:,strcmp(L,stim.(SID)(perm(j)).lable_simpel)).';

    end

end

save("Phon_featur_VETF2ONrand.mat","stim")