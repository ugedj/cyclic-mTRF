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

%%

figure 
plot([6.81*1e5:7.4*1e5],X(6.81*1e5:7.4*1e5,1))
xlim([6.81*1e5,7.4*1e5])
load("C:\Users\kdapper\Documents\GitHub\cyclic-mTRF\Data\auditory_phonetic_linguistic_feauturs\Montreal_forced_aligner\Phon_featur_V1.mat")
temp=[stim.S6.latency]

temp= (temp>(6.81*1e5/480)) + (temp< (7.4*1e5/480))
index=find(temp==2)
 ylim([-0.3 , 0.3])
temp=[stim.S6.latency]

label={stim.S6.lable_simpel};
label=label(index)
[label{:}]
for i=1:size(index,2)
xline(temp(index(i))*480)

x=temp(index(i))*480

text(x,-0.25,['  /' label{i}{1} '/' ])
end
%%

fig= figure 
f=gammaFiltBank.getCenterFrequencies.^(1/2)

heatmap((f(19:-1:1).*spec_T(6.81*1e5:100:7.4*1e5,19:-1:1)).')
grid off
colormap(parula)

exportgraphics(gcf, 'heatmap.pdf', 'ContentType','vector');
saveas(fig ,'Spec.pdf')

%set(gca, 'Scale', 'log')



