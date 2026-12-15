clear all
%close all
fig=figure
Data=[];
lbest=[];
tiledlayout(2,4,"TileSpacing","none")



for k=1:4


    if k==1

        temp_path=['..\..\Data\old_mtrf_v2\' ...
            'Segmentaion\' ...
            'Segmentaion_partitiontype_standard']

    elseif k==2
              temp_path=['..\..\Data\old_mtrf_v2\' ...
            'Segmentaion\' ...
            'Segmentaion_partitiontype_multiwindow_denoise'] ;
    elseif k==3
        temp_path=['..\..\Data\old_mtrf_v2\' ...
            'ICA_SegmentaionV2\' ...
            'ICA_SegmentaionV2_partitiontype_standard'] ;
    else
        temp_path=['..\..\Data\old_mtrf_v2\' ...
            'ICA_SegmentaionV2\' ...
            'ICA_SegmentaionV2_partitiontype_multiwindow_denoise'] ;
    end




    load([temp_path...
        '\rAll.mat'])


    %rAll=rAll(1,1:25)
    i=0
    N=size(rAll,2)

    for S=fieldnames(rAll).'
        i=i+1
        jj=0;
        for j= 1:size(rAll,2)
            jj=jj+1;
            try
                Data(k,i,j,:)= rAll(j).(S{1}).(S{1})
            catch
           
                    temp=squeeze(mean(rAll(j).(S{1}),3))
                    Data(k,i,jj,:)= temp;


                   %[~,lbest(k,i,j)]=  max([temp(2:end)-temp(1:end-1)]);


                    [~,lbest(k,i,j)]=  max([temp(1:end)]);
                    %max(squeeze(mean(rAll(j).(S{1}),3)));
       
            end


        end
    end



    nexttile
    hold on
        xlim([0,35])
    set(gca,'ColorOrderIndex',1)
    for i=1:6
        y=squeeze(nanmean(Data(k,i,:,:),3))
        ysd=squeeze(nanstd(Data(k,i,:,:),1,3))/sqrt(N)
         plot(y)
          yl(i,:)=y 
         errorbar([1:34], y, ysd)
    end
 %plot(mean(yl),LineWidth=3)

        ylim([-0.005,0.03])

end
for k=1:4
    nexttile
    hold on
     set(gca,'ColorOrderIndex',7)
    hist(reshape(lbest(k,:,:),1,6*size(rAll,2)),[0:35])
    xlim([0,35])
    ylim([0,55])

title( ['mena=' num2str(nanmean(reshape(lbest(k,:,:),1,6*size(rAll,2)))) ...
        'std='  num2str(nanstd( reshape(lbest(k,:,:),1,6*size(rAll,2))))])



end

saveas(fig,'ICA_vs_EEG.pdf')



%%
% 



%% comparing the distrubution 

nanmean(reshape(lbest(1,:,:),1,6*N))
nanmean(reshape(lbest(2,:,:),1,6*N))

nanstd(reshape(lbest(1,:,:),1,6*N))
nanstd(reshape(lbest(2,:,:),1,6*N))
nanstd(reshape(lbest(3,:,:),1,6*N))


A=reshape(lbest(1,:,:),1,6*N)-nanmean(reshape(lbest(1,:,:),1,6*size(rAll,2)))
B=reshape(lbest(2,:,:),1,6*N)-nanmean(reshape(lbest(2,:,:),1,6*size(rAll,2)))
C=reshape(lbest(3,:,:),1,6*N)-nanmean(reshape(lbest(3,:,:),1,6*size(rAll,2)))
D=reshape(lbest(4,:,:),1,6*N)-nanmean(reshape(lbest(4,:,:),1,6*size(rAll,2)))

[~,pre(1),ks2statpre(1)]=kstest2(A,B)
[~,pre(2),ks2statpre(2)]=kstest2(C,D)

[~,pICA(1),ks2statpICA(1)]=kstest2(A,C)
[~,pICA(2),ks2statpICA(2)]=kstest2(B,D)


A=reshape(lbest(1,:,:),1,6*N)
B=reshape(lbest(2,:,:),1,6*N)
C=reshape(lbest(3,:,:),1,6*N)
D=reshape(lbest(4,:,:),1,6*N)


[~,pre(1),ks2statpre(1)]=kstest2(A,B)
[~,pre(2),ks2statpre(2)]=kstest2(C,D)

[~,pICA(1),ks2statpICA(1)]=kstest2(A,C)
[~,pICA(2),ks2statpICA(2)]=kstest2(B,D)



max(max(max(abs(Data(1,:,:,:)-Data(2,:,:,:)))))
saveas(fig,'Figure_raw.pdf')