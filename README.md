# cyclic-mTRF



This document contains the analysis scripts used for the cyclic mTRF introduced in the publication.

The code in here can be freely reused as long as it is for academic use, and the article is correctly

cited.



In case of any question pleas do not hesitate to contact me via email

kodap95@gmial.com



————————————————————————————————————————————————————————————————————————————————————————————————————

Warnings:

————————————————————————————————————————————————————————————————————————————————————————————————————



To save space, some libraries and the have been compressed.

Please extract them locally before running the scripts.



The Data folders do not contain any EEG or other identifiable data and can therefore only be used as an

outline of analysis of your own data. If you have a reasonable need to access the actual EGG data,

please contact me via email



————————————————————————————————————————————————————————————————————————————————————————————————————

Overview of the toolbox

————————————————————————————————————————————————————————————————————————————————————————————————————



The repository is structured into 4 folders



\* Analysis

&nbsp;	This script includes all functions and scripts used to execute a cyclic mTRF analysis. 

&nbsp;	Please refer to the step-by-step guide below to learn how to use it most effectively.

\* Data

&nbsp;	This folder contains an outline of the data structure used during the analysis. 

&nbsp;	No actual recorded data is included in this toolbox for legal reasons   

\* libs

&nbsp;	This folder contains external libraries used by this toolbox.

\* paradigm

&nbsp;	This folder contains examples of data that can serve as a paradigm for collecting data 

&nbsp;	for analysis with the toolbox.



————————————————————————————————————————————————————————————————————————————————————————————————————

Analysis of new data

————————————————————————————————————————————————————————————————————————————————————————————————————





1\. 	\*\*\* Entering the EEG/MEG data\*\*\*

&nbsp;		Copy the raw data into the folder ‘\\Data\\Raw\_Data\\Raw\_Unprocessed\_EEG.’ Currently, only

 		BioSemi (.bdf) files are supported; however, since the preprocessing uses the EEGLAB

 		toolbox, it is possible to amend this.

 		The data is expected to be labeled 'SubX.bdf' with X corresponding to the number of the subject

2\.	\*\*\*Entering the subjects' metadata\*\*\*:

 		Metadata might be specific to your study. The provided code should only be considered an

 		example and likely needs to be modified.

 		\*\*\*Warning:\*\*\*

 		Please consider limiting the subject metadata to the necessary, small datasets to avoid slowing

 		down the analysis.

 		\*\*\*Steps:\*\*

 			2.1 Enter data into the Excel sheet '\\Data\\Raw\_DataQuestionnaireResponsesTemp.xlsx'

 		     	    for a template

 			2.2 Configure import script settings  '\\Analysis\\Subject\_info\\Settings'

 			2.3 Generate 'PI.mat'  by executing '\\Analysis\\Subject\_info\\Update\_subjectinfo.m'

3\.	\*\*\*\*Pre-processing the stimuli\*\*\*\*

 	This folder stores the filtered EEG data from pre-processing of the stimuli.

 		\*\*\*Steps (extract the six stories of the original publication)\*\*\*:

  			3.1.1 Go to the folder ‘\\paradigm\\PsychoPy\_Code\_audio\_presentation’ and extract all the zip files.

   			3.1.2 execute’ \\paradigm\\PsychoPy\_Code\_audio\_presentation\\story-tone\\merge\_audio.m’

 		\*\*\*Steps (pre-processes of audio stimuli):\*\*\*

    			3.2.1 For the \*\*\*spectrograms\*\*\*:

    				3.2.1.1	Go to the folder :

 					“\\Analysis\\auditory\_phonetic\_linguistic\_feauturs\\auditory\_preprocessing”.

 				3.2.1.2 Create and adjust ‘setting\\config.m’. Look at ‘setting\\default.m’

 					for a detailed description of the required parameters.

 				3.2.1.3	Execute the script ‘Spectrograms.m’. 

 			3.2.2 For the \*\*\*phonetic feature vectors\*\*\*:

 			      This description explains only how to convert the Montreal Forced Aligner output

 			      to the correct data structure required for cyclic mTRF. Pleas reffer  to

 			      “https://montreal-forced-aligner.readthedocs.io/en/latest/” for help with the actual

 			      processing of the data

 			    	3.2.2.1	Go to the folder :

 					“\\Analysis\\auditory\_phonetic\_linguistic\_feauturs\\Montreal\_forced\_aligner”.

 				3.2.2.2 Create and adjust ‘setting\\config.m’. Look at ‘setting\\default.m’

 					for a detailed description of the required parameters.

 				3.2.2.3	Execute the script ‘phonetic\_feature\_vector.m’.

 		\*\*\*Notes on implementing your own representations of the stories\*\*\*

 			The cyclic mTRF framework currently supports two input formats: multichannel time traces

 			and lists of discrete events. The current GitHub version only shows spectrograms and

 			phonetic feature vectors as example as an example. To include your own representation of

 			the stimulus in the analysis, you will need to format it according to the specifications outlined.

 			‘\\Documents\\GitHub\\cyclic-mTRF\\Data\\auditory\_phonetic\_linguistic\_feauturs\\read\_me.txt‘

4\.	\*\*\*\*EEG pre-processing\*\*\*

 		The EEG data processing is coordinated by the '\\Analysis\\EEG\_pre\\EEG\_pre\_main.m'  and various setting files

&nbsp;		\*\*\* Warning\*\*\* 

&nbsp;			1. All default configuration files serve as templates and are regularly overwritten by updates from 

&nbsp;			   GitHub. To maintain consistency and prevent the loss of custom settings, never make local 

&nbsp;			   modifications to these files. Instead, create separate, user-specific configuration files for 

&nbsp;			   any custom parameters.



 		\*\*\*Steps:\*\*

 			4.1 Setup 

&nbsp;				4.1.1 Open the MATLAB script  EEG\_pre\_main.m

 				4.1.2 Create the "config.m' file, see  "confing\_default.m' and adjust settings appropriately

 				4.1.3 Execute step 1 (‘addPathDependencies.m’)

 			    	      Warning: The script from GitHub comes only with zip-compressed versions of the

 			    	      libraries. Please expand them in the library folder before running.

 			4.2 fixing trigger 

&nbsp;				4.2.1 Create the "trigger\_fix\_config.m' file, see  "trigger\_fix\_default.m' and adjust 

&nbsp;				      settings appropriately

 				4.2.2 Remove additional triggers by specifying them in the "trigger\_fix\_config.m'

 				4.2.3 Interpolate missing triggers by specifying them in the "trigger\_fix\_config.m'

&nbsp;				4.2.4 Execute step 2 (‘fixTriggersandSave.m’)

&nbsp;				      Warning: The script only checks whether the correct number of triggers was found in each story. 

&nbsp;				      However, it does not include any additional sanity checks (e.g., trigger timings). 

&nbsp;				      It is thus highly recommended to manually inspect the trigger files first    

 			4.3 filtering and downsampling

&nbsp;				4.3.1 Create the "EEG\_filtering\_settings.m' file, see  "EEG\_filtering\_settings\_default.m' 

&nbsp;				      and adjust settings appropriately

 				4.3.2 Execute step 3 (‘EEG\_filtering.m’) 

 			4.4 Segmenting the data 

 				4.4.1 Create the "segmenting\_config.m' file, see  "segmenting\_defaultt.m'

 				      and adjust settings appropriately

&nbsp;				4.4.2 Check if the correct recording and down-sampling frequencies have been selected 

&nbsp;				4.4.3 Ensure that the correct stimulus files in the correct order have been specified 

 				4.4.3 Execute step 4 (‘segmenting.m’)

 			4.5 Running the ICA

 				4.5.1 Create the "ICA\_settings.m' file, see  "ICA\_settings\_default.m'

 				      and adjust settings appropriately

 				4.5.2Execute step 5 (‘applyica.m’)  

&nbsp;				     Warning: This ICA analysis uses the same data partitioning as the mTRF modeling in 

&nbsp;				     In order to determine artifact contaminated epoch, however, 

&nbsp;				     IT does not cross-reference settings, thus this should be checked manually 

&nbsp;		\*\*\* hint(s) \*\*\* 

&nbsp;			1. Depending on your PC hardware, both the ICA and filtering steps can take quite a while. It may be 

&nbsp;			  best to first check the trigger configuration by only executing Steps 1 and 2 of 'EEG\_pre.m'. 

&nbsp;			  Before executing the other preprocessing steps 

&nbsp;			2. Ensure that the stimulus .wav files are located in the 'paradigm' folder, and that the second audio 

&nbsp;			  channel is configured as a trigger signal. Refer to the provided example for details on how a 

&nbsp;		          trigger should appear. Without valid audio files, the preprocessing will fail.

&nbsp;	



5\. 	\*\*\*\* mTRF models \*\*\*

&nbsp;		Configuring the models

&nbsp;		\*\*\* Warnings \*\*\*

&nbsp;			1 The cyclic m-TRF model supports parallel analysis of multiple participants, significantly 

&nbsp;			  accelerating the overall processing time. However, the computational demands on your system 

&nbsp;			  will depend on the mTRF sampling rate, the dimensionality of the input space, and the length 

&nbsp;			  of each story segment. Carefully select the number of parallel workers and aim to keep memory 

&nbsp;			  utilization below 75% to minimize the risk of memory overflow and prevent toolbox crashes.			

&nbsp;			2 The mTRF model supports parameter grid searches, which can result in a large number of models 

&nbsp;			  being generated. Exercise caution when configuring your search parameters, as this may 

&nbsp;			  significantly increase computational demands. For further details, refer to the comments 

&nbsp;			  in the header of the setup function('kdsetup\_model.m').		

&nbsp;		\*\*\* Steps    \*\*\* 

&nbsp;			5.1 Setup local Environment 

&nbsp;			   5.1.1 Create the "config.m' file, see  "config\_defaults.m' and adjust settings appropriately

&nbsp;			5.2 Configuring the model by adjusting the setting file.

&nbsp;			5.3 run the model

&nbsp;		\*\*\* hints   \*\*\* 

&nbsp;			1) The Example model config contains detail description of the options Pleas read it carfully  

&nbsp;			

&nbsp;			

6\.	\*\*\* Compare models and plotting \*\*\* 

&nbsp;	

