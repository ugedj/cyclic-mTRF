The cyclic mTRF framework currently supports two forms of input: multichannel 
time traces and lists of discrete events. The current GitHub version only shows 
spectrograms and phonetic feature vectors as examples. To include 
your own representation of the stimulus in the analysis, you will need to 
format it according to the specifications outlined.

---------------------------------------------------------------------------
The auditory stimuli should be preprocessed into the following format. 
---------------------------------------------------------------------------
Stim.type               %  'time_trace' or 'event_list' 
Stim.lable='env';       %A label of the stimulus preprocessing
                        %eg. envelope or spectrogram or phone label 
          
---------------------------------------------------------------------------
The required fields when the stim type is event list (time_trace):
---------------------------------------------------------------------------
Stim.fs      			% the sample rate of the time_trace
Stim.f_low		        % the antialiasing frequency 
Stim.filter_type        % the antialiasing filter type  
Stim.order              % order of the filters
Stim.files=files;		% source files of the different segments
---------------------------------------------------------------------------
The required fields when the stim type is event list (event_list):
---------------------------------------------------------------------------
Stim.fs  			% the sample rate of the of the latency
Stim.event.latency 		% sample point the event start 
Stim.event.duration 		% duration the event persist for 
Stim.event.lable   		% label of the specific events 
Stim.vector 			% the multichannel values of the event
				% 1x N
