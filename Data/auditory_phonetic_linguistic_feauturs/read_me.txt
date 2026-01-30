This 




The auditory stimuli should be preprocessed into the following form. 
---------------------------------------------------------------------------
Stim.type               % eg. 'time_trace' or 'event_list' 
                        % eg. 'time_trace' or 'event_list' 
Stim.lable='env';       $ A label of the simulus preprocessing
                          eg. envelope or spectrogram or phone label 
---------------------------------------------------------------------------
time_trace
---------------------------------------------------------------------------
Stim.fs      			% the sample rate of the time_trace
Stim.f_low		        % the antialiasing frequency 
Stim.filter_type        % the antialiasing filter type  
Stim.order              % order of the filters
Stim.files=files;		% source files of the different segments
---------------------------------------------------------------------------
event_list
---------------------------------------------------------------------------

Stim.fs  			%sample rate 
Stim.event.latency 
Stim.event.duration 
Stim.event.lable   		%eg. syntax_depth

