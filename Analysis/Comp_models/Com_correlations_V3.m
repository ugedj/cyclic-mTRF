
%% Corrlation base moel comparison
% This script compares two models by analyzing how the strength of
% their correlation between predictions and observed data differs.
% KD 16.07.2025

clc
clear all
close all

P={};
fig=figure('Renderer', 'painters', 'Units', 'centimeters', 'Position', [1 1 24 10]) % 17.6 cm width and 15 cm height
hold on
tiledlayout(1,3,"TileSpacing","tight","Padding","tight")

sn_L={'test'}%{'Comp_artifacts.m','Comp_fs.m',Comp_k_f,Comp_k_f_sanity_check}

%% loading the data

for sn =sn_L
    clear clors_index_scale
    run (['settings_V3\' sn{1}])
    try
        clors_index_scale(1)
    catch
        clors_index_scale=ones(1,size(clors_index,2))
    end
    N=size(Model_L.',2)
    i_M=0;
    for M=Model_L.'
        i_M=i_M+1;
        clear R_A R_B accp
        R_A=load(['..\..\Results\Models\' M{1} '\rAll_val.mat']).rAll_val;
        R_B=load(['..\..\Results\Models\' M{1} '\rAll.mat']).rAll;
        model=load(['..\..\Results\Models\' M{1} '\modelAll.mat']).modelAll;
        try
        accp=load(['..\..\Results\Models\' M{1} '\accepted.mat']).accepted;
        catch

        end
        data_all.(M{1})=[];
        data_all_B.(M{1})=[];
        data_all_accp.(M{1})=[];
         data_all_n_c.(M{1})=[];
        i=0;
        for story = fieldnames(R_A).'
            i=i+1;
            j=0;
            data_A=[];
            data_B=[];
            data_accp=[];
            n_c=[];
            for ID=1:size(R_A,2)
                if size([R_A(ID).(story{1}) ],1)==1
                    j=j+1;
                    if~(size(R_A(ID).(story{1}),3)>1)
                        data_A(j)=R_A(ID).(story{1});
                        data_B(j)=R_B(ID).(story{1});
                    else           
                      data_A(j)=mean(R_A(ID).(story{1})(1,1,:));
                      data_B(j)=mean(R_B(ID).(story{1})(1,1,:));
                    end
                    try
                        n_c(j)=model(ID).(story{1}).n_c;
                    catch
                        n_c(j)=-1
                    end
                    try
                    data_accp(j)=accp(ID).(story{1});
                    catch
                        data_accp(j)=-1;
                    end
                end
            end
            [~,p_A]=ttest(data_A);
            M_A(i,i_M)=mean(data_A)
            M_B(i,i_M)=mean(data_B)
            N_c_mean(i,i_M)= mean(n_c)
            P_A(i,i_M)=p_A
            P_S(i+(i_M-1)*6)={ ['p=',num2str(round(P_A(i,i_M),3))]}
            P_M((i-1)*N+i_M)={ ['p=',num2str(round(P_A(i,i_M),3))]}
            data_all.(M{1})=cat(2,data_all.(M{1}),data_A);
            data_all_B.(M{1})=cat(2,data_all_B.(M{1}),data_B);
            data_all_accp.(M{1})=cat(2,data_all_accp.(M{1}),data_accp);
            data_all_n_c.(M{1})=cat(2,data_all_n_c.(M{1}),n_c);
        end
        Mean(i_M)=mean(data_all.(M{1}));
        Mean_B(i_M)=mean(data_all_B.(M{1}));
        Mean_accp(i_M)=mean(data_all_accp.(M{1}));
        Mean_n_c(i_M)=mean(data_all_n_c.(M{1}));
        [~,Mean_p(i_M)]=ttest(data_all.(M{1}));
        P_a(i_M)={ ['p=',num2str(round(Mean_p(i_M),3))]};
    end


    t_a=nexttile
    hold on
    ax = gca;
    ylim([-0.06,0.08])
    B_gray=bar(Mean_B,'HandleVisibility','off','FaceColor',[0.8,0.8,0.8],'BarWidth',0.85,'EdgeColor','none');

    b=bar(diag(Mean,0),'stacked','FaceColor','flat')
  
    
    for i=1:N

        b(i).CData=clors_index_scale.'.*ax.ColorOrder(clors_index,:);
        b(i).CData(1,:)=clors_index_scale(i)*ax.ColorOrder(clors_index(i),:);
        if Mean_accp(i)>0
            text(t_a,i,0.04,num2str(round(Mean_accp(i),3)),'HorizontalAlignment','center')
        end

        if Mean_n_c(i)>0
            text(t_a,i,0.05,num2str(round(Mean_n_c(i),3)),'HorizontalAlignment','center')
        end
        if Mean_p(i)<0.1
            if Mean_p(i)<0.05
                text(t_a,i,max( Mean(i),0) +0.005 ,'*','HorizontalAlignment','center','FontSize',15)
            else
                text(t_a,i,max( Mean(i),0) +0.005 ,'(.)','HorizontalAlignment','center','FontSize',8)
            end
        else
            text(t_a,i,max( Mean(i),0) +0.005 ,'(ns)','HorizontalAlignment','center','FontSize',8)
        end


    end
    l=legend(Txt,Location="southwest",Direction="normal")
   
    xticks(1:N)
    xticklabels(P_a)

    xtickangle(90)
    xlim([0.5,N+0.5])




    %plot model
    t_m=nexttile
    hold on
    ylim([-0.06,0.08])
    xlim([0.5,N+0.5])
    B_gray=bar(M_B.','HandleVisibility','off','FaceColor',[0.8,0.8,0.8],'BarWidth',0.85,'EdgeColor','none');


    set(gca,'ColorOrderIndex',1)
    %b=bar(M_A.','BarWidth',0.65)

    set(gca,'ColorOrderIndex',1)
    b=bar(M_A.','BarWidth',0.65,'FaceColor','flat')


    for i =1:6
        b(i).CData=clors_index_scale.'.*ax.ColorOrder(clors_index,:);
    end


    for i=1:N
        for j = 1:size(fieldnames(R_A).',2)
            xline(t_m,i+0.5,HandleVisibility="off")
            text(i,0.06,['Model ' num2str(i)],'HorizontalAlignment','center','FontSize',8)
            if P_A(j,i)<0.1
                if P_A(j,i)<0.05
                    text(t_m,i+N/(N+1)*((j-(6+1)/2)/6),max(M_A(j,i),0)+0.005 ,'*','HorizontalAlignment','center','FontSize',15)
                else
                    text(t_m,i+N/(N+1)*((j-(6+1)/2)/6),max(M_A(j,i),0)+0.005 ,'(.)','HorizontalAlignment','center','FontSize',8)
                end
            else
                text(t_m,i+6/(6+1)*((j-(6+1)/2)/6),max(M_A(j,i),0)+0.005 ,'(ns)','HorizontalAlignment','center','FontSize',8)
            end
            ticks(i+(j-1)*N)=i+6/(6+1)*((j-(6+1)/2)/6);

        end
    end
    [ticks,index]=sort(ticks);
    P_M=P_M(index);
    xticks(ticks.')
    xticklabels(P_M)
    yticklabels({})
    xtickangle(90)
    title(Title,"FontSize",20)


    % plot storeies
    t= nexttile
    hold on
    ylim([-0.06,0.08])
    xlim([0.5,6+0.5])
    B_gray=bar(M_B,'HandleVisibility','off','FaceColor',[0.8,0.8,0.8],'BarWidth',0.85,'EdgeColor','none');


    set(gca,'ColorOrderIndex',1)
    b=bar(M_A,'BarWidth',0.65)

    for i=1:N
        b(i).FaceColor=clors_index_scale(i)*ax.ColorOrder(clors_index(i),:);
    end
    for i_M=1:N
        for i = 1:size(fieldnames(R_A).',2)
            xline(t,i+0.5,HandleVisibility="off")
            text(i,0.06,stories{i},'HorizontalAlignment','center','FontSize',8)
            if P_A(i,i_M)<0.1
                if P_A(i,i_M)<0.05
                    text(t,i+N/(N+1.5)*((i_M-(N+1)/2)/N),max(M_A(i,i_M),0)+0.005 ,'*','HorizontalAlignment','center','FontSize',15)
                else
                    text(t,i+N/(N+1.5)*((i_M-(N+1)/2)/N),max(M_A(i,i_M),0)+0.005 ,'(.)','HorizontalAlignment','center','FontSize',8)
                end
            else
                text(t,i+N/(N+1.5)*((i_M-(N+1)/2)/N),max(M_A(i,i_M),0)+0.005 ,'(ns)','HorizontalAlignment','center','FontSize',8)
            end
            ticks(i+(i_M-1)*6)=i+N/(N+1.5)*((i_M-(N+1)/2)/N);

        end
    end

    [ticks,index]=sort(ticks);
    P_S=P_S(index);
    xticks(ticks.')
    xticklabels(P_S)
    yticklabels({})
    xtickangle(90)
    %
    saveas(fig,'plot.png')
   
end


