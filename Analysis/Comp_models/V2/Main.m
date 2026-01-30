% comupute time for the rasw data was 7.5 hours
clear all
close all

title={'non-categorical(audio)','categorical','categoical(phonem)','categoical(auditory)','non'}

% pathl={'..\..\..\Data\model\kdmrtf_modelsV10\Model_V11_C_III_32\',...
%     '..\..\..\Data\model\kdmrtf_modelsV10\Model_V11_C_III_32_rest\'};
%pathl={'..\..\..\Data\model\kdmrtf_modelsV10\Model_V11_C_III_32\'};
% 
% 
% pathl={'..\..\..\Data\model\kdmrtf_modelsV10\Model_V11_C_III\',...
%     '..\..\..\Data\model\kdmrtf_modelsV10\Model_V11_C_III_rest\'};

pathl={'..\..\..\Data\model\kdmrtf_modelsV10\Model_V11_F\'}

%pathl={'..\..\..\Data\model\kdmrtf_modelsV10\Model_V11_C_III\'};


CN=5;

 All=zeros(1,6,1,100);

for story=1:6
    size(story,2)

   
    sub_off=0;
    for path= pathl

        files=dir(path{1});

        files= files([files.isdir]);
        files= files(contains({files.name},"Model"));
        cn=0;
        for f={files.name}
            cn=cn+1;
            load([path{1} f{1} '\rAll_val.mat'])
          
            SN=fieldnames(rAll_val)
            for S =SN(story).'
               
                for sub =1:size(rAll_val,2)
                    x=squeeze(mean(rAll_val(sub).(S{1}),2));
                    All(cn,story,sub+sub_off,:)=x;
                end
            end

        end
        sub_off=sub_off+size(rAll_val,2);
    end
    %All=All(:,:,1:6,:)

   for cn= 1:CN
        L(cn,story,:)=squeeze(var(All(cn,story,:,:),0,4))
    end

end
%% reject bad subjects and stories

if true
    figure

    index_S=1:size(L,3)

    index=logical(ones(1,6*size(L,3)))
    for j=1:10

        temp=reshape(L(5,:,index_S),1,1*6*size(index_S,2))
        index=logical(ones(1,6*size(index_S,2)))

        for i=1:100
            temp2=temp-mean(temp(index));
            st=std(temp2(index));
            index=abs(temp2/st)<4;
        end
        index_S=index_S(sum(reshape(index,6,size(index_S,2)),1)>3);
    end

    N=sum(reshape(index,6,size(index_S,2)),2)
    hist(temp(index))
    disp("subjects rejected = " + num2str(size(L,3)- size(index_S,2)))
    disp("rejected stories = " + num2str(100-100*(sum(index)/size(temp,2))) +" %")
end
% plot
All=All(:,:,index_S,:);
index=~reshape(index,6,size(index_S,2));
for i =1:size(index,1)
    for j=1:size(index,2)
        if index(i,j)
            All(:,i,j,:)= nan*ones(size(All,1),size(All,4));
        end
    end
end

for story=1:6
storyl=story;
    %%
    figure
    t=tiledlayout(round((CN+1)),1,TileSpacing='none')

    for cn= 1:CN
        nexttile(t)
        hold on
        xline(0,HandleVisibility="off");

        tempd=squeeze(nanmean(nanmean(All(cn,storyl,:,:),3),2));

        ax=gca;
        x=ax.ColorOrder;

        histogram(tempd(2:end),FaceColor=x(mod(cn-1,7)+1,:),NumBins=10)


        xline(mean(tempd(2:end)),Color=0.5*x(mod(cn-1,7)+1,:),LineWidth=3,LineStyle=":");
        xline(tempd(1),LineWidth=3,LineStyle=":");


        xlim([-2,10.5]*1e-3)
        % l=legend({title{cn},...
        %         ['mean=' num2str(round(mean(tempd(2:end)*1e3),2)) 'e-3'],...
        %         ['val=' num2str(round(mean(tempd(1)*1e3),2)) 'e-3'] ...
        %         });
        %  l.Location="northwest"
        yticks([]);
        xlabel('mean correlation coefficent')
    end

end
% hold on
figure
hold on
for i=1:6
    plot(squeeze(L(5,i,:)))

end



%%
figure
tiledlayout(3,1,"TileSpacing","none")
for t=[1,2]
    nexttile
    hold on
    yline(0)
    ii=0
    %xline(ii+0.5,HandleVisibility="off")
    ic=0;
    for cn= 1:CN
        y = [];
        x =[];
        errors=[];
        ic=ic+1;

        for i=[7,1:6]



            if i==7
                iis=1;
                tempd=squeeze(mean(mean(All(cn,:,:,:),3),2));
                p(cn)=mean(tempd>tempd(1));
                disp(['p_' num2str(cn) '=' , num2str(p(cn))])

            else
                tempd=squeeze(mean(mean(All(cn,i,:,:),3),2));
                iis=i+1;
            end
            x(iis)=cn;
            y(iis)= tempd(1)-mean(tempd(2:100));
            errors(iis)=std(tempd(2:100));

        end
        % Sample data


        % Create error bar plot
        for i=7:-1:1
            if i==1
                ct='r'
                if t==1

                    text(cn,1*y(i)+0.5*errors(i)+0.0002,...
                        ['p=' num2str(round(p(cn),4))],'HorizontalAlignment','center')
                else
                    text(cn,1*y(i)/errors(i)+0.4,...
                        ['p=' num2str(round(p(cn),4))],'HorizontalAlignment','center')

                end
            else
                ct=[0.65 0.65 0.65]
            end
            if t==1
                errorbar(x(i), y(i), errors(i), 'o', 'MarkerSize', 8, 'CapSize', 10,Color=ct);
                ylabel('addition_corrleation');
            else
                plot(x(i), y(i)/errors(i), '.', 'MarkerSize', 18, Color=ct);
            end
            ylabel('zscore of the addition_corrleation');
        end


        xticks(1e3*[0.25,0.5,1,2,4])


       save('index_S','index_S');
       save('index','index');
        grid off;

        ii=ii+7;

    end
end

%