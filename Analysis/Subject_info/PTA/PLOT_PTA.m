%% This scrip PLt ether pure tone audigramms of aaveraged acoss differnsubjects 
clear all 
close all
load ("..\..\..\Data\PI.mat")

Gruppe=[1:13,15:27]
i=0
for g=Gruppe
    i=i+1
    
    data=PI.(['S' num2str(g,'%03.f')]);
age(i)= data.Prescreen_Q.Age;
data=data.PTA;
    data={data.left_0_5khz{1}(1:end-5),data.left_1khz{1}(1:end-5),...
        data.left_2khz{1}(1:end-5),data.left_4khz{1}(1:end-5);...
       data.right_0_5khz{1}(1:end-5),data.right_1khz{1}(1:end-5),...
       data.right_2khz{1}(1:end-5),data.right_4khz{1}(1:end-5) };
    data=cellfun(@str2num,data)
    PTA4(i)=min(mean(data,2))
    data_all(i,:,:)=data;

end
% 
% plot(age,PTA4,'Marker','o','LineStyle','none')
% fitlm(age,PTA4)
fig=figure
t= tiledlayout(1,2,"TileSpacing","tight")
xlabel(t,'center frequenzies in kHz')
ylabel(t,'pure tone thresholde in dB HL')
c_l={'b','r'}
for i=1:2
nexttile
grid on

hold on 
ylim([-20,40])
xlim(sqrt(2)*[0.25,4])
xticks([0.5, 1, 2, 4])

if i==2
    yticklabels([])

    text(0.5,-18,'mean of right-ears',Color='r')
else
    text(0.5,-18,'mean of left-ears',Color='b')
   
end

yline(0,Color=[0 0 0],HandleVisibility="off")

plot([0.5, 1, 2, 4],squeeze(data_all(:,i,:)).',Marker="x", Color=[0.5,0.5,0.5],LineStyle="--",HandleVisibility="off")
plot([0.5, 1, 2, 4],squeeze(mean(data_all(:,i,:))).',Marker="o", Color=c_l{i},LineStyle="-",HandleVisibility="off")

set(gca, 'YDir','reverse')
set(gca, 'xScale','log')

end

saveas(fig,'PTA.png')