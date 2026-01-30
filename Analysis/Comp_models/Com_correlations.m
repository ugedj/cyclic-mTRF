%% Corrlation base moel comparison
% This script compares two models by analyzing how the strength of
% their correlation between predictions and observed data differs.
% KD 16.07.2025

clc
clear all
close all

run settings\Plot_V6.m


fig=figure
hold on
%% loading the data
 R_A=load(['..\..\Results\Models\' Model_A '\rAll_val.mat']).rAll_val;
 R_B=load(['..\..\Results\Models\' Model_B '\rAll_val.mat']).rAll_val;
%R_A=load(['..\..\Results\Models\' Model_A '\rAll.mat']).rAll;
%R_B=load(['..\..\Results\Models\' Model_B '\rAll.mat']).rAll;
%Model_A=load(['..\..\Results\Models\' Model_A '\modelAll.mat']).modelAll;
%Model_B=load(['..\..\Results\Models\' Model_B '\modelAll.mat']).modelAll;

data_A_all=[];
data_B_all=[];
i=0;
for story = fieldnames(R_A).'
    i=i+1;
  
    j=0;
    data_A=[];
    data_B=[];
    for ID=1:size(R_A,2)
        if size([R_A(ID).(story{1}) ,R_B(ID).(story{1})],2)==2
            j=j+1;
            
            data_A(j)=R_A(ID).(story{1});
            data_B(j)=R_B(ID).(story{1});            
        end
    end
    
    [~,p_A]=ttest(data_A);
    [~,p_B]=ttest(data_B);
    [~,p_D]=ttest(data_A,data_B);
    P_A(i)=p_A;
    P_B(i)=p_B;
    P_D(i)=p_D;
    M_A(i)=mean(data_A);
    M_B(i)=mean(data_B); 
    M_D(i)=mean(data_A) - mean(data_B);
    P={P{:}, ['p=',num2str(round(p_A,3))],['p=',num2str(round(p_B,3))]}
    data_A_all=cat(2,data_A_all,data_A);
    data_B_all=cat(2,data_B_all,data_B);
    xline(i+0.5,HandleVisibility="off")
    txt='';
      if p_D<0.1
        if p_D<0.05
            txt=' (*)';
        else
            txt=' (.)';
        end 
    end
    text(i-0.35,0.035,{[story{1},txt],['p=' num2str(round(p_D,3))],['N=' num2str(j)]})
   
    if p_A<0.1
        if p_A<0.05
            text(i-0.15,M_A(i)/0.9,'*')
        else
            text(i-0.15,M_A(i)/0.9,'.')
        end 
    end
    
    if p_B<0.05
        if p_B<0.05
            text(i+0.15,M_B(i)/0.9,'*')
        else
            text(i+0.15,M_B(i)/0.9,'.')
        end 
        
    end



end

[~,P_total_A]=ttest(data_A_all);
[~,P_total_B]=ttest(data_B_all);
[~,P_total_D]=ttest(data_A_all,data_B_all);
clear story j  ID 

res.P_A=P_A
res.P_B=P_B
res.M_D=M_D
res.P_D=P_D
ylim([-0.1,0.1])
xlim([0.5,i+0.5])


[M_A;P_A;M_B;P_B;M_D;P_D]




b=bar([M_A;M_B].')
xticks(2*[0.4,0.6,0.9,1.1,1.4,1.6,1.9,2.1,2.4,2.6,2.9,3.1,3.4,3.6,3.9,4.1,4.4,4.6])
xticklabels(P)

xtickangle(45)
legend({text_A,text_B})
saveas(fig,'Plot.png')

figure
plot(data_A_all,data_B_all,'Marker','o','LineStyle','none')







