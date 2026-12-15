clear all
load("Phon_featur_V1.mat")



for i=1:6
    SID=['S' num2str(i)];
    
    for j= 1:size(stim.(SID),2)      
        if sum(abs(stim.(SID)(j).vector))~=0
            stim.(SID)(j).vector= cat(2,stim.(SID)(j).vector,1);
        else
            stim.(SID)(j).vector= cat(2,stim.(SID)(j).vector,2);
        end
    end
    


end

save("Phon_featur_VPVON.mat","stim")

stim2=stim;

for i=1:6
    SID=['S' num2str(i)];
    perm=randperm(size(stim.(SID),2)) ;
    for j= 1:size(stim.(SID),2)        
       stim.(SID)(j).vector= stim2.(SID)( perm(j)).vector;

    end

end

save("Phon_featur_VPVONrand.mat","stim")


