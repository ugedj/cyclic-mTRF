clear all
clc

%% subjectlist
global Sub;
Sub=[1:5,7:13,15:27];  % S014 has no recored EEG 
                       % S06 has only THree stories
                       % 
Sub=[5,7,8,11,12,13,18 ];  % potential trigger probelm IDS 

%% step1 (setup the libaries)

run addPathDependencies.m

%% step 2 
 run fixTriggersandSave.m

%% step 3 fileting 
 global filer_settings 
 filer_settings= 'EEG_filtering_settings_V1';
  run EEG_filtering.m
%% step 3.2 downsampel 

%run kddownsampel



%% step 4 segmenting  
global segmenting_settings
 segmenting_settings= 'segmenting_V1';
 run segmenting.m






%% ICA
run applyica.m


%bdf2cnd.m


