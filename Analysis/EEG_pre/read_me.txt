--------------------------------------------------------------------
The 'read me' is intended to give an overview of the analysis steps. 
For detailed information on individual steps, please check the 
comments in each of the functions 
written by KD 05.07.2025 
--------------------------------------------------------------------
EEG data preprocessing
 Proprocing step 1 
	Setup adds libraries to the Matlab path. 
 	'addPathDependencies.m'
 Proprocing step 2
 	identifies the trigger in the EEG recording
	'fixTriggersandSave.m'
 Proprocing step 3
	Banpassfileres/ downsamples the signal  
 	'EEG_filtering.m'
 Proprocing step 4
	formats the data to be compatible with the m-TRF library 
 	'segmanting.m'





