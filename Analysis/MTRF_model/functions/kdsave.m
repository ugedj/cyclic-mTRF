function   kdsave(conf_model,accepted,rAll,rAll_val,modelAll,lamda_model)
%After training and validation, the program saves the completed model to a
% designated file. This allows you to reload and reuse the model later for
% prediction, analysis, or further refinement, without the need to retrain
% it from scratch.



%%plot 
    % draw the histogramms 

svpath=[conf_model.out_path_model conf_model.namm '\' conf_model.nammc];
mkdir(svpath)


for i=1:size(modelAll,2)
    for f=fieldnames(modelAll(i)).'
        if isfield(modelAll(i).(f{1}),'r_t_chan')
            rAll_t_chan(i).(f{1})=modelAll(i).(f{1}).r_t_chan;
            modelAll(i).(f{1}).r_t_chan=0;
        end
    end
end
if isfield(modelAll(i).(f{1}),'r_t_chan')
    save([svpath '\rAll_t_chan'],'rAll_t_chan', '-v7.3')
end


for i=1:size(modelAll,2)
    for f=fieldnames(modelAll(i)).'
        if isfield(modelAll(i).(f{1}),'r_t')
            rAll_t(i).(f{1})=modelAll(i).(f{1}).r_t;
            modelAll(i).(f{1}).r_t=0;
        end
    end
end
if isfield(modelAll(i).(f{1}),'r_t')
    save([svpath '\rAll_t'],'rAll_t', '-v7.3')
end



for i=1:size(modelAll,2)
    for f=fieldnames(modelAll(i)).'
        if isfield(modelAll(i).(f{1}),'r_t_ICA')
            rAll_t_ICA(i).(f{1})=modelAll(i).(f{1}).r_t_ICA;
            modelAll(i).(f{1}).r_t_ICA=0;
        end
    end
end
if isfield(modelAll(i).(f{1}),'r_t_ICA')
    save([svpath '\rAll_t_ICA'],'rAll_t_ICA', '-v7.3')
end


for i=1:size(modelAll,2)
    for f=fieldnames(modelAll(i)).'
        if isfield(modelAll(i).(f{1}),'r_ICA')
            rAll_ICA(i).(f{1})=modelAll(i).(f{1}).r_ICA;
            modelAll(i).(f{1}).r_ICA=0;
        end
    end
end
if isfield(modelAll(i).(f{1}),'r_ICA')
    save([svpath '\rAll_ICA'],'rAll_ICA', '-v7.3')
end


save([svpath '\accepted'],'accepted')
save([svpath '\rAll'],'rAll')
save([svpath '\rAll_val'],'rAll_val') % on offerfitte R values
save([svpath '\modelAll'],'modelAll', '-v7.3')
save([svpath '\lamda_model'],'lamda_model')

fig=figure;
hold on


x=3;
y=2;
tiledlayout(x,y)
sgtitle(replace(conf_model.nammc ,"_", " "))
nexttile
yline(0)
ylim([-0.1,1.1])
hold on 
try 
plot(conf_model.perm_fixed_channel,'LineWidth', 3)
plot(conf_model.independent_channel,'LineWidth', 1)
catch
end

nexttile
try

    hold on
    for f=fields(rAll).'
        plot(mean(lamda_model.(f{1}),2))
    end
catch

end

nexttile
hold on 
clear alll
try
    ii=0;
    for f=fields(rAll).'
        ii=ii+1;
   
        hold on
     
        for i= 1:size(rAll,2)
            alll(i,:)=mean(rAll(i).(f{1}).');
        end
        temp(ii,:)=mean(alll);
        data(ii,:,:)=alll;
        % hist(temp);
        % xline(temp(1),'r');
        % title([f{1} '    p= ' num2str(mean(temp>temp(1)))]);
    end
    temp2=mean(temp,1);
    hist(temp2)
    xline(0)
    xline(temp2(1),'r');
    xline(mean(temp2(2:end)),'g');
    title([f{1} '    p= ' num2str(mean(temp>temp(1)))]);
catch 
    % falls through if no pemeuation was used 
end



temp=squeeze(data(:,:,1)-mean(data(:,:,2:end),3));
nexttile

violinplot(cat(2, mean(temp).', temp.'))
yline(0)



nexttile
hold on 
clear alll
try
    ii=0;
    for f=fields(rAll_ICA).'
        ii=ii+1;
   
        hold on
     
        for i= 1:size(rAll_ICA,2)
            alll(i,:)=mean(rAll_ICA(i).(f{1}).');
        end
        temp(ii,:)=mean(alll);
        data(ii,:,:)=alll;
        % hist(temp);
        % xline(temp(1),'r');
        % title([f{1} '    p= ' num2str(mean(temp>temp(1)))]);
    end
    temp2=mean(temp,1);
    hist(temp2)
    xline(0)
    xline(temp2(1),'r');
    xline(mean(temp2(2:end)),'g');
    title([f{1} '    p= ' num2str(mean(temp>temp(1)))]);
catch 
    % falls through if no pemeuation was used 
end



temp=squeeze(data(:,:,1)-mean(data(:,:,2:end),3));
nexttile

violinplot(cat(2, mean(temp).', temp.'))
yline(0)


exportgraphics(fig, [svpath '\summary.pdf'], 'ContentType', 'vector')
%% save

drawnow;
end