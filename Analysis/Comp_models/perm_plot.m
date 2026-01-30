
clear all
load("C:\Users\kdapper\Documents\Nerualentrainment\Results\Models\Model_V9_A_6\rAll_val.mat")

for i=1:18

L(i,:,:)=squeeze(rAll_val(i).SM1(:,1,:));
end
L=squeeze(mean(L,1));

L= mean(L,2);

hist(L);
xline(L(1));
phist=mean(L(2:end)>L(1))
mean(L);

if kstest(L)
    sig=std(L);
    z=(L(1)-mean(L))/sig;
    p_model=normcdf(-1*z);
end
legend({"distrubutio", ['observation r=' num2str(L(1))]})
title(['r_{mean}=' num2str( mean(L(2:end))) '   p_{hist}=' num2str(phist) '   p_{model}=' num2str(p_model)])