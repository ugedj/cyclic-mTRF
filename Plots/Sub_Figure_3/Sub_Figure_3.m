clear all
%close all
fig=figure
Data=[];
lbest=[];
tiledlayout(3,3,"TileSpacing","compact")

%updated 

 x=zeros(1,28*6)
  
index=logical(reshape(x,6,28))



ki=[2,1,3 ]
for k=[1,2,3]

path=['..\..\Data\model\new_mtrf_v2\Speaker_modelV2\No_speaker_model_eval_eeg\No_speaker_model_eval_eeg_fixed_chan_'... 
 num2str(ki(k))]


            load([path '\rAll.mat'])
            load([path '\lamda_model.mat'])

i=0

 for S=fieldnames(rAll).'
     i=i+1
     L(k,i,:)= mean(lamda_model.(S{1}),2)
 end


    i=0

    for S=fieldnames(rAll).'
        i=i+1
        jj=0;
        for j= 1:28
            jj=jj+1;
            try
                Data(k,i,j,:)= rAll(j).(S{1}).(S{1})
            catch
                if index(i,jj)==0
                    temp=squeeze(mean(rAll(j).(S{1}),2));
                    Data(k,i,jj,:)= temp(1)-mean(temp(2:end));
                    Data_hist(k,i,jj,:)=temp;

                else
                    Data(k,i,jj,:)= 0/0*(temp(1)-mean(temp(2:end)));

                    Data_hist(k,i,jj,:)=0/0*temp;
                end
            end
            

            
        end
       
    end
         
    temp=squeeze(mean(nanmean(Data_hist(k,:,:,:),3),2))
       
     z= (temp(1)-mean(temp(2:end)))/std(temp(1:end))

     z_list(k,1)=z

     p(k,1)=1 - normcdf(z)
      zl(k,1)=z
    for i=1:6
     temp=squeeze(nanmean(Data_hist(k,i,:,:),3))
       
     z= (temp(1)-mean(temp(2:end)))/std(temp(1:end))
 z_list(k,1+i)=z
     p(k,i+1)=1 - normcdf(z)
      zl(k,i+1)=z
    end
end


% plot histgramms
for k=1:3
    nexttile;

    hold on 

    xline(0)
    temp=squeeze(nanmean(reshape(Data_hist(k,:,:,:),1,6*28,100)));

    hist(temp(2:end));
    xline(temp(1));
    xline(mean(temp(2:end)));
    xlim([-0.02,0.04]);
mean(temp(2:end))/temp(1)
    ylim([0 35])

    mean(temp>=temp(1))
end

% plot bars
for k=1:3

    nexttile
    temp=squeeze(nanmean(Data(k,:,:),3))
    temp=[nanmean(reshape(Data(k,:,:),1,6*28)),temp]

    b= bar(temp)
    ax=gca;
    colors = cat(1,[0.5,0.5,0.5],ax.ColorOrder(1:6,:));
    % Apply colors to each bar
    b.FaceColor = 'flat';
    b.CData = colors;
   ylim([-0.005 0.04]),

end

%plot lamdas 

% for k=1:3
% 
%     nexttile
%     hold on
%     set(gca,'ColorOrderIndex',1)
%     for i=1:6
% 
%         plot(squeeze(L(k,i,:)),LineStyle=":")
%     end
% 
% end


    temp3=squeeze(nanmean(Data(3,:,:),3))
    temp3=[nanmean(reshape(Data(3,:,:),1,6*28)),temp3]

    temp1=squeeze(nanmean(Data(1,:,:),3))
    temp1=[nanmean(reshape(Data(1,:,:),1,6*28)),temp1]
    temp2=squeeze(nanmean(Data(2,:,:),3))
    temp2=[nanmean(reshape(Data(2,:,:),1,6*28)),temp2]



%% violin plots
A_2=squeeze(Data(1,:,:));
A_2_Mean=squeeze(nanmean(Data(1,:,:),2));

B_2=squeeze(Data(2,:,:));
B_2_Mean=squeeze(nanmean(Data(2,:,:),2));

C_2=squeeze(Data(3,:,:));
C_2_Mean=squeeze(nanmean(Data(3,:,:),2));
nexttile

vp=violinplot([A_2_Mean,A_2.'])
for i=1:7
vp(i).FaceColor=colors(i,:)

end
hold on 
ylim([-0.2,0.4])
yline(0)
hold on 
plot(mean([A_2_Mean,A_2.'],1),Marker="_",LineStyle="none",MarkerSize=12,Color=[0,0,0]')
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
ylim([-0.2,0.4])
yline(0)

hold on 
plot(mean([C_2_Mean,C_2.'],1),Marker="_",LineStyle="none",MarkerSize=12,Color=[0,0,0])



saveas(fig,'Figure_raw.pdf')