close all 
clear all

i=0;
paths={'','','',''}
for nl=[4,8,16,32]
i=i+1
 paths{i}=['..\..\Data\noise_level' ...
     '\Sub_plot2_Noise_level_' ...
     num2str(nl)]

end
figure
 tiledlayout(1,4)


 for i = 1:4
    load([paths{i} '\lamda_model.mat'])
 nexttile
 hold on 
 ylim([0 1])
 for ii=1:6
    plot(mean(lamda_model.(['S' num2str(ii)]),2))
 end


 end