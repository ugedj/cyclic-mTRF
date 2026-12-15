% setup 
% 12.102.2025 KD
clearvars
%close all
clc

% start papar pool 
global model_Threads_count; 
try
    pool=parpool("Threads",model_Threads_count)  ; 
catch
    delete(gcp('nocreate'));
    pool=parpool("Threads",model_Threads_count);
end
%loading all functions of the tool box
run ../../EEG_pre/addPathDependencies.m
addpath ../functions