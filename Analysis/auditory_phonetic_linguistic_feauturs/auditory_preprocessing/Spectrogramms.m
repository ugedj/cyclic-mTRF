% Computes the spectrogram of of audtory stories, please see setting/default.  
% For a coser discription To deviated form the default parameters. 
% Please create a config.m file and provide your qon settings.

clear all
%% loading settings 
try
    run settings\config.m
catch
    run settings\default.m
end

for i=1:size(files,2)
    [X,fs]=audioread([path files{i}]);

    raw_sound=gammaFiltBank(X(:,1));


    spec_T= zeros([size(raw_sound)]);
    [b,a] = butter(order,f_low/(fs/2));
    parfor j=1:19
        switch label
            case 'Spec'
                temp=abs(hilbert(raw_sound(:,j)));
                spec_T(:,j) = filtfilt(b,a,temp);
            case 'Spec_comp'
                temp=abs(hilbert(raw_sound(:,j)));
                spec_T(:,j) = temp.^(0.6);
                temp=filtfilt(b,a,temp);
                
        end

    end
    % down sampling to minimze sorage reqierments  

    SPEC.(['S' num2str(i)])= spec_T(1:10:end,:);
    
   
    XX=corr(spec_T);
    XX=XX.^2;

    temp=round(gammaFiltBank.getCenterFrequencies/1000,2);
    txt=num2str(temp.');

    [beta,Sigma,E,CovB,logL] = mvregress(spec_T(1:50:end,1:15),spec_T(1:50:end,16:19));
    SPEC.(['R_2_of_HF_componetns_S' num2str(i)])=1-mean(E.^2)./var(spec_T(1:50:end,16:19));

end

% fromat output 

SPEC.fs=fs/10;
SPEC.f_low=f_low;
SPEC.files=files;
SPEC.filter_type='butter';
SPEC.order=order;
SPEC.type='time_trace';
SPEC.lable=label;
save([path_out '\' label '_' num2str(2*f_low)],'SPEC')







