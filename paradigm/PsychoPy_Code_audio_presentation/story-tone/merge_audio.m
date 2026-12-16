clear all

f=dir()
f=f([f.isdir].')

if size(f,1)<4
f=dir()
f=f(contains({f.name}, '.zip'))
for fs=f.'
unzip(fs.name)

end
end
f=dir()
f=f([f.isdir].')


fs=f(contains({f.name},"story"))
ft=f(contains({f.name},"trigger"))



%% load trigger
[trigger,~]=audioread(fullfile(ft.folder,ft.name,[ft.name,'.wav']));
trigger=cat(1,trigger,zeros(1000000,1));

%% reconstruct the sound files 
for i=1:size(fs,1)
    [story,fs_1]=audioread(fullfile(fs(i).folder,fs(i).name,[fs(i).name,'.wav']));
    save_name=fs(i).name(1:end-5);
    path=split(fs(i).folder,'\').';
    path=fullfile(path{1:end-1},save_name);
   audiowrite([path '.wav'],cat(2,story,trigger(1:size(story,1))),fs_1);

end


