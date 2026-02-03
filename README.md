# cyclic-mTRF

This document contains the analysis scripts used for the cyclic mTRF introduced in the publication.

The code in here can be freely reused as long as it is for academic use, and the article is correctly

cite.



In case of any question pleas do not hesitate to contact me via email



kodap95@gmial.com



————————————————————————————————————————————————————————————————————————————————————————————————————



Warnings:



To save space, some libraries and the have been compressed.

Please extract them locally before running the scripts.



The folder does not contain any EEG or other identifiable data and should therefore be used only as an

outline of analysis of your own data. If you have a reasonable need to access the actual EGG data,

please contact me via email



————————————————————————————————————————————————————————————————————————————————————————————————————



Overview of the folder



The repository is structured into 4 folders



\* Analysis

\* Data

\* libs

\* paradigm



————————————————————————————————————————————————————————————————————————————————————————————————————

Analysis of new data



1\. 	Copy the raw data into the folder ‘\\Data\\Raw\_Data\\Raw\_Unprocessed\_EEG.’ Currently, only

 	BioSemi (.bdf) files are supported; however, since the preprocessing uses the 	EEGLAB

 	toolbox, it is possible to amend this.

 	The data is expected to be labeled 'SubX.bdf' with X corresponding to the number of the subject

2\.	\*\*\*Entering the subjects' metadata:

 		Metadata might be specific to your study. The provided code should only be considered an

 		example and likely needs to be modified. 

&nbsp;		\*\*\*Warning:\*\*\*

&nbsp;		Please consider limiting the subject metadata to the necessary, small datasets to avoid slowing 

&nbsp;		the analysis.

&nbsp;		\*\*\*Steps:\*\*

 			2.1 Enter data into the Excel sheet '\\Data\\Raw\_DataQuestionnaireResponsesTemp.xlsx' 

&nbsp;		     	    for a template  

&nbsp;			2.2 Configure import script settings  '\\Analysis\\Subject\_info\\Settings'

&nbsp;			2.3 Generate 'PI.mat'  by executing '\\Analysis\\Subject\_info\\Update\_subjectinfo.m' 

3\.	\*\*\*\*EEG pre-processing\*\*\*

&nbsp;	EEG 



4\.	Pre-processing the stimuli

5\. 	Configuring the models

6\.

