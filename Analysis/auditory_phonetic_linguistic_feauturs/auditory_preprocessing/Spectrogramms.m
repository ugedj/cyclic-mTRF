% This script contains the  the

%
%
%  The filter bank comprised 15
% perceptually uniform gammatone filters,
% each having an equivalent rectangular bandwidth of 1.5, and
% center frequencies spanning from 150 Hz to 4 kHz. Like in source
% https://doi.org/10.1016/j.neuroimage.2024.120675
% 1-s2.0-S1053811924001708-main.pdf
% plus 4 more filterbanks above theier range  extendig filter bin up to
% 8.2e+03
%
% We extracted enveloper form  via a hilber tranformation and
% rather than rectification because  hilber transform because we did not average the signals and
% lihlper transformation naturally smoothe the ra
%
% coression of
% compression (i.e., taking the absolute value and raising it to the
% power of 0.6).
% finally we bandpass fileter the signa at atilalicing freqency of the EEG recording
%KD 30.07.2025

clear all

clear all
path='..\..\..\paradigm\PsychoPy_Code_audio_presentation\';
% parameters---------------------------------------------------------------
files={'funny-story-tone.wav',...
    'fantasy-story-tone.wav',...
    'boring-story-tone.wav',...
    'realistic-story-tone.wav',...
    'adventure-story-tone.wav',...
    'boring-story-2-tone.wav '};
% adujst to be compatibel with EEG sample rate
f_low=128;       % fs/2 
order=3;                %filter 3 Order(Antialiasing
label='Spec_comp'; % Spec_comp

gammaFiltBank = gammatoneFilterBank([150,8200],19,48000)


for i=1:6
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

    SPEC.(['S' num2str(i)])= spec_T(1:10:end,:);
    XX=corr(spec_T)
    XX=XX.^2

    temp=round(gammaFiltBank.getCenterFrequencies/1000,2)
    txt=num2str(temp.')

    [beta,Sigma,E,CovB,logL] = mvregress(spec_T(1:50:end,1:15),spec_T(1:50:end,16:19));
    SPEC.(['R_2_of_HF_componetns_S' num2str(i)])=1-mean(E.^2)./var(spec_T(1:50:end,16:19));
    fig=figure 
 

    h=heatmap(txt,txt,XX)
    h.Title=num2str(    SPEC.(['R_2_of_HF_componetns_S' num2str(i)]))
    saveas(fig,['Correlation' num2str(i) '.png'])
    close all



end

SPEC.fs=fs/10;
SPEC.f_low=f_low;
SPEC.files=files;
SPEC.filter_type='butter';
SPEC.order=order;
SPEC.type='time_trace';
SPEC.lable=label;

save([label '_' num2str(2*f_low)],'SPEC')
%[coeff,score,latent,tsquared,explained,mu]=pca(spec_T(1:20:end,:));






