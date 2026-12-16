


% olde mTRF
clear all
close all

fig3=figure
Data=[];
lbest=[];
tiledlayout(1,3,"TileSpacing","compact")


fig2=figure
fig=figure
Data=[];
lbest=[];
tiledlayout(1,3,"TileSpacing","none")



nexttile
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
 




end



    temp3=squeeze(nanmean(r_best(3,:,:),3))
    temp3=[mean(temp3),temp3];

    temp1=squeeze(nanmean(r_best(1,:,:),3))
    temp1=[mean(temp1),temp1];

    temp2=squeeze(nanmean(r_best(2,:,:),3))
    temp2=[mean(temp2),temp2];
%nexttile
b=bar(temp3)
b.FaceColor = 'flat';
b.CData = repmat([0.8,0.8,0.8],7,1);



hold on 

temp=[temp2;temp1]
ratio(1)=(temp1(1)+temp2(1))/temp3(1)
b=bar(temp.',"stacked")
ax=gca;
colors = cat(1,[0.5,0.5,0.5],ax.ColorOrder(1:6,:));
% Apply colors to each bar
for ib=1:2
    bt=b(ib)
    bt.FaceColor = 'flat';
    bt.CData = colors;
    bt.BarWidth= 0.5
end
ylim([0 0.06])




figure(fig3)
%%

  temp1=squeeze(nanmean(r_best(1,:,:),2))
   temp2=squeeze(nanmean(r_best(2,:,:),2))
    temp3=squeeze(nanmean(r_best(3,:,:),2))

nexttile
    hist(temp3-temp2-temp1)

figure(fig)

  data_old=(temp3-temp2-temp1)/mean(temp3)
  
   data_oldl(1,:)=data_old
   for i=1:6
      temp1=squeeze(nanmean(r_best(1,i,:),2))
       temp2=squeeze(nanmean(r_best(2,i,:),2))
        temp3=squeeze(nanmean(r_best(3,i,:),2))

        data_oldl(1+i,:)=(temp3-temp2-temp1)/mean(temp3)
   end

figure(fig2)
hold on
yline(0)
for i=1:7
vp=violinplot(3*i,data_oldl(i,:))
vp.FaceColor=colors(i,:)
[~,pall(1,i),~,stats]=ttest(data_oldl(i,:))
statsall(1,i)=stats.tstat;
plot(3*i,mean(data_oldl(i,:)),"Marker","_")

end

figure(fig)
%% optimized mTRF 



Data=[];
lbest=[];
x=zeros(1,28*6)
index=logical(reshape(x,6,28))



for k=1:3




path=['..\..\Data\model\new_mtrf_v2\Speaker_modelV2\No_speaker_model\' ...
    'No_speaker_model_fixed_chan_' num2str(k)]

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



%%
nexttile

    temp3=squeeze(nanmean(Data(3,:,:),3))
    temp3=[mean(temp3),temp3];

    temp1=squeeze(nanmean(Data(1,:,:),3))
    temp1=[mean(temp1),temp1];


    temp2=squeeze(nanmean(Data(2,:,:),3))
    temp2=[mean(temp2),temp2];
%nexttile
b=bar(temp3)
b.FaceColor = 'flat';
b.CData = repmat([0.8,0.8,0.8],7,1);




hold on 

temp=[temp2;temp1]
ratio(2)=(temp1(1)+temp2(1))/temp3(1)
b=bar(temp.',"stacked")
ax=gca;
colors = cat(1,[0.5,0.5,0.5],ax.ColorOrder(1:6,:));
% Apply colors to each bar
for ib=1:2
    bt=b(ib)
    bt.FaceColor = 'flat';
    bt.CData = colors;
    bt.BarWidth= 0.5
end
ylim([0 0.06])





  temp1=squeeze(nanmean(Data(1,:,:),2))
   temp2=squeeze(nanmean(Data(2,:,:),2))
    temp3=squeeze(nanmean(Data(3,:,:),2))
figure(fig3)
    nexttile
    hist(temp3-temp2-temp1)
figure(fig)
  [~,pB,~]=ttest( temp3-temp2-temp1)

  Data_ICA=(temp3-temp2-temp1)/mean(temp3)


   Data_ICAl(1,:)=Data_ICA
   for i=1:6
  temp1=squeeze(nanmean(Data(1,i,:),2))
   temp2=squeeze(nanmean(Data(2,i,:),2))
    temp3=squeeze(nanmean(Data(3,i,:),2))


        Data_ICAl(1+i,:)=(temp3-temp2-temp1)/mean(temp3)
   end



figure(fig2)
hold on
yline(0)
for i=1:7
vp=violinplot(3*i+1,Data_ICAl(i,:))
vp.FaceColor=colors(i,:)
[~,pall(2,i),~,stats]=ttest(Data_ICAl(i,:))
statsall(2,i)=stats.tstat;

plot(3*i+1,mean(Data_ICAl(i,:)),"Marker","_")


end
figure(fig)



Data=[];
lbest=[];
x=zeros(1,28*6)
index=logical(reshape(x,6,28))



for k=1:3
path=['..\..\Data\model\new_mtrf_v2\Speaker_modelV2\No_speaker_model_eval_eeg\No_speaker_model_eval_eeg_fixed_chan_' num2str(k)]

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



%%
nexttile

    temp3=squeeze(nanmean(Data(3,:,:),3))
    temp3=[mean(temp3),temp3];

    temp1=squeeze(nanmean(Data(1,:,:),3))
    temp1=[mean(temp1),temp1];


    temp2=squeeze(nanmean(Data(2,:,:),3))
    temp2=[mean(temp2),temp2];
%nexttile
b=bar(temp3)
b.FaceColor = 'flat';
b.CData = repmat([0.8,0.8,0.8],7,1);


figure(fig)

hold on 

temp=[temp2;temp1]
ratio(3)=(temp1(1)+temp2(1))/temp3(1)
b=bar(temp.',"stacked")
ax=gca;
colors = cat(1,[0.5,0.5,0.5],ax.ColorOrder(1:6,:));
% Apply colors to each bar
for ib=1:2
    bt=b(ib)
    bt.FaceColor = 'flat';
    bt.CData = colors;
    bt.BarWidth= 0.5
end
ylim([0 0.06])


(temp1(1)+temp2(1))/temp3(1)



  temp1=squeeze(nanmean(Data(1,:,:),2))
   temp2=squeeze(nanmean(Data(2,:,:),2))
    temp3=squeeze(nanmean(Data(3,:,:),2))
figure(fig3)
    nexttile
    hist(temp3-temp2-temp1)
figure(fig)
  [~,pB,~]=ttest( temp3-temp2-temp1)

  Data_EEG=(temp3-temp2-temp1)/mean(temp3)



 Data_EEGl(1,:)=Data_EEG
   for i=1:6
  temp1=squeeze(nanmean(Data(1,i,:),2))
   temp2=squeeze(nanmean(Data(2,i,:),2))
    temp3=squeeze(nanmean(Data(3,i,:),2))


       Data_EEGl(1+i,:)=(temp3-temp2-temp1)/mean(temp3)
   end




figure(fig2)
hold on
yline(0)
for i=1:7
vp=violinplot(3*i+2,Data_EEGl(i,:))
vp.FaceColor=colors(i,:)
[~,pall(3,i),~,stats]=ttest(Data_EEGl(i,:))
statsall(3,i)=stats.tstat;
plot(3*i+2,mean(Data_EEGl(i,:)),"Marker","_")

end
figure(fig)


[h,p,~,stats]=ttest(Data_ICA,Data_EEG)

  saveas(fig,'Figure_raw.pdf')