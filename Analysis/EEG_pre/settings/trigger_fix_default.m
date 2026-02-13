%This script contains explicit instructions on what should be either 
%removed from the data or interpolated. This is done because some 
%recordings contain invalid triggers and some triggers might be missing.

%***Warning****:This script configures the preprocessing should only be 
%considered an outline.
%------------------------------------------------------------------------
%% Please do NOT alter any field in this document directly, 
%------------------------------------------------------------------------

%"Trig_fix" is a struct with two fields listing all triggers that should 
% be added ('add') or removed ('rm') from the data. Within each of these 
% categories, there can be a field per participant. If no file for a given 
% subject can be found, the program assumes no trigger alteration is 
% intended. For each subject, multiple trigger alterations can be 
% performed by indexing them (E1, E2, ...).


global Trig_fix Triger_fix_halt 

Triger_fix_halt=true;   %If this flag is set, the script halts and waits 
                        % for an "any key" stroke when a discrepancy 
                        % between the detected and expected trigger count 
                        % is present.


%% manually reomving  trigger

Trig_fix.add.SX.E1.type='condition 32';
Trig_fix.add.SX.E1.edftype=32;
Trig_fix.add.SX.E1.latency=484934;




%% manually reomving  trigger

Trig_fix.rm.SX.E1.type='condition 32';
Trig_fix.rm.SX.E1.edftype=32;
Trig_fix.rm.SX.E1.latency=394478;

Trig_fix.rm.SX.E2.type='condition 32';
Trig_fix.rm.SX.E2.edftype=32;
Trig_fix.rm.SX.E2.latency=662104;






