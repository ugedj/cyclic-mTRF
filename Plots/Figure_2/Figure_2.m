clear all
%close all
fig=figure
Data=[];
lbest=[];
tiledlayout(3,3,"TileSpacing","compact")


    x=zeros(1,6*28)
    x_inde_temp=[]
    x( x_inde_temp)...
        =ones(size( x_inde_temp))

    index=logical(reshape(x,6,28))
    index_S=[1:28]

for k=1:3



       temp_path=['..\..\Data\model\old_v2\Figure_old_audio_vs_phonems_V2\Figure_old_audio_vs_phonems_V2_stimpath_' ...
           num2str(k)] ;
    

    load([temp_path...
        '\rAll.mat'])

    load([temp_path...
        '\rAll_val.mat'])
    i=0

    for S=fieldnames(rAll).'
        i=i+1
        jj=0;
        for j= index_S
            jj=jj+1;
            try
                Data(k,i,j,:)= rAll(j).(S{1}).(S{1})
            catch
                if index(i,jj)==0
                    temp=squeeze(mean(rAll(j).(S{1}),3))
                    Data(k,i,jj,:)= temp;


                    [~,lbest(k,i,j)]=  max([temp(2:end)-temp(1:end-1)]);
                    %max(squeeze(mean(rAll(j).(S{1}),3)));

                    r_best(k,i,jj)=mean(rAll_val(j).(S{1}));
                else
                    Data(k,i,jj,:)= 0/0*squeeze(mean(rAll(j).(S{1}),3));
                    lbest(k,i,jj)= 0/0;
                    
                    r_best(k,i,jj)=0/0*mean(rAll_val(j).(S{1}));



                end
            end
        

        end
            x= squeeze(r_best(k,i,:));
            %z_List(k,i,:)= abs((x-mean(x))/std(x))>2.5%1.96;

           
    end
 

    nexttile
    hold on
    set(gca,'ColorOrderIndex',1)
    for i=1:6

        plot(squeeze(nanmean(Data(k,i,:,:),3)))
    end
    ylim([-0.005 0.04])


end

%find(reshape(mean(z_List)>0,1,150))
for k=1:3
    nexttile

    temp=squeeze(nanmean(r_best(k,:,:),3))

    temp=[nanmean(reshape(r_best(k,:,:),1,6*28)),temp]


    templ(k,:)=temp
    b=bar(temp)


  
% Define custom colors (RGB values)
ax=gca;
colors = cat(1,[0.5,0.5,0.5],ax.ColorOrder(1:6,:));



% Apply colors to each bar
b.FaceColor = 'flat';
b.CData = colors;
ylim([0 0.04])

end
if false
 nexttile
b=bar(templ(3,:))
b.FaceColor = 'flat';
b.CData = repmat([0.8,0.8,0.8],7,1);


hold on 

temp=templ(1,:)+templ(2,:)
b=bar(temp)



% Define custom colors (RGB values)
ax=gca;
colors = cat(1,[0.5,0.5,0.5],ax.ColorOrder(1:6,:));



% Apply colors to each bar
b.FaceColor = 'flat';
b.CData = colors;
b.BarWidth= 0.5
%ylim([0 0.008])
end

%%
%nexttile 
%temp=reshape((r_best(1,:,:)+r_best(2,:,:))./r_best(3,:,:),1,6*24)

%temp=temp(abs(temp)<4)
median(temp(~isnan(temp)))
nanmean(temp)










%% comparing the distrubution 

    A=reshape(r_best(1,:,:),1,6*28)
    B=reshape(r_best(2,:,:),1,6*28)
    C=reshape(r_best(3,:,:),1,6*28)

A_2=squeeze(r_best(1,:,:));
A_2_Mean=squeeze(nanmean(r_best(1,:,:),2));

B_2=squeeze(r_best(2,:,:));
B_2_Mean=squeeze(nanmean(r_best(2,:,:),2));

C_2=squeeze(r_best(3,:,:));
C_2_Mean=squeeze(nanmean(r_best(3,:,:),2));




nexttile

vp=violinplot([A_2_Mean,A_2.'])
for i=1:7
vp(i).FaceColor=colors(i,:)
end
hold on 
ylim([-0.2,0.4])
yline(0)
hold on 
plot(mean([A_2_Mean,A_2.'],1),Marker="_",LineStyle="none",MarkerSize=12,Color=[0,0,0])
nexttile
vp=violinplot([B_2_Mean,B_2.'])
for i=1:7
vp(i).FaceColor=colors(i,:)
end
hold on 
ylim([-0.2,0.4])
yline(0)
hold on 
plot(mean([B_2_Mean,B_2.'],1),Marker="_",LineStyle="none",MarkerSize=12,Color=[0,0,0])
nexttile

vp=violinplot([C_2_Mean,C_2.'])
for i=1:7
vp(i).FaceColor=colors(i,:)
end
hold on 
plot(mean([C_2_Mean,C_2.'],1),Marker="_",LineStyle="none",MarkerSize=12,Color=[0,0,0])

hold on 
ylim([-0.2,0.4])
yline(0)
saveas(fig,'Figure_old_audio_vs_phonems.pdf')
%test Indeviual stoires 

[h,pmean(1),ci,stats]=ttest(A_2_Mean,0,'Tail','right')
tstat(1)=stats.tstat
[h,pmean(2),ci,stats]=ttest(B_2_Mean,0,'Tail','right')
tstat(2)=stats.tstat
[h,pmean(3),ci,stats]=ttest(C_2_Mean,0,'Tail','right')
tstat(3)=stats.tstat


%test Indeviual stoires 
for i =1:6
[h,pA(i),~,stats]=ttest(A_2(i,:),0,'Tail','right')
tsA(i)=stats.tstat
[h,pB(i),~,stats]=ttest(B_2(i,:),0,'Tail','right')
tsB(i)=stats.tstat
[h,pC(i),~,stats]=ttest(C_2(i,:),0,'Tail','right')
tsC(i)=stats.tstat
end



%% compair models 
[h,pcomp(1),ci,stats]=ttest(A_2_Mean,B_2_Mean)
tstat2(1)=stats.tstat
[h,pcomp(2),ci,stats]=ttest(A_2_Mean,C_2_Mean)
tstat2(2)=stats.tstat
[h,pcomp(3),ci,stats]=ttest(B_2_Mean,C_2_Mean)
tstat2(3)=stats.tstat









%%
