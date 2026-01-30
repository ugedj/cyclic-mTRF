

clear all
path_in='..\..\Data\EEG\CND';
path_out='..\..\Data\EEG\CND_ICA_merg';




files=dir(path_in)
files=files(contains({files.name},'.mat'))

for f = files.'
    load([path_in '\' f.name] )
    temp_a=[]
    for i =1:size(neural.data,2)
        temp=neural.data{:,i}- movmean(neural.data{:,i},5*neural.fs);
        temp_a=cat(1,temp_a,temp);
    end

try
  
    temp=neural.data{:,i}- movmean(neural.data{:,i},5*neural.fs);

    [weights,sphere,meanvar,bias,signs,lrates,data,y] = runica(double(temp_a.'),'bias','off');
    % neuralt.data = data.';
    neural.weights=weights;
    neural.sphere=sphere;
    neural.meanvar=meanvar;
    neural.bias=bias;
    neural.signs=signs;
    neural.y=y;
    neural.lrates=lrates
    rmfield(neural,'data')
    save([path_out '\' f.name],"neural")
catch
    x=1
end


end