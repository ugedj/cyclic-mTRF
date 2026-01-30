

clear all
run('settings\ICA_settings_V1.m')
path_in='..\..\Data\EEG\CND';
path_out='..\..\Data\EEG\CND_ICA_CN_32_new';

%path_out='..\..\Data\EEG\CND_ICA'%_CN_32';

try
    pool=parpool("Processes",6)   % suffer stories
catch
    delete(gcp('nocreate'))
    pool=parpool("Processes",6)
end

files=dir(path_in)
files=files(contains({files.name},'.mat'))

for f = files.'
    load([path_in '\' f.name] )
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

    parfor i =1:size(neural.data,2)
   
        
        try
            neuralt=struct();
            neuraltt=struct();
            neuraltt.data{:,i}=neural.data{:,i}- movmean(neural.data{:,i},5*neural.fs);

     
            [~,sobs,temp,a,~]=kdpartition2([],neuraltt,1,1,{['S' num2str(i)]},conf_model);
            temp=temp(sobs~=0,:);

            temp=temp(:,1:32);
            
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
            x=1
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

    save([path_out '\' f.name],"neural")
end