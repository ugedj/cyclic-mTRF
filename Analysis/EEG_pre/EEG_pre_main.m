clear all
clc

%% step1 (setup the libaries)
run addPathDependencies.m
%% step 2 
run fixTriggersandSave.m
%% step 3 fileting and downsampling
run EEG_filteringV2.m
%% step 4 segmenting  
run segmenting.m
%% step 5 appling ICA 
run applyicaV2.m









