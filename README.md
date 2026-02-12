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

 		\*\*\*Steps:\*\*

 			4.1 Setup 

&nbsp;				4.1.1 Open the MATLAB script  EEG\_pre\_main.m

 				4.1.2 Create the "config.m' file, see  "confing\_default.m' and adjust settings appropriately

 				4.1.3 Execute ‘addPathDependencies.m’

 			    	      Warning: The script from GitHub comes only with zip-compressed versions of the

 			    	      libraries. Please expand them in the library folder before running.

 			4.2 fixing trigger 

&nbsp;				4.2.1 Create the "trigger\_fix\_config.m' file, see  "trigger\_fix\_default.m' and adjust 

&nbsp;				      settings appropriately

 				4.2.2 Remove additional triggers by specifying them in the "trigger\_fix\_config.m'

 				4.2.3 Interpolate missing trigger by specifying them in the "trigger\_fix\_config.m'

 			4.3 filtering and downsampling

&nbsp;				4.3.1 Create the "EEG\_filtering\_settings.m' file, see  "EEG\_filtering\_settings\_default.m' 

&nbsp;				      and adjust settings appropriately

 				4.3.2 Execute fileting

&nbsp;				

 			4.6 Segmenting the data 

 				4.3.1 Create the "EEG\_filtering\_settings.m' file, see  "EEG\_filtering\_settings\_default.m'

 				      and adjust settings appropriately

 				4.3.2 execute fileting

 

 			4.7 Running the ICA

5\. 	\*\*\*\* mTRF models \*\*\*

&nbsp;		Configuring the models

 

6\.	Compare models

