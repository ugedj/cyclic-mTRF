% setup 
% 12.102.2025 KD
clearvars
close all
clc

% start papar pool 
try
    pool=parpool("Threads",18)   
catch
    delete(gcp('nocreate'))
    pool=parpool("Threads",18)
end
%loading all functions of the tool box
run ../../EEG_pre/addPathDependencies.m
addpath ../functions