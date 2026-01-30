


path_in='..\..\Data\EEG\CND_512';
path_out='..\..\Data\EEG\CND_128';

fout=128


files=dir(path_in)
files=fiels(contains({files.name},'.mat'))

for f = files.'
    load([path_in '\' f.name] )

    for i =1:size(neural.data,2)
        try
        neural.data{i} = downsample(neural.data{i},neural.fs/fout);
        catch
            x=1
        end
    end
    neural.fs=fout
    save([path_out '\' f.name],"neural")
end