/********************* 
 * Nareng_11.20 *
 *********************/

import { core, data, sound, util, visual, hardware } from './lib/psychojs-2024.1.5.js';
const { PsychoJS } = core;
const { TrialHandler, MultiStairHandler } = data;
const { Scheduler } = util;
//some handy aliases as in the psychopy scripts;
const { abs, sin, cos, PI: pi, sqrt } = Math;
const { round } = util;


// store info about the experiment session:
let expName = 'NarEng_11.20';  // from the Builder filename that created this script
let expInfo = {
    'participant': `${util.pad(Number.parseFloat(util.randint(0, 999999)).toFixed(0), 6)}`,
};

// Start code blocks for 'Before Experiment'
// init psychoJS:
const psychoJS = new PsychoJS({
  debug: true
});

// open window:
psychoJS.openWindow({
  fullscr: true,
  color: new util.Color([0,0,0]),
  units: 'height',
  waitBlanking: true,
  backgroundImage: '',
  backgroundFit: 'none',
});
// schedule the experiment:
psychoJS.schedule(psychoJS.gui.DlgFromDict({
  dictionary: expInfo,
  title: expName
}));

const flowScheduler = new Scheduler(psychoJS);
const dialogCancelScheduler = new Scheduler(psychoJS);
psychoJS.scheduleCondition(function() { return (psychoJS.gui.dialogComponent.button === 'OK'); }, flowScheduler, dialogCancelScheduler);

// flowScheduler gets run if the participants presses OK
flowScheduler.add(updateInfo); // add timeStamp
flowScheduler.add(experimentInit);
flowScheduler.add(instruct_1RoutineBegin());
flowScheduler.add(instruct_1RoutineEachFrame());
flowScheduler.add(instruct_1RoutineEnd());
flowScheduler.add(instruct_2RoutineBegin());
flowScheduler.add(instruct_2RoutineEachFrame());
flowScheduler.add(instruct_2RoutineEnd());
flowScheduler.add(instruct_4RoutineBegin());
flowScheduler.add(instruct_4RoutineEachFrame());
flowScheduler.add(instruct_4RoutineEnd());
const narrative_loopLoopScheduler = new Scheduler(psychoJS);
flowScheduler.add(narrative_loopLoopBegin(narrative_loopLoopScheduler));
flowScheduler.add(narrative_loopLoopScheduler);
flowScheduler.add(narrative_loopLoopEnd);











flowScheduler.add(endRoutineBegin());
flowScheduler.add(endRoutineEachFrame());
flowScheduler.add(endRoutineEnd());
flowScheduler.add(quitPsychoJS, '', true);

// quit if user presses Cancel in dialog box:
dialogCancelScheduler.add(quitPsychoJS, '', false);

psychoJS.start({
  expName: expName,
  expInfo: expInfo,
  resources: [
    // resources:
    {'name': 'NarEng_Conditions.xlsx', 'path': 'NarEng_Conditions.xlsx'},
    {'name': 'funny-story-tone.wav', 'path': 'funny-story-tone.wav'},
    {'name': 'fantasy-story-tone.wav', 'path': 'fantasy-story-tone.wav'},
    {'name': 'extra-boring-story-tone.wav', 'path': 'extra-boring-story-tone.wav'},
    {'name': 'realistic-story-tone.wav', 'path': 'realistic-story-tone.wav'},
    {'name': 'adventure-story-tone.wav', 'path': 'adventure-story-tone.wav'},
    {'name': 'boring-story-tone.wav', 'path': 'boring-story-tone.wav'},
    {'name': 'open-book-clipart-13-760x760.png', 'path': 'open-book-clipart-13-760x760.png'},
    {'name': 'default.png', 'path': 'https://pavlovia.org/assets/default/default.png'},
  ]
});

psychoJS.experimentLogger.setLevel(core.Logger.ServerLevel.EXP);


var currentLoop;
var frameDur;
async function updateInfo() {
  currentLoop = psychoJS.experiment;  // right now there are no loops
  expInfo['date'] = util.MonotonicClock.getDateStr();  // add a simple timestamp
  expInfo['expName'] = expName;
  expInfo['psychopyVersion'] = '2024.1.5';
  expInfo['OS'] = window.navigator.platform;


  // store frame rate of monitor if we can measure it successfully
  expInfo['frameRate'] = psychoJS.window.getActualFrameRate();
  if (typeof expInfo['frameRate'] !== 'undefined')
    frameDur = 1.0 / Math.round(expInfo['frameRate']);
  else
    frameDur = 1.0 / 60.0; // couldn't get a reliable measure so guess

  // add info from the URL:
  util.addInfoFromUrl(expInfo);
  

  
  psychoJS.experiment.dataFileName = (("." + "/") + `data/${expInfo["participant"]}_${expName}_${expInfo["date"]}`);
  psychoJS.experiment.field_separator = '\t';


  return Scheduler.Event.NEXT;
}


var instruct_1Clock;
var ins_1;
var key_resp_ins_1;
var instruct_2Clock;
var ins_2;
var key_resp_ins_2;
var instruct_4Clock;
var ins_4;
var key_resp_ins_4;
var trialClock;
var narrative_audio;
var open_book;
var skip_aud;
var pre_compClock;
var precomp;
var key_resp;
var comp1Clock;
var compq1;
var key_resp_q_1;
var pre_swasClock;
var preswas;
var key_resp_pre_swas;
var swas1Clock;
var swasQ_1;
var key_resp_swas1;
var break_1Clock;
var break_text;
var break_key_resp;
var endClock;
var end_text;
var globalClock;
var routineTimer;
async function experimentInit() {
  // Initialize components for Routine "instruct_1"
  instruct_1Clock = new util.Clock();
  ins_1 = new visual.TextStim({
    win: psychoJS.window,
    name: 'ins_1',
    text: 'Welcome to our experiment!\n\nThank you for coming today to listen to our stories and answer some questions.\n\nPress Enter to Continue',
    font: 'Open Sans',
    units: undefined, 
    pos: [0, 0], height: 0.05,  wrapWidth: undefined, ori: 0.0,
    languageStyle: 'LTR',
    color: new util.Color('white'),  opacity: undefined,
    depth: 0.0 
  });
  
  key_resp_ins_1 = new core.Keyboard({psychoJS: psychoJS, clock: new util.Clock(), waitForStart: true});
  
  // Initialize components for Routine "instruct_2"
  instruct_2Clock = new util.Clock();
  ins_2 = new visual.TextStim({
    win: psychoJS.window,
    name: 'ins_2',
    text: 'In this task, you will hear 3 stories,\nthen you will ask to answer some questions about the story you heard.\n\nPress Enter to Continue',
    font: 'Open Sans',
    units: undefined, 
    pos: [0, 0], height: 0.05,  wrapWidth: undefined, ori: 0.0,
    languageStyle: 'LTR',
    color: new util.Color('white'),  opacity: undefined,
    depth: 0.0 
  });
  
  key_resp_ins_2 = new core.Keyboard({psychoJS: psychoJS, clock: new util.Clock(), waitForStart: true});
  
  // Initialize components for Routine "instruct_4"
  instruct_4Clock = new util.Clock();
  ins_4 = new visual.TextStim({
    win: psychoJS.window,
    name: 'ins_4',
    text: 'Try your best not to move and look at the book as best as you can.\n\nWhen you are ready to start the first story, press Enter',
    font: 'Open Sans',
    units: undefined, 
    pos: [0, 0], height: 0.05,  wrapWidth: undefined, ori: 0.0,
    languageStyle: 'LTR',
    color: new util.Color('white'),  opacity: undefined,
    depth: 0.0 
  });
  
  key_resp_ins_4 = new core.Keyboard({psychoJS: psychoJS, clock: new util.Clock(), waitForStart: true});
  
  // Initialize components for Routine "trial"
  trialClock = new util.Clock();
  narrative_audio = new sound.Sound({
      win: psychoJS.window,
      value: 'A',
      secs: (- 1),
      });
  narrative_audio.setVolume(1.0);
  open_book = new visual.ImageStim({
    win : psychoJS.window,
    name : 'open_book', units : undefined, 
    image : 'default.png', mask : undefined,
    anchor : 'center',
    ori : 1.0, pos : [0, 0], size : 1.0,
    color : new util.Color([1,1,1]), opacity : undefined,
    flipHoriz : false, flipVert : false,
    texRes : 128.0, interpolate : true, depth : -1.0 
  });
  skip_aud = new core.Keyboard({psychoJS: psychoJS, clock: new util.Clock(), waitForStart: true});
  
  // Initialize components for Routine "pre_comp"
  pre_compClock = new util.Clock();
  precomp = new visual.TextStim({
    win: psychoJS.window,
    name: 'precomp',
    text: '',
    font: 'Open Sans',
    units: undefined, 
    pos: [0, 0], height: 0.05,  wrapWidth: undefined, ori: 0.0,
    languageStyle: 'LTR',
    color: new util.Color('white'),  opacity: undefined,
    depth: 0.0 
  });
  
  key_resp = new core.Keyboard({psychoJS: psychoJS, clock: new util.Clock(), waitForStart: true});
  
  // Initialize components for Routine "comp1"
  comp1Clock = new util.Clock();
  compq1 = new visual.TextStim({
    win: psychoJS.window,
    name: 'compq1',
    text: '',
    font: 'Open Sans',
    units: undefined, 
    pos: [0, 0], height: 0.05,  wrapWidth: undefined, ori: 0.0,
    languageStyle: 'LTR',
    color: new util.Color('white'),  opacity: undefined,
    depth: 0.0 
  });
  
  key_resp_q_1 = new core.Keyboard({psychoJS: psychoJS, clock: new util.Clock(), waitForStart: true});
  
  // Initialize components for Routine "pre_swas"
  pre_swasClock = new util.Clock();
  preswas = new visual.TextStim({
    win: psychoJS.window,
    name: 'preswas',
    text: '',
    font: 'Open Sans',
    units: undefined, 
    pos: [0, 0], height: 0.05,  wrapWidth: undefined, ori: 0.0,
    languageStyle: 'LTR',
    color: new util.Color('white'),  opacity: undefined,
    depth: 0.0 
  });
  
  key_resp_pre_swas = new core.Keyboard({psychoJS: psychoJS, clock: new util.Clock(), waitForStart: true});
  
  // Initialize components for Routine "swas1"
  swas1Clock = new util.Clock();
  swasQ_1 = new visual.TextStim({
    win: psychoJS.window,
    name: 'swasQ_1',
    text: '',
    font: 'Open Sans',
    units: undefined, 
    pos: [0, 0], height: 0.05,  wrapWidth: undefined, ori: 0.0,
    languageStyle: 'LTR',
    color: new util.Color('white'),  opacity: undefined,
    depth: 0.0 
  });
  
  key_resp_swas1 = new core.Keyboard({psychoJS: psychoJS, clock: new util.Clock(), waitForStart: true});
  
  // Initialize components for Routine "break_1"
  break_1Clock = new util.Clock();
  break_text = new visual.TextStim({
    win: psychoJS.window,
    name: 'break_text',
    text: '',
    font: 'Open Sans',
    units: undefined, 
    pos: [0, 0], height: 0.05,  wrapWidth: undefined, ori: 0.0,
    languageStyle: 'LTR',
    color: new util.Color('white'),  opacity: undefined,
    depth: 0.0 
  });
  
  break_key_resp = new core.Keyboard({psychoJS: psychoJS, clock: new util.Clock(), waitForStart: true});
  
  // Initialize components for Routine "end"
  endClock = new util.Clock();
  end_text = new visual.TextStim({
    win: psychoJS.window,
    name: 'end_text',
    text: 'Thank you!\n\nAn experimenter will come shortly.',
    font: 'Open Sans',
    units: undefined, 
    pos: [0, 0], height: 0.05,  wrapWidth: undefined, ori: 0.0,
    languageStyle: 'LTR',
    color: new util.Color('white'),  opacity: undefined,
    depth: 0.0 
  });
  
  // Create some handy timers
  globalClock = new util.Clock();  // to track the time since experiment started
  routineTimer = new util.CountdownTimer();  // to track time remaining of each (non-slip) routine
  
  return Scheduler.Event.NEXT;
}


var t;
var frameN;
var continueRoutine;
var _key_resp_ins_1_allKeys;
var instruct_1Components;
function instruct_1RoutineBegin(snapshot) {
  return async function () {
    TrialHandler.fromSnapshot(snapshot); // ensure that .thisN vals are up to date
    
    //--- Prepare to start Routine 'instruct_1' ---
    t = 0;
    instruct_1Clock.reset(); // clock
    frameN = -1;
    continueRoutine = true; // until we're told otherwise
    // update component parameters for each repeat
    psychoJS.experiment.addData('instruct_1.started', globalClock.getTime());
    key_resp_ins_1.keys = undefined;
    key_resp_ins_1.rt = undefined;
    _key_resp_ins_1_allKeys = [];
    // keep track of which components have finished
    instruct_1Components = [];
    instruct_1Components.push(ins_1);
    instruct_1Components.push(key_resp_ins_1);
    
    for (const thisComponent of instruct_1Components)
      if ('status' in thisComponent)
        thisComponent.status = PsychoJS.Status.NOT_STARTED;
    return Scheduler.Event.NEXT;
  }
}


function instruct_1RoutineEachFrame() {
  return async function () {
    //--- Loop for each frame of Routine 'instruct_1' ---
    // get current time
    t = instruct_1Clock.getTime();
    frameN = frameN + 1;// number of completed frames (so 0 is the first frame)
    // update/draw components on each frame
    
    // *ins_1* updates
    if (t >= 0.0 && ins_1.status === PsychoJS.Status.NOT_STARTED) {
      // keep track of start time/frame for later
      ins_1.tStart = t;  // (not accounting for frame time here)
      ins_1.frameNStart = frameN;  // exact frame index
      
      ins_1.setAutoDraw(true);
    }
    
    
    // *key_resp_ins_1* updates
    if (t >= 0.0 && key_resp_ins_1.status === PsychoJS.Status.NOT_STARTED) {
      // keep track of start time/frame for later
      key_resp_ins_1.tStart = t;  // (not accounting for frame time here)
      key_resp_ins_1.frameNStart = frameN;  // exact frame index
      
      // keyboard checking is just starting
      psychoJS.window.callOnFlip(function() { key_resp_ins_1.clock.reset(); });  // t=0 on next screen flip
      psychoJS.window.callOnFlip(function() { key_resp_ins_1.start(); }); // start on screen flip
      psychoJS.window.callOnFlip(function() { key_resp_ins_1.clearEvents(); });
    }
    
    if (key_resp_ins_1.status === PsychoJS.Status.STARTED) {
      let theseKeys = key_resp_ins_1.getKeys({keyList: ['enter', 'return'], waitRelease: false});
      _key_resp_ins_1_allKeys = _key_resp_ins_1_allKeys.concat(theseKeys);
      if (_key_resp_ins_1_allKeys.length > 0) {
        key_resp_ins_1.keys = _key_resp_ins_1_allKeys[_key_resp_ins_1_allKeys.length - 1].name;  // just the last key pressed
        key_resp_ins_1.rt = _key_resp_ins_1_allKeys[_key_resp_ins_1_allKeys.length - 1].rt;
        key_resp_ins_1.duration = _key_resp_ins_1_allKeys[_key_resp_ins_1_allKeys.length - 1].duration;
        // a response ends the routine
        continueRoutine = false;
      }
    }
    
    // check for quit (typically the Esc key)
    if (psychoJS.experiment.experimentEnded || psychoJS.eventManager.getKeys({keyList:['escape']}).length > 0) {
      return quitPsychoJS('The [Escape] key was pressed. Goodbye!', false);
    }
    
    // check if the Routine should terminate
    if (!continueRoutine) {  // a component has requested a forced-end of Routine
      return Scheduler.Event.NEXT;
    }
    
    continueRoutine = false;  // reverts to True if at least one component still running
    for (const thisComponent of instruct_1Components)
      if ('status' in thisComponent && thisComponent.status !== PsychoJS.Status.FINISHED) {
        continueRoutine = true;
        break;
      }
    
    // refresh the screen if continuing
    if (continueRoutine) {
      return Scheduler.Event.FLIP_REPEAT;
    } else {
      return Scheduler.Event.NEXT;
    }
  };
}


function instruct_1RoutineEnd(snapshot) {
  return async function () {
    //--- Ending Routine 'instruct_1' ---
    for (const thisComponent of instruct_1Components) {
      if (typeof thisComponent.setAutoDraw === 'function') {
        thisComponent.setAutoDraw(false);
      }
    }
    psychoJS.experiment.addData('instruct_1.stopped', globalClock.getTime());
    // update the trial handler
    if (currentLoop instanceof MultiStairHandler) {
      currentLoop.addResponse(key_resp_ins_1.corr, level);
    }
    psychoJS.experiment.addData('key_resp_ins_1.keys', key_resp_ins_1.keys);
    if (typeof key_resp_ins_1.keys !== 'undefined') {  // we had a response
        psychoJS.experiment.addData('key_resp_ins_1.rt', key_resp_ins_1.rt);
        psychoJS.experiment.addData('key_resp_ins_1.duration', key_resp_ins_1.duration);
        routineTimer.reset();
        }
    
    key_resp_ins_1.stop();
    // the Routine "instruct_1" was not non-slip safe, so reset the non-slip timer
    routineTimer.reset();
    
    // Routines running outside a loop should always advance the datafile row
    if (currentLoop === psychoJS.experiment) {
      psychoJS.experiment.nextEntry(snapshot);
    }
    return Scheduler.Event.NEXT;
  }
}


var _key_resp_ins_2_allKeys;
var instruct_2Components;
function instruct_2RoutineBegin(snapshot) {
  return async function () {
    TrialHandler.fromSnapshot(snapshot); // ensure that .thisN vals are up to date
    
    //--- Prepare to start Routine 'instruct_2' ---
    t = 0;
    instruct_2Clock.reset(); // clock
    frameN = -1;
    continueRoutine = true; // until we're told otherwise
    // update component parameters for each repeat
    psychoJS.experiment.addData('instruct_2.started', globalClock.getTime());
    key_resp_ins_2.keys = undefined;
    key_resp_ins_2.rt = undefined;
    _key_resp_ins_2_allKeys = [];
    // keep track of which components have finished
    instruct_2Components = [];
    instruct_2Components.push(ins_2);
    instruct_2Components.push(key_resp_ins_2);
    
    for (const thisComponent of instruct_2Components)
      if ('status' in thisComponent)
        thisComponent.status = PsychoJS.Status.NOT_STARTED;
    return Scheduler.Event.NEXT;
  }
}


function instruct_2RoutineEachFrame() {
  return async function () {
    //--- Loop for each frame of Routine 'instruct_2' ---
    // get current time
    t = instruct_2Clock.getTime();
    frameN = frameN + 1;// number of completed frames (so 0 is the first frame)
    // update/draw components on each frame
    
    // *ins_2* updates
    if (t >= 0.0 && ins_2.status === PsychoJS.Status.NOT_STARTED) {
      // keep track of start time/frame for later
      ins_2.tStart = t;  // (not accounting for frame time here)
      ins_2.frameNStart = frameN;  // exact frame index
      
      ins_2.setAutoDraw(true);
    }
    
    
    // *key_resp_ins_2* updates
    if (t >= 0.0 && key_resp_ins_2.status === PsychoJS.Status.NOT_STARTED) {
      // keep track of start time/frame for later
      key_resp_ins_2.tStart = t;  // (not accounting for frame time here)
      key_resp_ins_2.frameNStart = frameN;  // exact frame index
      
      // keyboard checking is just starting
      psychoJS.window.callOnFlip(function() { key_resp_ins_2.clock.reset(); });  // t=0 on next screen flip
      psychoJS.window.callOnFlip(function() { key_resp_ins_2.start(); }); // start on screen flip
      psychoJS.window.callOnFlip(function() { key_resp_ins_2.clearEvents(); });
    }
    
    if (key_resp_ins_2.status === PsychoJS.Status.STARTED) {
      let theseKeys = key_resp_ins_2.getKeys({keyList: ['enter', 'return'], waitRelease: false});
      _key_resp_ins_2_allKeys = _key_resp_ins_2_allKeys.concat(theseKeys);
      if (_key_resp_ins_2_allKeys.length > 0) {
        key_resp_ins_2.keys = _key_resp_ins_2_allKeys[_key_resp_ins_2_allKeys.length - 1].name;  // just the last key pressed
        key_resp_ins_2.rt = _key_resp_ins_2_allKeys[_key_resp_ins_2_allKeys.length - 1].rt;
        key_resp_ins_2.duration = _key_resp_ins_2_allKeys[_key_resp_ins_2_allKeys.length - 1].duration;
        // a response ends the routine
        continueRoutine = false;
      }
    }
    
    // check for quit (typically the Esc key)
    if (psychoJS.experiment.experimentEnded || psychoJS.eventManager.getKeys({keyList:['escape']}).length > 0) {
      return quitPsychoJS('The [Escape] key was pressed. Goodbye!', false);
    }
    
    // check if the Routine should terminate
    if (!continueRoutine) {  // a component has requested a forced-end of Routine
      return Scheduler.Event.NEXT;
    }
    
    continueRoutine = false;  // reverts to True if at least one component still running
    for (const thisComponent of instruct_2Components)
      if ('status' in thisComponent && thisComponent.status !== PsychoJS.Status.FINISHED) {
        continueRoutine = true;
        break;
      }
    
    // refresh the screen if continuing
    if (continueRoutine) {
      return Scheduler.Event.FLIP_REPEAT;
    } else {
      return Scheduler.Event.NEXT;
    }
  };
}


function instruct_2RoutineEnd(snapshot) {
  return async function () {
    //--- Ending Routine 'instruct_2' ---
    for (const thisComponent of instruct_2Components) {
      if (typeof thisComponent.setAutoDraw === 'function') {
        thisComponent.setAutoDraw(false);
      }
    }
    psychoJS.experiment.addData('instruct_2.stopped', globalClock.getTime());
    // update the trial handler
    if (currentLoop instanceof MultiStairHandler) {
      currentLoop.addResponse(key_resp_ins_2.corr, level);
    }
    psychoJS.experiment.addData('key_resp_ins_2.keys', key_resp_ins_2.keys);
    if (typeof key_resp_ins_2.keys !== 'undefined') {  // we had a response
        psychoJS.experiment.addData('key_resp_ins_2.rt', key_resp_ins_2.rt);
        psychoJS.experiment.addData('key_resp_ins_2.duration', key_resp_ins_2.duration);
        routineTimer.reset();
        }
    
    key_resp_ins_2.stop();
    // the Routine "instruct_2" was not non-slip safe, so reset the non-slip timer
    routineTimer.reset();
    
    // Routines running outside a loop should always advance the datafile row
    if (currentLoop === psychoJS.experiment) {
      psychoJS.experiment.nextEntry(snapshot);
    }
    return Scheduler.Event.NEXT;
  }
}


var _key_resp_ins_4_allKeys;
var instruct_4Components;
function instruct_4RoutineBegin(snapshot) {
  return async function () {
    TrialHandler.fromSnapshot(snapshot); // ensure that .thisN vals are up to date
    
    //--- Prepare to start Routine 'instruct_4' ---
    t = 0;
    instruct_4Clock.reset(); // clock
    frameN = -1;
    continueRoutine = true; // until we're told otherwise
    // update component parameters for each repeat
    psychoJS.experiment.addData('instruct_4.started', globalClock.getTime());
    key_resp_ins_4.keys = undefined;
    key_resp_ins_4.rt = undefined;
    _key_resp_ins_4_allKeys = [];
    // keep track of which components have finished
    instruct_4Components = [];
    instruct_4Components.push(ins_4);
    instruct_4Components.push(key_resp_ins_4);
    
    for (const thisComponent of instruct_4Components)
      if ('status' in thisComponent)
        thisComponent.status = PsychoJS.Status.NOT_STARTED;
    return Scheduler.Event.NEXT;
  }
}


function instruct_4RoutineEachFrame() {
  return async function () {
    //--- Loop for each frame of Routine 'instruct_4' ---
    // get current time
    t = instruct_4Clock.getTime();
    frameN = frameN + 1;// number of completed frames (so 0 is the first frame)
    // update/draw components on each frame
    
    // *ins_4* updates
    if (t >= 0.0 && ins_4.status === PsychoJS.Status.NOT_STARTED) {
      // keep track of start time/frame for later
      ins_4.tStart = t;  // (not accounting for frame time here)
      ins_4.frameNStart = frameN;  // exact frame index
      
      ins_4.setAutoDraw(true);
    }
    
    
    // *key_resp_ins_4* updates
    if (t >= 0.0 && key_resp_ins_4.status === PsychoJS.Status.NOT_STARTED) {
      // keep track of start time/frame for later
      key_resp_ins_4.tStart = t;  // (not accounting for frame time here)
      key_resp_ins_4.frameNStart = frameN;  // exact frame index
      
      // keyboard checking is just starting
      psychoJS.window.callOnFlip(function() { key_resp_ins_4.clock.reset(); });  // t=0 on next screen flip
      psychoJS.window.callOnFlip(function() { key_resp_ins_4.start(); }); // start on screen flip
      psychoJS.window.callOnFlip(function() { key_resp_ins_4.clearEvents(); });
    }
    
    if (key_resp_ins_4.status === PsychoJS.Status.STARTED) {
      let theseKeys = key_resp_ins_4.getKeys({keyList: ['enter', 'return'], waitRelease: false});
      _key_resp_ins_4_allKeys = _key_resp_ins_4_allKeys.concat(theseKeys);
      if (_key_resp_ins_4_allKeys.length > 0) {
        key_resp_ins_4.keys = _key_resp_ins_4_allKeys[_key_resp_ins_4_allKeys.length - 1].name;  // just the last key pressed
        key_resp_ins_4.rt = _key_resp_ins_4_allKeys[_key_resp_ins_4_allKeys.length - 1].rt;
        key_resp_ins_4.duration = _key_resp_ins_4_allKeys[_key_resp_ins_4_allKeys.length - 1].duration;
        // a response ends the routine
        continueRoutine = false;
      }
    }
    
    // check for quit (typically the Esc key)
    if (psychoJS.experiment.experimentEnded || psychoJS.eventManager.getKeys({keyList:['escape']}).length > 0) {
      return quitPsychoJS('The [Escape] key was pressed. Goodbye!', false);
    }
    
    // check if the Routine should terminate
    if (!continueRoutine) {  // a component has requested a forced-end of Routine
      return Scheduler.Event.NEXT;
    }
    
    continueRoutine = false;  // reverts to True if at least one component still running
    for (const thisComponent of instruct_4Components)
      if ('status' in thisComponent && thisComponent.status !== PsychoJS.Status.FINISHED) {
        continueRoutine = true;
        break;
      }
    
    // refresh the screen if continuing
    if (continueRoutine) {
      return Scheduler.Event.FLIP_REPEAT;
    } else {
      return Scheduler.Event.NEXT;
    }
  };
}


function instruct_4RoutineEnd(snapshot) {
  return async function () {
    //--- Ending Routine 'instruct_4' ---
    for (const thisComponent of instruct_4Components) {
      if (typeof thisComponent.setAutoDraw === 'function') {
        thisComponent.setAutoDraw(false);
      }
    }
    psychoJS.experiment.addData('instruct_4.stopped', globalClock.getTime());
    // update the trial handler
    if (currentLoop instanceof MultiStairHandler) {
      currentLoop.addResponse(key_resp_ins_4.corr, level);
    }
    psychoJS.experiment.addData('key_resp_ins_4.keys', key_resp_ins_4.keys);
    if (typeof key_resp_ins_4.keys !== 'undefined') {  // we had a response
        psychoJS.experiment.addData('key_resp_ins_4.rt', key_resp_ins_4.rt);
        psychoJS.experiment.addData('key_resp_ins_4.duration', key_resp_ins_4.duration);
        routineTimer.reset();
        }
    
    key_resp_ins_4.stop();
    // the Routine "instruct_4" was not non-slip safe, so reset the non-slip timer
    routineTimer.reset();
    
    // Routines running outside a loop should always advance the datafile row
    if (currentLoop === psychoJS.experiment) {
      psychoJS.experiment.nextEntry(snapshot);
    }
    return Scheduler.Event.NEXT;
  }
}


var narrative_loop;
function narrative_loopLoopBegin(narrative_loopLoopScheduler, snapshot) {
  return async function() {
    TrialHandler.fromSnapshot(snapshot); // update internal variables (.thisN etc) of the loop
    
    // set up handler to look after randomisation of conditions etc
    narrative_loop = new TrialHandler({
      psychoJS: psychoJS,
      nReps: 1, method: TrialHandler.Method.SEQUENTIAL,
      extraInfo: expInfo, originPath: undefined,
      trialList: 'NarEng_Conditions.xlsx',
      seed: undefined, name: 'narrative_loop'
    });
    psychoJS.experiment.addLoop(narrative_loop); // add the loop to the experiment
    currentLoop = narrative_loop;  // we're now the current loop
    
    // Schedule all the trials in the trialList:
    for (const thisNarrative_loop of narrative_loop) {
      snapshot = narrative_loop.getSnapshot();
      narrative_loopLoopScheduler.add(importConditions(snapshot));
      narrative_loopLoopScheduler.add(trialRoutineBegin(snapshot));
      narrative_loopLoopScheduler.add(trialRoutineEachFrame());
      narrative_loopLoopScheduler.add(trialRoutineEnd(snapshot));
      narrative_loopLoopScheduler.add(pre_compRoutineBegin(snapshot));
      narrative_loopLoopScheduler.add(pre_compRoutineEachFrame());
      narrative_loopLoopScheduler.add(pre_compRoutineEnd(snapshot));
      const QnumLoopScheduler = new Scheduler(psychoJS);
      narrative_loopLoopScheduler.add(QnumLoopBegin(QnumLoopScheduler, snapshot));
      narrative_loopLoopScheduler.add(QnumLoopScheduler);
      narrative_loopLoopScheduler.add(QnumLoopEnd);
      narrative_loopLoopScheduler.add(pre_swasRoutineBegin(snapshot));
      narrative_loopLoopScheduler.add(pre_swasRoutineEachFrame());
      narrative_loopLoopScheduler.add(pre_swasRoutineEnd(snapshot));
      const SwasQnumLoopScheduler = new Scheduler(psychoJS);
      narrative_loopLoopScheduler.add(SwasQnumLoopBegin(SwasQnumLoopScheduler, snapshot));
      narrative_loopLoopScheduler.add(SwasQnumLoopScheduler);
      narrative_loopLoopScheduler.add(SwasQnumLoopEnd);
      narrative_loopLoopScheduler.add(break_1RoutineBegin(snapshot));
      narrative_loopLoopScheduler.add(break_1RoutineEachFrame());
      narrative_loopLoopScheduler.add(break_1RoutineEnd(snapshot));
      narrative_loopLoopScheduler.add(narrative_loopLoopEndIteration(narrative_loopLoopScheduler, snapshot));
    }
    
    return Scheduler.Event.NEXT;
  }
}


var Qnum;
function QnumLoopBegin(QnumLoopScheduler, snapshot) {
  return async function() {
    TrialHandler.fromSnapshot(snapshot); // update internal variables (.thisN etc) of the loop
    
    // set up handler to look after randomisation of conditions etc
    Qnum = new TrialHandler({
      psychoJS: psychoJS,
      nReps: 6, method: TrialHandler.Method.SEQUENTIAL,
      extraInfo: expInfo, originPath: undefined,
      trialList: undefined,
      seed: undefined, name: 'Qnum'
    });
    psychoJS.experiment.addLoop(Qnum); // add the loop to the experiment
    currentLoop = Qnum;  // we're now the current loop
    
    // Schedule all the trials in the trialList:
    for (const thisQnum of Qnum) {
      snapshot = Qnum.getSnapshot();
      QnumLoopScheduler.add(importConditions(snapshot));
      QnumLoopScheduler.add(comp1RoutineBegin(snapshot));
      QnumLoopScheduler.add(comp1RoutineEachFrame());
      QnumLoopScheduler.add(comp1RoutineEnd(snapshot));
      QnumLoopScheduler.add(QnumLoopEndIteration(QnumLoopScheduler, snapshot));
    }
    
    return Scheduler.Event.NEXT;
  }
}


async function QnumLoopEnd() {
  // terminate loop
  psychoJS.experiment.removeLoop(Qnum);
  // update the current loop from the ExperimentHandler
  if (psychoJS.experiment._unfinishedLoops.length>0)
    currentLoop = psychoJS.experiment._unfinishedLoops.at(-1);
  else
    currentLoop = psychoJS.experiment;  // so we use addData from the experiment
  return Scheduler.Event.NEXT;
}


function QnumLoopEndIteration(scheduler, snapshot) {
  // ------Prepare for next entry------
  return async function () {
    if (typeof snapshot !== 'undefined') {
      // ------Check if user ended loop early------
      if (snapshot.finished) {
        // Check for and save orphaned data
        if (psychoJS.experiment.isEntryEmpty()) {
          psychoJS.experiment.nextEntry(snapshot);
        }
        scheduler.stop();
      } else {
        psychoJS.experiment.nextEntry(snapshot);
      }
    return Scheduler.Event.NEXT;
    }
  };
}


var SwasQnum;
function SwasQnumLoopBegin(SwasQnumLoopScheduler, snapshot) {
  return async function() {
    TrialHandler.fromSnapshot(snapshot); // update internal variables (.thisN etc) of the loop
    
    // set up handler to look after randomisation of conditions etc
    SwasQnum = new TrialHandler({
      psychoJS: psychoJS,
      nReps: 10, method: TrialHandler.Method.RANDOM,
      extraInfo: expInfo, originPath: undefined,
      trialList: undefined,
      seed: undefined, name: 'SwasQnum'
    });
    psychoJS.experiment.addLoop(SwasQnum); // add the loop to the experiment
    currentLoop = SwasQnum;  // we're now the current loop
    
    // Schedule all the trials in the trialList:
    for (const thisSwasQnum of SwasQnum) {
      snapshot = SwasQnum.getSnapshot();
      SwasQnumLoopScheduler.add(importConditions(snapshot));
      SwasQnumLoopScheduler.add(swas1RoutineBegin(snapshot));
      SwasQnumLoopScheduler.add(swas1RoutineEachFrame());
      SwasQnumLoopScheduler.add(swas1RoutineEnd(snapshot));
      SwasQnumLoopScheduler.add(SwasQnumLoopEndIteration(SwasQnumLoopScheduler, snapshot));
    }
    
    return Scheduler.Event.NEXT;
  }
}


async function SwasQnumLoopEnd() {
  // terminate loop
  psychoJS.experiment.removeLoop(SwasQnum);
  // update the current loop from the ExperimentHandler
  if (psychoJS.experiment._unfinishedLoops.length>0)
    currentLoop = psychoJS.experiment._unfinishedLoops.at(-1);
  else
    currentLoop = psychoJS.experiment;  // so we use addData from the experiment
  return Scheduler.Event.NEXT;
}


function SwasQnumLoopEndIteration(scheduler, snapshot) {
  // ------Prepare for next entry------
  return async function () {
    if (typeof snapshot !== 'undefined') {
      // ------Check if user ended loop early------
      if (snapshot.finished) {
        // Check for and save orphaned data
        if (psychoJS.experiment.isEntryEmpty()) {
          psychoJS.experiment.nextEntry(snapshot);
        }
        scheduler.stop();
      } else {
        psychoJS.experiment.nextEntry(snapshot);
      }
    return Scheduler.Event.NEXT;
    }
  };
}


async function narrative_loopLoopEnd() {
  // terminate loop
  psychoJS.experiment.removeLoop(narrative_loop);
  // update the current loop from the ExperimentHandler
  if (psychoJS.experiment._unfinishedLoops.length>0)
    currentLoop = psychoJS.experiment._unfinishedLoops.at(-1);
  else
    currentLoop = psychoJS.experiment;  // so we use addData from the experiment
  return Scheduler.Event.NEXT;
}


function narrative_loopLoopEndIteration(scheduler, snapshot) {
  // ------Prepare for next entry------
  return async function () {
    if (typeof snapshot !== 'undefined') {
      // ------Check if user ended loop early------
      if (snapshot.finished) {
        // Check for and save orphaned data
        if (psychoJS.experiment.isEntryEmpty()) {
          psychoJS.experiment.nextEntry(snapshot);
        }
        scheduler.stop();
      } else {
        psychoJS.experiment.nextEntry(snapshot);
      }
    return Scheduler.Event.NEXT;
    }
  };
}


var _skip_aud_allKeys;
var trialComponents;
function trialRoutineBegin(snapshot) {
  return async function () {
    TrialHandler.fromSnapshot(snapshot); // ensure that .thisN vals are up to date
    
    //--- Prepare to start Routine 'trial' ---
    t = 0;
    trialClock.reset(); // clock
    frameN = -1;
    continueRoutine = true; // until we're told otherwise
    // update component parameters for each repeat
    psychoJS.experiment.addData('trial.started', globalClock.getTime());
    narrative_audio.setValue(narratives);
    narrative_audio.setVolume(1.0);
    open_book.setPos([0, 0]);
    open_book.setSize([0.2, 0.2]);
    open_book.setOri(0.0);
    open_book.setImage('open-book-clipart-13-760x760.png');
    skip_aud.keys = undefined;
    skip_aud.rt = undefined;
    _skip_aud_allKeys = [];
    // keep track of which components have finished
    trialComponents = [];
    trialComponents.push(narrative_audio);
    trialComponents.push(open_book);
    trialComponents.push(skip_aud);
    
    for (const thisComponent of trialComponents)
      if ('status' in thisComponent)
        thisComponent.status = PsychoJS.Status.NOT_STARTED;
    return Scheduler.Event.NEXT;
  }
}


function trialRoutineEachFrame() {
  return async function () {
    //--- Loop for each frame of Routine 'trial' ---
    // get current time
    t = trialClock.getTime();
    frameN = frameN + 1;// number of completed frames (so 0 is the first frame)
    // update/draw components on each frame
    // is it time to end the Routine? (based on condition)
    if (Boolean((narrative_audio.status == FINISHED))) {
        continueRoutine = false
    }
    // start/stop narrative_audio
    if (t >= 0.0 && narrative_audio.status === PsychoJS.Status.NOT_STARTED) {
      // keep track of start time/frame for later
      narrative_audio.tStart = t;  // (not accounting for frame time here)
      narrative_audio.frameNStart = frameN;  // exact frame index
      
      psychoJS.window.callOnFlip(function(){ narrative_audio.play(); });  // screen flip
      narrative_audio.status = PsychoJS.Status.STARTED;
    }
    if (t >= (narrative_audio.getDuration() + narrative_audio.tStart)     && narrative_audio.status === PsychoJS.Status.STARTED) {
      narrative_audio.stop();  // stop the sound (if longer than duration)
      narrative_audio.status = PsychoJS.Status.FINISHED;
    }
    
    // *open_book* updates
    if (t >= 0.0 && open_book.status === PsychoJS.Status.NOT_STARTED) {
      // keep track of start time/frame for later
      open_book.tStart = t;  // (not accounting for frame time here)
      open_book.frameNStart = frameN;  // exact frame index
      
      open_book.setAutoDraw(true);
    }
    
    
    // *skip_aud* updates
    if (t >= 0.0 && skip_aud.status === PsychoJS.Status.NOT_STARTED) {
      // keep track of start time/frame for later
      skip_aud.tStart = t;  // (not accounting for frame time here)
      skip_aud.frameNStart = frameN;  // exact frame index
      
      // keyboard checking is just starting
      psychoJS.window.callOnFlip(function() { skip_aud.clock.reset(); });  // t=0 on next screen flip
      psychoJS.window.callOnFlip(function() { skip_aud.start(); }); // start on screen flip
      psychoJS.window.callOnFlip(function() { skip_aud.clearEvents(); });
    }
    
    if (skip_aud.status === PsychoJS.Status.STARTED) {
      let theseKeys = skip_aud.getKeys({keyList: ['9', 'num_9'], waitRelease: false});
      _skip_aud_allKeys = _skip_aud_allKeys.concat(theseKeys);
      if (_skip_aud_allKeys.length > 0) {
        skip_aud.keys = _skip_aud_allKeys[_skip_aud_allKeys.length - 1].name;  // just the last key pressed
        skip_aud.rt = _skip_aud_allKeys[_skip_aud_allKeys.length - 1].rt;
        skip_aud.duration = _skip_aud_allKeys[_skip_aud_allKeys.length - 1].duration;
        // a response ends the routine
        continueRoutine = false;
      }
    }
    
    // check for quit (typically the Esc key)
    if (psychoJS.experiment.experimentEnded || psychoJS.eventManager.getKeys({keyList:['escape']}).length > 0) {
      return quitPsychoJS('The [Escape] key was pressed. Goodbye!', false);
    }
    
    // check if the Routine should terminate
    if (!continueRoutine) {  // a component has requested a forced-end of Routine
      return Scheduler.Event.NEXT;
    }
    
    continueRoutine = false;  // reverts to True if at least one component still running
    for (const thisComponent of trialComponents)
      if ('status' in thisComponent && thisComponent.status !== PsychoJS.Status.FINISHED) {
        continueRoutine = true;
        break;
      }
    
    // refresh the screen if continuing
    if (continueRoutine) {
      return Scheduler.Event.FLIP_REPEAT;
    } else {
      return Scheduler.Event.NEXT;
    }
  };
}


function trialRoutineEnd(snapshot) {
  return async function () {
    //--- Ending Routine 'trial' ---
    for (const thisComponent of trialComponents) {
      if (typeof thisComponent.setAutoDraw === 'function') {
        thisComponent.setAutoDraw(false);
      }
    }
    psychoJS.experiment.addData('trial.stopped', globalClock.getTime());
    narrative_audio.stop();  // ensure sound has stopped at end of Routine
    // update the trial handler
    if (currentLoop instanceof MultiStairHandler) {
      currentLoop.addResponse(skip_aud.corr, level);
    }
    psychoJS.experiment.addData('skip_aud.keys', skip_aud.keys);
    if (typeof skip_aud.keys !== 'undefined') {  // we had a response
        psychoJS.experiment.addData('skip_aud.rt', skip_aud.rt);
        psychoJS.experiment.addData('skip_aud.duration', skip_aud.duration);
        routineTimer.reset();
        }
    
    skip_aud.stop();
    // the Routine "trial" was not non-slip safe, so reset the non-slip timer
    routineTimer.reset();
    
    // Routines running outside a loop should always advance the datafile row
    if (currentLoop === psychoJS.experiment) {
      psychoJS.experiment.nextEntry(snapshot);
    }
    return Scheduler.Event.NEXT;
  }
}


var _key_resp_allKeys;
var pre_compComponents;
function pre_compRoutineBegin(snapshot) {
  return async function () {
    TrialHandler.fromSnapshot(snapshot); // ensure that .thisN vals are up to date
    
    //--- Prepare to start Routine 'pre_comp' ---
    t = 0;
    pre_compClock.reset(); // clock
    frameN = -1;
    continueRoutine = true; // until we're told otherwise
    // update component parameters for each repeat
    psychoJS.experiment.addData('pre_comp.started', globalClock.getTime());
    precomp.setText('We will now ask you some questions about the story you heard.\n\nPress Enter to Continue');
    key_resp.keys = undefined;
    key_resp.rt = undefined;
    _key_resp_allKeys = [];
    // keep track of which components have finished
    pre_compComponents = [];
    pre_compComponents.push(precomp);
    pre_compComponents.push(key_resp);
    
    for (const thisComponent of pre_compComponents)
      if ('status' in thisComponent)
        thisComponent.status = PsychoJS.Status.NOT_STARTED;
    return Scheduler.Event.NEXT;
  }
}


function pre_compRoutineEachFrame() {
  return async function () {
    //--- Loop for each frame of Routine 'pre_comp' ---
    // get current time
    t = pre_compClock.getTime();
    frameN = frameN + 1;// number of completed frames (so 0 is the first frame)
    // update/draw components on each frame
    
    // *precomp* updates
    if (t >= 0.0 && precomp.status === PsychoJS.Status.NOT_STARTED) {
      // keep track of start time/frame for later
      precomp.tStart = t;  // (not accounting for frame time here)
      precomp.frameNStart = frameN;  // exact frame index
      
      precomp.setAutoDraw(true);
    }
    
    
    // *key_resp* updates
    if (t >= 0.0 && key_resp.status === PsychoJS.Status.NOT_STARTED) {
      // keep track of start time/frame for later
      key_resp.tStart = t;  // (not accounting for frame time here)
      key_resp.frameNStart = frameN;  // exact frame index
      
      // keyboard checking is just starting
      psychoJS.window.callOnFlip(function() { key_resp.clock.reset(); });  // t=0 on next screen flip
      psychoJS.window.callOnFlip(function() { key_resp.start(); }); // start on screen flip
      psychoJS.window.callOnFlip(function() { key_resp.clearEvents(); });
    }
    
    if (key_resp.status === PsychoJS.Status.STARTED) {
      let theseKeys = key_resp.getKeys({keyList: ['enter', 'return'], waitRelease: false});
      _key_resp_allKeys = _key_resp_allKeys.concat(theseKeys);
      if (_key_resp_allKeys.length > 0) {
        key_resp.keys = _key_resp_allKeys[_key_resp_allKeys.length - 1].name;  // just the last key pressed
        key_resp.rt = _key_resp_allKeys[_key_resp_allKeys.length - 1].rt;
        key_resp.duration = _key_resp_allKeys[_key_resp_allKeys.length - 1].duration;
        // a response ends the routine
        continueRoutine = false;
      }
    }
    
    // check for quit (typically the Esc key)
    if (psychoJS.experiment.experimentEnded || psychoJS.eventManager.getKeys({keyList:['escape']}).length > 0) {
      return quitPsychoJS('The [Escape] key was pressed. Goodbye!', false);
    }
    
    // check if the Routine should terminate
    if (!continueRoutine) {  // a component has requested a forced-end of Routine
      return Scheduler.Event.NEXT;
    }
    
    continueRoutine = false;  // reverts to True if at least one component still running
    for (const thisComponent of pre_compComponents)
      if ('status' in thisComponent && thisComponent.status !== PsychoJS.Status.FINISHED) {
        continueRoutine = true;
        break;
      }
    
    // refresh the screen if continuing
    if (continueRoutine) {
      return Scheduler.Event.FLIP_REPEAT;
    } else {
      return Scheduler.Event.NEXT;
    }
  };
}


function pre_compRoutineEnd(snapshot) {
  return async function () {
    //--- Ending Routine 'pre_comp' ---
    for (const thisComponent of pre_compComponents) {
      if (typeof thisComponent.setAutoDraw === 'function') {
        thisComponent.setAutoDraw(false);
      }
    }
    psychoJS.experiment.addData('pre_comp.stopped', globalClock.getTime());
    // update the trial handler
    if (currentLoop instanceof MultiStairHandler) {
      currentLoop.addResponse(key_resp.corr, level);
    }
    psychoJS.experiment.addData('key_resp.keys', key_resp.keys);
    if (typeof key_resp.keys !== 'undefined') {  // we had a response
        psychoJS.experiment.addData('key_resp.rt', key_resp.rt);
        psychoJS.experiment.addData('key_resp.duration', key_resp.duration);
        routineTimer.reset();
        }
    
    key_resp.stop();
    // the Routine "pre_comp" was not non-slip safe, so reset the non-slip timer
    routineTimer.reset();
    
    // Routines running outside a loop should always advance the datafile row
    if (currentLoop === psychoJS.experiment) {
      psychoJS.experiment.nextEntry(snapshot);
    }
    return Scheduler.Event.NEXT;
  }
}


var _key_resp_q_1_allKeys;
var comp1Components;
function comp1RoutineBegin(snapshot) {
  return async function () {
    TrialHandler.fromSnapshot(snapshot); // ensure that .thisN vals are up to date
    
    //--- Prepare to start Routine 'comp1' ---
    t = 0;
    comp1Clock.reset(); // clock
    frameN = -1;
    continueRoutine = true; // until we're told otherwise
    // update component parameters for each repeat
    psychoJS.experiment.addData('comp1.started', globalClock.getTime());
    compq1.setText(eval(("CompQ" + Qnum.thisN.toString())));
    key_resp_q_1.keys = undefined;
    key_resp_q_1.rt = undefined;
    _key_resp_q_1_allKeys = [];
    // keep track of which components have finished
    comp1Components = [];
    comp1Components.push(compq1);
    comp1Components.push(key_resp_q_1);
    
    for (const thisComponent of comp1Components)
      if ('status' in thisComponent)
        thisComponent.status = PsychoJS.Status.NOT_STARTED;
    return Scheduler.Event.NEXT;
  }
}


function comp1RoutineEachFrame() {
  return async function () {
    //--- Loop for each frame of Routine 'comp1' ---
    // get current time
    t = comp1Clock.getTime();
    frameN = frameN + 1;// number of completed frames (so 0 is the first frame)
    // update/draw components on each frame
    
    // *compq1* updates
    if (t >= 0.0 && compq1.status === PsychoJS.Status.NOT_STARTED) {
      // keep track of start time/frame for later
      compq1.tStart = t;  // (not accounting for frame time here)
      compq1.frameNStart = frameN;  // exact frame index
      
      compq1.setAutoDraw(true);
    }
    
    
    // *key_resp_q_1* updates
    if (t >= 0.0 && key_resp_q_1.status === PsychoJS.Status.NOT_STARTED) {
      // keep track of start time/frame for later
      key_resp_q_1.tStart = t;  // (not accounting for frame time here)
      key_resp_q_1.frameNStart = frameN;  // exact frame index
      
      // keyboard checking is just starting
      psychoJS.window.callOnFlip(function() { key_resp_q_1.clock.reset(); });  // t=0 on next screen flip
      psychoJS.window.callOnFlip(function() { key_resp_q_1.start(); }); // start on screen flip
      psychoJS.window.callOnFlip(function() { key_resp_q_1.clearEvents(); });
    }
    
    if (key_resp_q_1.status === PsychoJS.Status.STARTED) {
      let theseKeys = key_resp_q_1.getKeys({keyList: ['1', '2', '3', '4', 'num_1', 'num_2', 'num_3', 'num_4'], waitRelease: false});
      _key_resp_q_1_allKeys = _key_resp_q_1_allKeys.concat(theseKeys);
      if (_key_resp_q_1_allKeys.length > 0) {
        key_resp_q_1.keys = _key_resp_q_1_allKeys[_key_resp_q_1_allKeys.length - 1].name;  // just the last key pressed
        key_resp_q_1.rt = _key_resp_q_1_allKeys[_key_resp_q_1_allKeys.length - 1].rt;
        key_resp_q_1.duration = _key_resp_q_1_allKeys[_key_resp_q_1_allKeys.length - 1].duration;
        // a response ends the routine
        continueRoutine = false;
      }
    }
    
    // check for quit (typically the Esc key)
    if (psychoJS.experiment.experimentEnded || psychoJS.eventManager.getKeys({keyList:['escape']}).length > 0) {
      return quitPsychoJS('The [Escape] key was pressed. Goodbye!', false);
    }
    
    // check if the Routine should terminate
    if (!continueRoutine) {  // a component has requested a forced-end of Routine
      return Scheduler.Event.NEXT;
    }
    
    continueRoutine = false;  // reverts to True if at least one component still running
    for (const thisComponent of comp1Components)
      if ('status' in thisComponent && thisComponent.status !== PsychoJS.Status.FINISHED) {
        continueRoutine = true;
        break;
      }
    
    // refresh the screen if continuing
    if (continueRoutine) {
      return Scheduler.Event.FLIP_REPEAT;
    } else {
      return Scheduler.Event.NEXT;
    }
  };
}


function comp1RoutineEnd(snapshot) {
  return async function () {
    //--- Ending Routine 'comp1' ---
    for (const thisComponent of comp1Components) {
      if (typeof thisComponent.setAutoDraw === 'function') {
        thisComponent.setAutoDraw(false);
      }
    }
    psychoJS.experiment.addData('comp1.stopped', globalClock.getTime());
    // update the trial handler
    if (currentLoop instanceof MultiStairHandler) {
      currentLoop.addResponse(key_resp_q_1.corr, level);
    }
    psychoJS.experiment.addData('key_resp_q_1.keys', key_resp_q_1.keys);
    if (typeof key_resp_q_1.keys !== 'undefined') {  // we had a response
        psychoJS.experiment.addData('key_resp_q_1.rt', key_resp_q_1.rt);
        psychoJS.experiment.addData('key_resp_q_1.duration', key_resp_q_1.duration);
        routineTimer.reset();
        }
    
    key_resp_q_1.stop();
    // the Routine "comp1" was not non-slip safe, so reset the non-slip timer
    routineTimer.reset();
    
    // Routines running outside a loop should always advance the datafile row
    if (currentLoop === psychoJS.experiment) {
      psychoJS.experiment.nextEntry(snapshot);
    }
    return Scheduler.Event.NEXT;
  }
}


var _key_resp_pre_swas_allKeys;
var pre_swasComponents;
function pre_swasRoutineBegin(snapshot) {
  return async function () {
    TrialHandler.fromSnapshot(snapshot); // ensure that .thisN vals are up to date
    
    //--- Prepare to start Routine 'pre_swas' ---
    t = 0;
    pre_swasClock.reset(); // clock
    frameN = -1;
    continueRoutine = true; // until we're told otherwise
    // update component parameters for each repeat
    psychoJS.experiment.addData('pre_swas.started', globalClock.getTime());
    preswas.setText('We will now ask how you felt when listening to the story. \nTry your best, there are no right or wrong answers\n\nPress Enter to Continue');
    key_resp_pre_swas.keys = undefined;
    key_resp_pre_swas.rt = undefined;
    _key_resp_pre_swas_allKeys = [];
    // keep track of which components have finished
    pre_swasComponents = [];
    pre_swasComponents.push(preswas);
    pre_swasComponents.push(key_resp_pre_swas);
    
    for (const thisComponent of pre_swasComponents)
      if ('status' in thisComponent)
        thisComponent.status = PsychoJS.Status.NOT_STARTED;
    return Scheduler.Event.NEXT;
  }
}


function pre_swasRoutineEachFrame() {
  return async function () {
    //--- Loop for each frame of Routine 'pre_swas' ---
    // get current time
    t = pre_swasClock.getTime();
    frameN = frameN + 1;// number of completed frames (so 0 is the first frame)
    // update/draw components on each frame
    
    // *preswas* updates
    if (t >= 0.0 && preswas.status === PsychoJS.Status.NOT_STARTED) {
      // keep track of start time/frame for later
      preswas.tStart = t;  // (not accounting for frame time here)
      preswas.frameNStart = frameN;  // exact frame index
      
      preswas.setAutoDraw(true);
    }
    
    
    // *key_resp_pre_swas* updates
    if (t >= 0.0 && key_resp_pre_swas.status === PsychoJS.Status.NOT_STARTED) {
      // keep track of start time/frame for later
      key_resp_pre_swas.tStart = t;  // (not accounting for frame time here)
      key_resp_pre_swas.frameNStart = frameN;  // exact frame index
      
      // keyboard checking is just starting
      psychoJS.window.callOnFlip(function() { key_resp_pre_swas.clock.reset(); });  // t=0 on next screen flip
      psychoJS.window.callOnFlip(function() { key_resp_pre_swas.start(); }); // start on screen flip
      psychoJS.window.callOnFlip(function() { key_resp_pre_swas.clearEvents(); });
    }
    
    if (key_resp_pre_swas.status === PsychoJS.Status.STARTED) {
      let theseKeys = key_resp_pre_swas.getKeys({keyList: ['enter', 'return'], waitRelease: false});
      _key_resp_pre_swas_allKeys = _key_resp_pre_swas_allKeys.concat(theseKeys);
      if (_key_resp_pre_swas_allKeys.length > 0) {
        key_resp_pre_swas.keys = _key_resp_pre_swas_allKeys[_key_resp_pre_swas_allKeys.length - 1].name;  // just the last key pressed
        key_resp_pre_swas.rt = _key_resp_pre_swas_allKeys[_key_resp_pre_swas_allKeys.length - 1].rt;
        key_resp_pre_swas.duration = _key_resp_pre_swas_allKeys[_key_resp_pre_swas_allKeys.length - 1].duration;
        // a response ends the routine
        continueRoutine = false;
      }
    }
    
    // check for quit (typically the Esc key)
    if (psychoJS.experiment.experimentEnded || psychoJS.eventManager.getKeys({keyList:['escape']}).length > 0) {
      return quitPsychoJS('The [Escape] key was pressed. Goodbye!', false);
    }
    
    // check if the Routine should terminate
    if (!continueRoutine) {  // a component has requested a forced-end of Routine
      return Scheduler.Event.NEXT;
    }
    
    continueRoutine = false;  // reverts to True if at least one component still running
    for (const thisComponent of pre_swasComponents)
      if ('status' in thisComponent && thisComponent.status !== PsychoJS.Status.FINISHED) {
        continueRoutine = true;
        break;
      }
    
    // refresh the screen if continuing
    if (continueRoutine) {
      return Scheduler.Event.FLIP_REPEAT;
    } else {
      return Scheduler.Event.NEXT;
    }
  };
}


function pre_swasRoutineEnd(snapshot) {
  return async function () {
    //--- Ending Routine 'pre_swas' ---
    for (const thisComponent of pre_swasComponents) {
      if (typeof thisComponent.setAutoDraw === 'function') {
        thisComponent.setAutoDraw(false);
      }
    }
    psychoJS.experiment.addData('pre_swas.stopped', globalClock.getTime());
    // update the trial handler
    if (currentLoop instanceof MultiStairHandler) {
      currentLoop.addResponse(key_resp_pre_swas.corr, level);
    }
    psychoJS.experiment.addData('key_resp_pre_swas.keys', key_resp_pre_swas.keys);
    if (typeof key_resp_pre_swas.keys !== 'undefined') {  // we had a response
        psychoJS.experiment.addData('key_resp_pre_swas.rt', key_resp_pre_swas.rt);
        psychoJS.experiment.addData('key_resp_pre_swas.duration', key_resp_pre_swas.duration);
        routineTimer.reset();
        }
    
    key_resp_pre_swas.stop();
    // the Routine "pre_swas" was not non-slip safe, so reset the non-slip timer
    routineTimer.reset();
    
    // Routines running outside a loop should always advance the datafile row
    if (currentLoop === psychoJS.experiment) {
      psychoJS.experiment.nextEntry(snapshot);
    }
    return Scheduler.Event.NEXT;
  }
}


var _key_resp_swas1_allKeys;
var swas1Components;
function swas1RoutineBegin(snapshot) {
  return async function () {
    TrialHandler.fromSnapshot(snapshot); // ensure that .thisN vals are up to date
    
    //--- Prepare to start Routine 'swas1' ---
    t = 0;
    swas1Clock.reset(); // clock
    frameN = -1;
    continueRoutine = true; // until we're told otherwise
    // update component parameters for each repeat
    psychoJS.experiment.addData('swas1.started', globalClock.getTime());
    swasQ_1.setText(eval(("swasQ" + SwasQnum.thisN.toString())));
    key_resp_swas1.keys = undefined;
    key_resp_swas1.rt = undefined;
    _key_resp_swas1_allKeys = [];
    // keep track of which components have finished
    swas1Components = [];
    swas1Components.push(swasQ_1);
    swas1Components.push(key_resp_swas1);
    
    for (const thisComponent of swas1Components)
      if ('status' in thisComponent)
        thisComponent.status = PsychoJS.Status.NOT_STARTED;
    return Scheduler.Event.NEXT;
  }
}


function swas1RoutineEachFrame() {
  return async function () {
    //--- Loop for each frame of Routine 'swas1' ---
    // get current time
    t = swas1Clock.getTime();
    frameN = frameN + 1;// number of completed frames (so 0 is the first frame)
    // update/draw components on each frame
    
    // *swasQ_1* updates
    if (t >= 0.0 && swasQ_1.status === PsychoJS.Status.NOT_STARTED) {
      // keep track of start time/frame for later
      swasQ_1.tStart = t;  // (not accounting for frame time here)
      swasQ_1.frameNStart = frameN;  // exact frame index
      
      swasQ_1.setAutoDraw(true);
    }
    
    
    // *key_resp_swas1* updates
    if (t >= 0.0 && key_resp_swas1.status === PsychoJS.Status.NOT_STARTED) {
      // keep track of start time/frame for later
      key_resp_swas1.tStart = t;  // (not accounting for frame time here)
      key_resp_swas1.frameNStart = frameN;  // exact frame index
      
      // keyboard checking is just starting
      psychoJS.window.callOnFlip(function() { key_resp_swas1.clock.reset(); });  // t=0 on next screen flip
      psychoJS.window.callOnFlip(function() { key_resp_swas1.start(); }); // start on screen flip
      psychoJS.window.callOnFlip(function() { key_resp_swas1.clearEvents(); });
    }
    
    if (key_resp_swas1.status === PsychoJS.Status.STARTED) {
      let theseKeys = key_resp_swas1.getKeys({keyList: ['1', '2', '3', '4', '5', 'num_1', 'num_2', 'num_3', 'num_4', 'num_5'], waitRelease: false});
      _key_resp_swas1_allKeys = _key_resp_swas1_allKeys.concat(theseKeys);
      if (_key_resp_swas1_allKeys.length > 0) {
        key_resp_swas1.keys = _key_resp_swas1_allKeys[_key_resp_swas1_allKeys.length - 1].name;  // just the last key pressed
        key_resp_swas1.rt = _key_resp_swas1_allKeys[_key_resp_swas1_allKeys.length - 1].rt;
        key_resp_swas1.duration = _key_resp_swas1_allKeys[_key_resp_swas1_allKeys.length - 1].duration;
        // a response ends the routine
        continueRoutine = false;
      }
    }
    
    // check for quit (typically the Esc key)
    if (psychoJS.experiment.experimentEnded || psychoJS.eventManager.getKeys({keyList:['escape']}).length > 0) {
      return quitPsychoJS('The [Escape] key was pressed. Goodbye!', false);
    }
    
    // check if the Routine should terminate
    if (!continueRoutine) {  // a component has requested a forced-end of Routine
      return Scheduler.Event.NEXT;
    }
    
    continueRoutine = false;  // reverts to True if at least one component still running
    for (const thisComponent of swas1Components)
      if ('status' in thisComponent && thisComponent.status !== PsychoJS.Status.FINISHED) {
        continueRoutine = true;
        break;
      }
    
    // refresh the screen if continuing
    if (continueRoutine) {
      return Scheduler.Event.FLIP_REPEAT;
    } else {
      return Scheduler.Event.NEXT;
    }
  };
}


function swas1RoutineEnd(snapshot) {
  return async function () {
    //--- Ending Routine 'swas1' ---
    for (const thisComponent of swas1Components) {
      if (typeof thisComponent.setAutoDraw === 'function') {
        thisComponent.setAutoDraw(false);
      }
    }
    psychoJS.experiment.addData('swas1.stopped', globalClock.getTime());
    // update the trial handler
    if (currentLoop instanceof MultiStairHandler) {
      currentLoop.addResponse(key_resp_swas1.corr, level);
    }
    psychoJS.experiment.addData('key_resp_swas1.keys', key_resp_swas1.keys);
    if (typeof key_resp_swas1.keys !== 'undefined') {  // we had a response
        psychoJS.experiment.addData('key_resp_swas1.rt', key_resp_swas1.rt);
        psychoJS.experiment.addData('key_resp_swas1.duration', key_resp_swas1.duration);
        routineTimer.reset();
        }
    
    key_resp_swas1.stop();
    // the Routine "swas1" was not non-slip safe, so reset the non-slip timer
    routineTimer.reset();
    
    // Routines running outside a loop should always advance the datafile row
    if (currentLoop === psychoJS.experiment) {
      psychoJS.experiment.nextEntry(snapshot);
    }
    return Scheduler.Event.NEXT;
  }
}


var _break_key_resp_allKeys;
var break_1Components;
function break_1RoutineBegin(snapshot) {
  return async function () {
    TrialHandler.fromSnapshot(snapshot); // ensure that .thisN vals are up to date
    
    //--- Prepare to start Routine 'break_1' ---
    t = 0;
    break_1Clock.reset(); // clock
    frameN = -1;
    continueRoutine = true; // until we're told otherwise
    // update component parameters for each repeat
    psychoJS.experiment.addData('break_1.started', globalClock.getTime());
    break_text.setText('You may now take a break if you wish.\n\nWhen you are ready to hear the next story, \nPress Enter');
    break_key_resp.keys = undefined;
    break_key_resp.rt = undefined;
    _break_key_resp_allKeys = [];
    // keep track of which components have finished
    break_1Components = [];
    break_1Components.push(break_text);
    break_1Components.push(break_key_resp);
    
    for (const thisComponent of break_1Components)
      if ('status' in thisComponent)
        thisComponent.status = PsychoJS.Status.NOT_STARTED;
    return Scheduler.Event.NEXT;
  }
}


function break_1RoutineEachFrame() {
  return async function () {
    //--- Loop for each frame of Routine 'break_1' ---
    // get current time
    t = break_1Clock.getTime();
    frameN = frameN + 1;// number of completed frames (so 0 is the first frame)
    // update/draw components on each frame
    
    // *break_text* updates
    if (t >= 0.0 && break_text.status === PsychoJS.Status.NOT_STARTED) {
      // keep track of start time/frame for later
      break_text.tStart = t;  // (not accounting for frame time here)
      break_text.frameNStart = frameN;  // exact frame index
      
      break_text.setAutoDraw(true);
    }
    
    
    // *break_key_resp* updates
    if (t >= 0.0 && break_key_resp.status === PsychoJS.Status.NOT_STARTED) {
      // keep track of start time/frame for later
      break_key_resp.tStart = t;  // (not accounting for frame time here)
      break_key_resp.frameNStart = frameN;  // exact frame index
      
      // keyboard checking is just starting
      psychoJS.window.callOnFlip(function() { break_key_resp.clock.reset(); });  // t=0 on next screen flip
      psychoJS.window.callOnFlip(function() { break_key_resp.start(); }); // start on screen flip
      psychoJS.window.callOnFlip(function() { break_key_resp.clearEvents(); });
    }
    
    if (break_key_resp.status === PsychoJS.Status.STARTED) {
      let theseKeys = break_key_resp.getKeys({keyList: ['enter', 'return'], waitRelease: false});
      _break_key_resp_allKeys = _break_key_resp_allKeys.concat(theseKeys);
      if (_break_key_resp_allKeys.length > 0) {
        break_key_resp.keys = _break_key_resp_allKeys[_break_key_resp_allKeys.length - 1].name;  // just the last key pressed
        break_key_resp.rt = _break_key_resp_allKeys[_break_key_resp_allKeys.length - 1].rt;
        break_key_resp.duration = _break_key_resp_allKeys[_break_key_resp_allKeys.length - 1].duration;
        // a response ends the routine
        continueRoutine = false;
      }
    }
    
    // check for quit (typically the Esc key)
    if (psychoJS.experiment.experimentEnded || psychoJS.eventManager.getKeys({keyList:['escape']}).length > 0) {
      return quitPsychoJS('The [Escape] key was pressed. Goodbye!', false);
    }
    
    // check if the Routine should terminate
    if (!continueRoutine) {  // a component has requested a forced-end of Routine
      return Scheduler.Event.NEXT;
    }
    
    continueRoutine = false;  // reverts to True if at least one component still running
    for (const thisComponent of break_1Components)
      if ('status' in thisComponent && thisComponent.status !== PsychoJS.Status.FINISHED) {
        continueRoutine = true;
        break;
      }
    
    // refresh the screen if continuing
    if (continueRoutine) {
      return Scheduler.Event.FLIP_REPEAT;
    } else {
      return Scheduler.Event.NEXT;
    }
  };
}


function break_1RoutineEnd(snapshot) {
  return async function () {
    //--- Ending Routine 'break_1' ---
    for (const thisComponent of break_1Components) {
      if (typeof thisComponent.setAutoDraw === 'function') {
        thisComponent.setAutoDraw(false);
      }
    }
    psychoJS.experiment.addData('break_1.stopped', globalClock.getTime());
    // update the trial handler
    if (currentLoop instanceof MultiStairHandler) {
      currentLoop.addResponse(break_key_resp.corr, level);
    }
    psychoJS.experiment.addData('break_key_resp.keys', break_key_resp.keys);
    if (typeof break_key_resp.keys !== 'undefined') {  // we had a response
        psychoJS.experiment.addData('break_key_resp.rt', break_key_resp.rt);
        psychoJS.experiment.addData('break_key_resp.duration', break_key_resp.duration);
        routineTimer.reset();
        }
    
    break_key_resp.stop();
    // the Routine "break_1" was not non-slip safe, so reset the non-slip timer
    routineTimer.reset();
    
    // Routines running outside a loop should always advance the datafile row
    if (currentLoop === psychoJS.experiment) {
      psychoJS.experiment.nextEntry(snapshot);
    }
    return Scheduler.Event.NEXT;
  }
}


var endComponents;
function endRoutineBegin(snapshot) {
  return async function () {
    TrialHandler.fromSnapshot(snapshot); // ensure that .thisN vals are up to date
    
    //--- Prepare to start Routine 'end' ---
    t = 0;
    endClock.reset(); // clock
    frameN = -1;
    continueRoutine = true; // until we're told otherwise
    routineTimer.add(10.000000);
    // update component parameters for each repeat
    psychoJS.experiment.addData('end.started', globalClock.getTime());
    // keep track of which components have finished
    endComponents = [];
    endComponents.push(end_text);
    
    for (const thisComponent of endComponents)
      if ('status' in thisComponent)
        thisComponent.status = PsychoJS.Status.NOT_STARTED;
    return Scheduler.Event.NEXT;
  }
}


var frameRemains;
function endRoutineEachFrame() {
  return async function () {
    //--- Loop for each frame of Routine 'end' ---
    // get current time
    t = endClock.getTime();
    frameN = frameN + 1;// number of completed frames (so 0 is the first frame)
    // update/draw components on each frame
    
    // *end_text* updates
    if (t >= 0.0 && end_text.status === PsychoJS.Status.NOT_STARTED) {
      // keep track of start time/frame for later
      end_text.tStart = t;  // (not accounting for frame time here)
      end_text.frameNStart = frameN;  // exact frame index
      
      end_text.setAutoDraw(true);
    }
    
    frameRemains = 0.0 + 10 - psychoJS.window.monitorFramePeriod * 0.75;  // most of one frame period left
    if (end_text.status === PsychoJS.Status.STARTED && t >= frameRemains) {
      end_text.setAutoDraw(false);
    }
    
    // check for quit (typically the Esc key)
    if (psychoJS.experiment.experimentEnded || psychoJS.eventManager.getKeys({keyList:['escape']}).length > 0) {
      return quitPsychoJS('The [Escape] key was pressed. Goodbye!', false);
    }
    
    // check if the Routine should terminate
    if (!continueRoutine) {  // a component has requested a forced-end of Routine
      return Scheduler.Event.NEXT;
    }
    
    continueRoutine = false;  // reverts to True if at least one component still running
    for (const thisComponent of endComponents)
      if ('status' in thisComponent && thisComponent.status !== PsychoJS.Status.FINISHED) {
        continueRoutine = true;
        break;
      }
    
    // refresh the screen if continuing
    if (continueRoutine && routineTimer.getTime() > 0) {
      return Scheduler.Event.FLIP_REPEAT;
    } else {
      return Scheduler.Event.NEXT;
    }
  };
}


function endRoutineEnd(snapshot) {
  return async function () {
    //--- Ending Routine 'end' ---
    for (const thisComponent of endComponents) {
      if (typeof thisComponent.setAutoDraw === 'function') {
        thisComponent.setAutoDraw(false);
      }
    }
    psychoJS.experiment.addData('end.stopped', globalClock.getTime());
    // Routines running outside a loop should always advance the datafile row
    if (currentLoop === psychoJS.experiment) {
      psychoJS.experiment.nextEntry(snapshot);
    }
    return Scheduler.Event.NEXT;
  }
}


function importConditions(currentLoop) {
  return async function () {
    psychoJS.importAttributes(currentLoop.getCurrentTrial());
    return Scheduler.Event.NEXT;
    };
}


async function quitPsychoJS(message, isCompleted) {
  // Check for and save orphaned data
  if (psychoJS.experiment.isEntryEmpty()) {
    psychoJS.experiment.nextEntry();
  }
  psychoJS.window.close();
  psychoJS.quit({message: message, isCompleted: isCompleted});
  
  return Scheduler.Event.QUIT;
}
