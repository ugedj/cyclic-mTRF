



%% load settings
global ICA_settings_config
try

    run(['settings\' ICA_settings_config '.m'])
    if strcmp (ICA_settings_config ,'segmenting_default')
        disp(sprintf(['[' 8 'Warning]' 8 ': No custom trigger fixing specified. Proceeding with:' ...
            ' <strong>"[' 8 'trigger_fix_default.m]' 8 ...
            '"</strong>. Please create it if\n necessary. Analysis will'...
            ' proceed with the default settings,\n  which might not'...
            ' be appropriate for your data sets.']));

    end
catch
    disp(sprintf(['[' 8 'Warning]' 8 ': Could not locate <strong>"[' 8 ...
        ICA_settings_config '.m]' 8 ...
        '"</strong>. Please create it if\n necessary. Analysis will'...
        ' proceed with the default settings,\n  which might not'...
        ' be appropriate for your data sets.']));
        run('settings\ICA_settings_default.m');
end



%% selectring SUbjects to evaluate 

files=dir(conf_model.path_in_CND);
files=files(contains({files.name},'.mat'));
% limiteting to selected Subejcts 
index=[];
global Sub
for S = Sub
    temp=sprintf( 'Sub%d.mat', S);
    index=cat(2,index,find(contains({files.name}, temp)));

end
files=files(index);

%% runing ICA

for f = files.'
    load([conf_model.path_in_CND '\' f.name] )
    neural_temp=struct();
    for i =1:size(neural.data,2)
        try 

            %neural_temp(i).data = [];
            neural_temp(i).weights=[];
            neural_temp(i).sphere=[];
            neural_temp(i).meanvar=[];
            neural_temp(i).bias=[];
            neural_temp(i).signs=[];
            neural_temp(i).y=[];
            neural_temp(i).lrates=[];
            neural_temp(i).sobs=[];
        catch
            x=1
        end
    end
    for i =1:size(neural.data,2)
   
        
        try
            % The analysis ignores stories without valid EEG data.
            neuralt=struct();
            neuraltt=struct();
            neuraltt.data{:,i}=neural.data{:,i}- movmean(neural.data{:,i},5*neural.fs);

     
            [~,sobs,temp,a,~]=kdpartition2([],neuraltt,1,i,{['S' num2str(i)]},conf_model);
            % rejecting artefacts
            temp=temp(sobs~=0,:);

            %temp=temp(:,1:32);
            
            [weights,sphere,meanvar,bias,signs,lrates,data,y] = runica(double(temp.'),'bias','off');
           % neuralt.data = data.';
            neuralt.weights=weights;
            neuralt.sphere=sphere;
            neuralt.meanvar=meanvar;
            neuralt.bias=bias;
            neuralt.signs=signs;
            neuralt.y=y;
            neuralt.lrates=lrates;
            neuralt.sobs=sobs;
            neural_temp(i)=neuralt;
        catch
           % falls throught
        end
    end

    for i =1:size(neural.data,2)
        try
           % neural.data{i} = neural_temp(i).data;
            neural.weights{i}=neural_temp(i).weights;
            neural.sphere{i}=neural_temp(i).sphere;
            neural.meanvar{i}=neural_temp(i).meanvar;
            neural.bias{i}=neural_temp(i).bias;
            neural.signs{i}=neural_temp(i).signs;
            neural.y{i}=neural_temp(i).y;
            neural.lrates{i}=neural_temp(i).lrates;
        catch
            x=1
        end
    end
    clear neural_temp
    save([conf_model.path_out_ICA '\' f.name],"neural")
end