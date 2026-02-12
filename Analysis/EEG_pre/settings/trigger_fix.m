
global Trig_fix Triger_fix_halt 

Triger_fix_halt=true;


%% Sub29

Trig_fix.add.S028.E1.type='256';
Trig_fix.add.S028.E1.edftype=[];
Trig_fix.add.S028.E1.latency=9140;



Trig_fix.add.S028.E2.type='condition 32';
Trig_fix.add.S028.E2.edftype=32;
Trig_fix.add.S028.E2.latency=9143;


Trig_fix.rm.S028.E1.type='36';
Trig_fix.rm.S028.E1.edftype=[];
Trig_fix.rm.S028.E1.latency=9143;


%% Sub29

Trig_fix.add.S029.E1.type='256';
Trig_fix.add.S029.E1.edftype=[];
Trig_fix.add.S029.E1.latency=9932;



Trig_fix.add.S029.E2.type='condition 32';
Trig_fix.add.S029.E2.edftype=32;
Trig_fix.add.S029.E2.latency=9933;

Trig_fix.add.S029.E3.type='condition 32';
Trig_fix.add.S029.E3.edftype=32;
Trig_fix.add.S029.E3.latency=1197198;

Trig_fix.rm.S029.E1.type='36';
Trig_fix.rm.S029.E1.edftype=[];
Trig_fix.rm.S029.E1.latency=9933;


%% Sub30

%% manuallz adding missing trigger
Trig_fix.add.S030.E1.type='256';
Trig_fix.add.S030.E1.edftype=[];
Trig_fix.add.S030.E1.latency=4879;



Trig_fix.add.S030.E2.type='condition 32';
Trig_fix.add.S030.E2.edftype=32;
Trig_fix.add.S030.E2.latency=4880;

Trig_fix.add.S030.E3.type='condition 32';
Trig_fix.add.S030.E3.edftype=32;
Trig_fix.add.S030.E3.latency=248607;


% anuallz romving additional trigger

Trig_fix.rm.S030.E1.type='36';
Trig_fix.rm.S030.E1.edftype=[];
Trig_fix.rm.S030.E1.latency=4879;









