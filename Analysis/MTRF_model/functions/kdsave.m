function   kdsave(conf_model,accepted,rAll,rAll_val,modelAll,lamda_model)
%After training and validation, the program saves the completed model to a
% designated file. This allows you to reload and reuse the model later for
% prediction, analysis, or further refinement, without the need to retrain
% it from scratch.



%%plot 
    % draw the histogramms 
figure
f=fields(rAll);
x=max(round(sqrt(size(f))));
y=ceil(max(round(size(f)))/x);
tiledlayout(x,y)
clear alll
try
    for f=fields(rAll).'
        nexttile
        hold on
      
        for i= 1:size(rAll,2)
            alll(i,:)=mean(rAll(i).(f{1}).');
        end
        
        
        temp=mean(alll);
        
        hist(temp);
        
        xline(temp(1),'r');
        
          title([f{1} '    p= ' num2str(mean(temp>temp(1)))]);
    end
catch 
    % falls through if no pemeuation was used 
end
%% save

drawnow;

svpath=[conf_model.out_path_model conf_model.namm '\' conf_model.nammc];
mkdir(svpath)
save([svpath '\accepted'],'accepted')
save([svpath '\rAll'],'rAll')
save([svpath '\rAll_val'],'rAll_val') % on offerfitte R values
save([svpath '\modelAll'],'modelAll', '-v7.3')
save([svpath '\lamda_model'],'lamda_model')


end