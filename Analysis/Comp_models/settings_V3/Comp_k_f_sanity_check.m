


%% Model V7 (Evaluation of Different Filter Steps)
% A (done): Multisegmented + detrend
% B (done): Multisegmented + detrend (shuffled)
% C (done): Old partitioning
% D (done): Old partitioning + detrend
% E (done): Multisegmentation + detrend + denoise
% F (done): Multisegmentation + detrend + denoise (shuffled)
% G (done): Multisegmentation + detrend + denoise (not time fixed)
% H (done): Multisegmentation + detrend + denoise (256 Hz sampling rate)
% I (done): Multisegmentation + detrend + denoise (128 Hz sampling rate)
% J (done): Multisegmentation + detrend + denoise (autocorrelation padding)
% L (done): Multisegmentation + detrend + denoise (validation label=2)

Model_L={'Model_V7_E_4';...
    'Model_V7_F_4';...
    'Model_V7_E_6';...
    'Model_V7_F_6'};...
    Txt={'k = 3';...
    'k = 3(shuffled)';...
    'k = 5'
    'k = 5(shuffled)'
    };

Title="Effect of the number of the folds";

stories ={'funny';...
    'fantasy';...
    'boring';...
    'realistic';...
    'adventure';...
    'boring2 '};

clors_index=[1,1,4,4];
clors_index_scale=[1,0.4,1,0.4]