
global Trig_fix Triger_fix_halt 








Trig_fix.Chanloc_path =  ['../../libs/eeglab/plugins/dipfit/' ...
                            'standard_BEM/elec/standard_1005.elc'];

Triger_fix_halt=true;

Trig_fix.Triger_per_story=[6,6,6,6,6,6]

Trig_fix.audiofiles={'funny-story-tone.wav',...
                                   'fantasy-story-tone.wav',...
                                   'boring-story-tone.wav',...
                                   'realistic-story-tone.wav',...
                                   'adventure-story-tone.wav',...
                                   'boring-story-2-tone.wav '};

%% manuallz adding missing trigger


Trig_fix.add.S002.E1.type='256';
Trig_fix.add.S002.E1.edftype=32;
Trig_fix.add.S002.E1.latency=8625;

Trig_fix.rm.S002.E1.type='condition 32';
Trig_fix.rm.S002.E1.edftype=32;
Trig_fix.rm.S002.E1.latency=8625;

Trig_fix.add.S004.E1.type='256';
Trig_fix.add.S004.E1.edftype=32;
Trig_fix.add.S004.E1.latency=9353;

Trig_fix.rm.S004.E1.type='condition 32';
Trig_fix.rm.S004.E1.edftype=32;
Trig_fix.rm.S004.E1.latency=9353;



Trig_fix.add.S005.E1.type='condition 32';
Trig_fix.add.S005.E1.edftype=32;
Trig_fix.add.S005.E1.latency=484934;

Trig_fix.rm.S005.E1.type='condition 32';
Trig_fix.rm.S005.E1.edftype=32;
Trig_fix.rm.S005.E1.latency=6717;

Trig_fix.rm.S005.E2.type='condition 32';
Trig_fix.rm.S005.E2.edftype=32;
Trig_fix.rm.S005.E2.latency=12967;

Trig_fix.rm.S005.E3.type='condition 32';
Trig_fix.rm.S005.E3.edftype=32;
Trig_fix.rm.S005.E3.latency=21071;

Trig_fix.add.S005.E2.type='256';
Trig_fix.add.S005.E2.edftype=32;
Trig_fix.add.S005.E2.latency=21071;

Trig_fix.add.S007.E1.type='condition 32';
Trig_fix.add.S007.E1.edftype=32;
Trig_fix.add.S007.E1.latency=709595;




%% Sub008


Trig_fix.rm.S008.E1.type='condition 128';
Trig_fix.rm.S008.E1.edftype=128;
Trig_fix.rm.S008.E1.latency=371183;

Trig_fix.rm.S008.E2.type='condition 128';
Trig_fix.rm.S008.E2.edftype=128;
Trig_fix.rm.S008.E2.latency=656714;
%
Trig_fix.rm.S008.E3.type='condition 32';
Trig_fix.rm.S008.E3.edftype=32;
Trig_fix.rm.S008.E3.latency=9602;
%
Trig_fix.add.S008.E3.type='256';
Trig_fix.add.S008.E3.edftype=32;
Trig_fix.add.S008.E3.latency=9602;

Trig_fix.add.S012.E1.type='condition 32';
Trig_fix.add.S012.E1.edftype=32;
Trig_fix.add.S012.E1.latency=260966;


Trig_fix.add.S013.E1.type='condition 32';
Trig_fix.add.S013.E1.edftype=32;
Trig_fix.add.S013.E1.latency=1004412;

%% anuallz romving additional trigger







% Trig_fix.rm.S011.E1.type='condition 32';
% Trig_fix.rm.S011.E1.edftype=32;
% Trig_fix.rm.S011.E1.latency=72181;

Trig_fix.rm.S011.E2.type='condition 32';
Trig_fix.rm.S011.E2.edftype=32;
Trig_fix.rm.S011.E2.latency=88666;

Trig_fix.rm.S011.E3.type='condition 32';
Trig_fix.rm.S011.E3.edftype=32;
Trig_fix.rm.S011.E3.latency=96662;

Trig_fix.rm.S011.E4.type='condition 32';
Trig_fix.rm.S011.E4.edftype=32;
Trig_fix.rm.S011.E4.latency=97067;

Trig_fix.rm.S011.E5.type='condition 32';
Trig_fix.rm.S011.E5.edftype=32;
Trig_fix.rm.S011.E5.latency=97092;

Trig_fix.rm.S011.E6.type='condition 32';
Trig_fix.rm.S011.E6.edftype=32;
Trig_fix.rm.S011.E6.latency=97107;

Trig_fix.rm.S011.E7.type='condition 32';
Trig_fix.rm.S011.E7.edftype=32;
Trig_fix.rm.S011.E7.latency=97134;


Trig_fix.rm.S018.E1.type='condition 32';
Trig_fix.rm.S018.E1.edftype=32;
Trig_fix.rm.S018.E1.latency=298284;


Trig_fix.add.S028.E1.type='condition 32';
Trig_fix.add.S028.E1.edftype=32;
Trig_fix.add.S028.E1.latency=9143;

Trig_fix.rm.S028.E1.type='36';
Trig_fix.rm.S028.E1.edftype=[];
Trig_fix.rm.S028.E1.latency=9143;



Trig_fix.add.S029.E1.type='condition 32';
Trig_fix.add.S029.E1.edftype=32;
Trig_fix.add.S029.E1.latency=9933;

Trig_fix.add.S029.E2.type='condition 32';
Trig_fix.add.S029.E2.edftype=32;
Trig_fix.add.S029.E2.latency=1197198;



Trig_fix.rm.S029.E1.type='36';
Trig_fix.rm.S029.E1.edftype=[];
Trig_fix.rm.S029.E1.latency=9933;




Trig_fix.add.S030.E1.type='condition 32';
Trig_fix.add.S030.E1.edftype=32;
Trig_fix.add.S030.E1.latency=4879;

Trig_fix.add.S030.E2.type='condition 32';
Trig_fix.add.S030.E2.edftype=32;
Trig_fix.add.S030.E2.latency=248607;


Trig_fix.rm.S030.E1.type='36';
Trig_fix.rm.S030.E1.edftype=[];
Trig_fix.rm.S030.E1.latency=4879;
