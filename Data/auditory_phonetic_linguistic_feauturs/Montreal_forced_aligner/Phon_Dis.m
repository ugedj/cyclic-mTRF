clear all
load("Phon_featur_V1.mat")
load("index_L.mat")
load("L.mat")

V_ETF=zeros(37,41);

for i=1:size(index_L,2)-2
    V_ETF(i,index_L(i))=1;
end



for i=1:6
    SID=['S' num2str(i)];
    
    for j= 1:size(stim.(SID),2)        
       stim.(SID)(j).vector= V_ETF(:,strcmp(L,stim.(SID)(j).lable_simpel)).';

    end

end

%save("Phon_featur_VDIS.mat","stim")


load("Phon_featur_Vrand.mat")
for i=1:6
    SID=['S' num2str(i)];
    perm=randperm(size(stim.(SID),2)) ;
    for j= 1:size(stim.(SID),2)        
       stim.(SID)(j).vector= V_ETF(:,strcmp(L,stim.(SID)(perm(j)).lable_simpel)).';

    end

end

%save("Phon_featur_VDISrand.mat","stim")


%% 
clear all
load("Phon_featur_V1.mat")
load("index_L.mat")
load("L.mat")

V_ETF=zeros(38,41);

for i=1:size(index_L,2)-2
    V_ETF(i,index_L(i))=1;
    V_ETF(38,index_L(i))=1;
end



for i=1:6
    SID=['S' num2str(i)];
    
    for j= 1:size(stim.(SID),2)        
       stim.(SID)(j).vector= V_ETF(:,strcmp(L,stim.(SID)(j).lable_simpel)).';

    end

end

%save("Phon_featur_VDISON.mat","stim")


load("Phon_featur_Vrand.mat")
for i=1:6
    SID=['S' num2str(i)];
    perm=randperm(size(stim.(SID),2)) ;
    for j= 1:size(stim.(SID),2)        
       stim.(SID)(j).vector= V_ETF(:,strcmp(L,stim.(SID)(perm(j)).lable_simpel)).';

    end

end
save("Phon_featur_V2DISONrand.mat","stim")