%% Convert the the OUtput of the 'Montreal_forced_aligner' into a matlb struct
%

clear all
clc
% lod
phone_map=readtable(['..\..\..\Data\auditory_phonetic_linguistic_feauturs\',....
                  'Montreal_forced_aligner\phon_mapping.txt']);

temp=dir('..\..\..\Data\auditory_phonetic_linguistic_feauturs\Montreal_forced_aligner');
temp=temp(find([temp.isdir]));
temp=temp(3:end)
phones.map=phone_map
phones.fs=100;
words.fs=100;



for story= {temp.name}
    phones.map=phone_map
    phones.fs=100;
    words.fs=100;
    path_var=fullfile(temp(1).folder,story)
    folder=dir(path_var{1})

    folder_temp=folder(find(contains({folder.name},'Grid.txt')))
    path_var=fullfile( folder_temp.folder, folder_temp.name)
    data=readtable(path_var)
    words_raw=data(find(contains(data.TierName,'words')),:);
    phones_raw=data(find(contains(data.TierName,'phones')),:);
    name=split(folder_temp.name,'.');
    name=name{1}

     folder_temp=folder(find(contains({folder.name},'phones_features.txt')))
    path_var=fullfile( folder_temp.folder, folder_temp.name)
    data=readtable(path_var)





ledger= [phone_map.Var1].';



    for i= 1:size(phones_raw,1)
            phones.event(i).type='phones' ;
            phones.event(i).latency= round(phones_raw(i,:).Start*phones.fs);
            phones.event(i).duration= round(phones_raw(i,:).Duration*phones.fs);
            %ARPABET label of the phonems
            phones.event(i).lable= phones_raw(i,:).Label;   % withe stress information
            phones.event(i).lable_simpel= data(i,:).Var2;   % without stress information 
            index=find(strcmp(ledger,phones.event(i).lable_simpel));

            phones.event(i).vector=table2array(phone_map(index,2:end));
    end

   for i= 1:size(words_raw,1)
            words.event(i).type='words' ;
            words.event(i).latency= round(words_raw(i,:).Start*phones.fs);
            words.event(i).duration= round(words_raw(i,:).Duration*phones.fs);
            words.event(i).lable= words_raw(i,:).Label;  
   end
   res.words=words;
   res.phones=phones;
   save(['..\..\..\Data\auditory_phonetic_linguistic_feauturs\Montreal_forced_aligner\' name] ,"res")
clear res words phones
end

