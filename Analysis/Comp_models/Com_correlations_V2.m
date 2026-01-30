%% Corrlation base moel comparison
% This script compares two models by analyzing how the strength of
% their correlation between predictions and observed data differs.
% KD 16.07.2025

clc
clear all
close all

P={};
fig=figure('Renderer', 'painters', 'Position', [10 10 900 600])
hold on
tiledlayout(1,2,"TileSpacing","tight")

sn_L={'Plot_V2.m','Plot_V3.m'}%{'Plot_V1.m','Plot_V1_S.m','Plot_V2.m','Plot_V2_S.m'}

%% loading the data



for sn =sn_L
t=nexttile
hold on
    run (['settings_V2\' sn{1}])
N=size(Model_L.',2)
i_M=0;
for M=Model_L.'

i_M=i_M+1;
R_A=load(['..\..\Results\Models\' M{1} '\rAll.mat']).rAll;
data_all.(M{1})=[];
i=0;
for story = fieldnames(R_A).'
    i=i+1;
  
    j=0;
    data_A=[];

    for ID=1:size(R_A,2)
        if size([R_A(ID).(story{1}) ],1)==1
            j=j+1;
            data_A(j)=R_A(ID).(story{1});        
        end
    end
    
    [~,p_A]=ttest(data_A);
    
    M_A(i,i_M)=mean(data_A);


    P(i+(i_M-1)*6)={ ['p=',num2str(round(p_A,3))]}
    data_all.(M{1})=cat(2,data_all.(M{1}),data_A);
 
    xline(t,i+0.5,HandleVisibility="off")

   
    if p_A<0.1
        if p_A<0.05
            text(t,i+N/(N+1.5)*((i_M-(N+1)/2)/N),M_A(i,i_M)+0.01 * sign(M_A(i,i_M)),'*','HorizontalAlignment','center')
        else
            text(t,i+N/(N+1.5)*((i_M-(N+1)/2)/N),M_A(i,i_M)+0.01 * sign(M_A(i,i_M)),'.','HorizontalAlignment','center')
        end 
    else
        text(t,i+N/(N+1.5)*((i_M-(N+1)/2)/N),M_A(i,i_M)+0.01 * sign(M_A(i,i_M)),'(ns)','HorizontalAlignment','center','FontSize',5)
    end
   ticks(i+(i_M-1)*6)=i+N/(N+1.5)*((i_M-(N+1)/2)/N);

end
end
[ticks,index]=sort(ticks);
P=P(index);

ylim([-0.1,0.1])
xlim([0.5,i+0.5])


b=bar(M_A)
xticks(ticks.')
xticklabels(P)

xtickangle(90)
legend(Txt,Location="southeast")

title(Title)
end

fig.Units="centimeters"
temp=fig.Position
fig.Position=[temp(1:2), 21,8]

saveas(fig,'Plot.png')









