%This script contains explicit instructions on what should be either 
%removed from the data or interpolated. This is done because some 
%recordings contain invalid triggers and some triggers might be missing.



global Trig_fix

%% manuallz adding missing trigger

Trig_fix.add.S005.E1.type='condition 32';
Trig_fix.add.S005.E1.edftype=32;
Trig_fix.add.S005.E1.latency=484934;


Trig_fix.add.S007.E1.type='condition 32';
Trig_fix.add.S007.E1.edftype=32;
Trig_fix.add.S007.E1.latency=709595;

Trig_fix.add.S012.E1.type='condition 32';
Trig_fix.add.S012.E1.edftype=32;
Trig_fix.add.S012.E1.latency=260966;


Trig_fix.add.S013.E1.type='condition 32';
Trig_fix.add.S013.E1.edftype=32;
Trig_fix.add.S013.E1.latency=1004412;

%% anuallz romving additional trigger


Trig_fix.rm.S008.E1.type='condition 32';
Trig_fix.rm.S008.E1.edftype=32;
Trig_fix.rm.S008.E1.latency=394478;

Trig_fix.rm.S008.E2.type='condition 32';
Trig_fix.rm.S008.E2.edftype=32;
Trig_fix.rm.S008.E2.latency=662104;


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




