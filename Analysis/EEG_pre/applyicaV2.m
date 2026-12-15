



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
if size(files,1)==0

temp_path=split(conf_model.path_in_CND,"%")
files=dir(temp_path{1});
for S = Sub
    s_f= sprintf('sub-%03d', S);
    
    index=cat(2,index,find(contains({files.name}, s_f)));

end
files=files(index);

end

%% runing ICA

for f = files.'
    try
    load([conf_model.path_in_CND '\' f.name] )
    catch
        S=str2num(f.name(end-2:end))
        s_f= sprintf('sub-%03d', S);
        load_path=sprintf(conf_model.path_in_CND,s_f)
        load_path=[load_path sprintf('/Sub%d.mat', S);]
          load(load_path)
    end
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
            neuraltt.data{:,i}=neural.data{:,i} %- movmean(neural.data{:,i},5*neural.fs);

     
            [~,sobs,temp,a,~]=kdpartition2([],neuraltt,1,i,{['S' num2str(i)]},conf_model);
            % rejecting artefacts
            temp=temp(sobs~=0,:);

     
            
            [weights,sphere,meanvar,bias,signs,lrates,data,y] = runica(double(temp.'),'bias','off');


            %% check 
                % unmix=weights*sphere;
                % resp=(unmix*double(temp.')).';
                % max(max(abs(resp.'-data)))

            temp_l{i}=double(temp.');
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
       if contains(conf_model.path_out_ICA,"%s")
          
           save_path= sprintf( conf_model.path_out_ICA,s_f);
           mkdir(save_path);
             save_path=[save_path sprintf('/Sub%d.mat', S);];
           save(save_path,"neural")
       else
           save([conf_model.path_out_ICA '\' f.name],"neural")
       end
       clear neural
    if ~isfield(conf_model,'merge_stories')
        conf_model.merge_stories=false
    end
    if conf_model.merge_stories
        
            neural_temp=struct();
            for i =conf_model.merge_stories_list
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

            for i =conf_model.merge_stories_list
                temp=cat(2, temp_l{conf_model.merge_stories_def.(['SM' num2str(i)])});
    
                [weights,sphere,meanvar,bias,signs,lrates,data,y] = runica(temp,'bias','off');
    
                temp_l{i}=double(temp.');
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
            end

          for i =conf_model.merge_stories_list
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
save([conf_model.path_out_ICA_merg '\' f.name],"neural")
    end

    
end