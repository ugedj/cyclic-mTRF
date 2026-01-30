#!/usr/bin/env python
# -*- coding: utf-8 -*-
"""
This experiment was created using PsychoPy3 Experiment Builder (v2024.1.5),
    on March 14, 2025, at 15:30
If you publish work using this script the most relevant publication is:

    Peirce J, Gray JR, Simpson S, MacAskill M, Höchenberger R, Sogo H, Kastman E, Lindeløv JK. (2019) 
        PsychoPy2: Experiments in behavior made easy Behav Res 51: 195. 
        https://doi.org/10.3758/s13428-018-01193-y

"""

import psychopy
psychopy.useVersion('2024.1.5')


# --- Import packages ---
from psychopy import locale_setup
from psychopy import prefs
from psychopy import plugins
plugins.activatePlugins()
from psychopy import sound, gui, visual, core, data, event, logging, clock, colors, layout, hardware, iohub
from psychopy.tools import environmenttools
from psychopy.constants import (NOT_STARTED, STARTED, PLAYING, PAUSED,
                                STOPPED, FINISHED, PRESSED, RELEASED, FOREVER, priority)

import numpy as np  # whole numpy lib is available, prepend 'np.'
from numpy import (sin, cos, tan, log, log10, pi, average,
                   sqrt, std, deg2rad, rad2deg, linspace, asarray)
from numpy.random import random, randint, normal, shuffle, choice as randchoice
import os  # handy system and path functions
import sys  # to get file system encoding

import psychopy.iohub as io
from psychopy.hardware import keyboard

# --- Setup global variables (available in all functions) ---
# create a device manager to handle hardware (keyboards, mice, mirophones, speakers, etc.)
deviceManager = hardware.DeviceManager()
# ensure that relative paths start from the same directory as this script
_thisDir = os.path.dirname(os.path.abspath(__file__))
# store info about the experiment session
psychopyVersion = '2024.1.5'
expName = 'NarEng_11.20'  # from the Builder filename that created this script
# information about this experiment
expInfo = {
    'participant': f"{randint(0, 999999):06.0f}",
    'date|hid': data.getDateStr(),
    'expName|hid': expName,
    'psychopyVersion|hid': psychopyVersion,
}

# --- Define some variables which will change depending on pilot mode ---
'''
To run in pilot mode, either use the run/pilot toggle in Builder, Coder and Runner, 
or run the experiment with `--pilot` as an argument. To change what pilot 
#mode does, check out the 'Pilot mode' tab in preferences.
'''
# work out from system args whether we are running in pilot mode
PILOTING = core.setPilotModeFromArgs()
# start off with values from experiment settings
_fullScr = True
_winSize = [1920, 1080]
_loggingLevel = logging.getLevel('exp')
# if in pilot mode, apply overrides according to preferences
if PILOTING:
    # force windowed mode
    if prefs.piloting['forceWindowed']:
        _fullScr = False
        # set window size
        _winSize = prefs.piloting['forcedWindowSize']
    # override logging level
    _loggingLevel = logging.getLevel(
        prefs.piloting['pilotLoggingLevel']
    )

def showExpInfoDlg(expInfo):
    """
    Show participant info dialog.
    Parameters
    ==========
    expInfo : dict
        Information about this experiment.
    
    Returns
    ==========
    dict
        Information about this experiment.
    """
    # show participant info dialog
    dlg = gui.DlgFromDict(
        dictionary=expInfo, sortKeys=False, title=expName, alwaysOnTop=True
    )
    if dlg.OK == False:
        core.quit()  # user pressed cancel
    # return expInfo
    return expInfo


def setupData(expInfo, dataDir=None):
    """
    Make an ExperimentHandler to handle trials and saving.
    
    Parameters
    ==========
    expInfo : dict
        Information about this experiment, created by the `setupExpInfo` function.
    dataDir : Path, str or None
        Folder to save the data to, leave as None to create a folder in the current directory.    
    Returns
    ==========
    psychopy.data.ExperimentHandler
        Handler object for this experiment, contains the data to save and information about 
        where to save it to.
    """
    # remove dialog-specific syntax from expInfo
    for key, val in expInfo.copy().items():
        newKey, _ = data.utils.parsePipeSyntax(key)
        expInfo[newKey] = expInfo.pop(key)
    
    # data file name stem = absolute path + name; later add .psyexp, .csv, .log, etc
    if dataDir is None:
        dataDir = _thisDir
    filename = u'data/%s_%s_%s' % (expInfo['participant'], expName, expInfo['date'])
    # make sure filename is relative to dataDir
    if os.path.isabs(filename):
        dataDir = os.path.commonprefix([dataDir, filename])
        filename = os.path.relpath(filename, dataDir)
    
    # an ExperimentHandler isn't essential but helps with data saving
    thisExp = data.ExperimentHandler(
        name=expName, version='',
        extraInfo=expInfo, runtimeInfo=None,
        originPath='C:\\Users\\VisionLab\\Documents\\Sarah_JoanisseLab\\Narrative Task_6 stories\\NarEng_11.20.py',
        savePickle=True, saveWideText=True,
        dataFileName=dataDir + os.sep + filename, sortColumns='time'
    )
    thisExp.setPriority('thisRow.t', priority.CRITICAL)
    thisExp.setPriority('expName', priority.LOW)
    # return experiment handler
    return thisExp


def setupLogging(filename):
    """
    Setup a log file and tell it what level to log at.
    
    Parameters
    ==========
    filename : str or pathlib.Path
        Filename to save log file and data files as, doesn't need an extension.
    
    Returns
    ==========
    psychopy.logging.LogFile
        Text stream to receive inputs from the logging system.
    """
    # this outputs to the screen, not a file
    logging.console.setLevel(_loggingLevel)
    # save a log file for detail verbose info
    logFile = logging.LogFile(filename+'.log', level=_loggingLevel)
    
    return logFile


def setupWindow(expInfo=None, win=None):
    """
    Setup the Window
    
    Parameters
    ==========
    expInfo : dict
        Information about this experiment, created by the `setupExpInfo` function.
    win : psychopy.visual.Window
        Window to setup - leave as None to create a new window.
    
    Returns
    ==========
    psychopy.visual.Window
        Window in which to run this experiment.
    """
    if PILOTING:
        logging.debug('Fullscreen settings ignored as running in pilot mode.')
    
    if win is None:
        # if not given a window to setup, make one
        win = visual.Window(
            size=_winSize, fullscr=_fullScr, screen=0,
            winType='pyglet', allowStencil=False,
            monitor='testMonitor', color=[0,0,0], colorSpace='rgb',
            backgroundImage='', backgroundFit='none',
            blendMode='avg', useFBO=True,
            units='height', 
            checkTiming=False  # we're going to do this ourselves in a moment
        )
    else:
        # if we have a window, just set the attributes which are safe to set
        win.color = [0,0,0]
        win.colorSpace = 'rgb'
        win.backgroundImage = ''
        win.backgroundFit = 'none'
        win.units = 'height'
    if expInfo is not None:
        # get/measure frame rate if not already in expInfo
        if win._monitorFrameRate is None:
            win.getActualFrameRate(infoMsg='Attempting to measure frame rate of screen, please wait...')
        expInfo['frameRate'] = win._monitorFrameRate
    win.mouseVisible = False
    win.hideMessage()
    # show a visual indicator if we're in piloting mode
    if PILOTING and prefs.piloting['showPilotingIndicator']:
        win.showPilotingIndicator()
    
    return win


def setupDevices(expInfo, thisExp, win):
    """
    Setup whatever devices are available (mouse, keyboard, speaker, eyetracker, etc.) and add them to 
    the device manager (deviceManager)
    
    Parameters
    ==========
    expInfo : dict
        Information about this experiment, created by the `setupExpInfo` function.
    thisExp : psychopy.data.ExperimentHandler
        Handler object for this experiment, contains the data to save and information about 
        where to save it to.
    win : psychopy.visual.Window
        Window in which to run this experiment.
    Returns
    ==========
    bool
        True if completed successfully.
    """
    # --- Setup input devices ---
    ioConfig = {}
    
    # Setup iohub keyboard
    ioConfig['Keyboard'] = dict(use_keymap='psychopy')
    
    ioSession = '1'
    if 'session' in expInfo:
        ioSession = str(expInfo['session'])
    ioServer = io.launchHubServer(window=win, **ioConfig)
    # store ioServer object in the device manager
    deviceManager.ioServer = ioServer
    
    # create a default keyboard (e.g. to check for escape)
    if deviceManager.getDevice('defaultKeyboard') is None:
        deviceManager.addDevice(
            deviceClass='keyboard', deviceName='defaultKeyboard', backend='iohub'
        )
    if deviceManager.getDevice('key_resp_ins_1') is None:
        # initialise key_resp_ins_1
        key_resp_ins_1 = deviceManager.addDevice(
            deviceClass='keyboard',
            deviceName='key_resp_ins_1',
        )
    if deviceManager.getDevice('key_resp_ins_2') is None:
        # initialise key_resp_ins_2
        key_resp_ins_2 = deviceManager.addDevice(
            deviceClass='keyboard',
            deviceName='key_resp_ins_2',
        )
    if deviceManager.getDevice('key_resp_ins_4') is None:
        # initialise key_resp_ins_4
        key_resp_ins_4 = deviceManager.addDevice(
            deviceClass='keyboard',
            deviceName='key_resp_ins_4',
        )
    # create speaker 'narrative_audio'
    deviceManager.addDevice(
        deviceName='narrative_audio',
        deviceClass='psychopy.hardware.speaker.SpeakerDevice',
        index=-1
    )
    if deviceManager.getDevice('skip_aud') is None:
        # initialise skip_aud
        skip_aud = deviceManager.addDevice(
            deviceClass='keyboard',
            deviceName='skip_aud',
        )
    if deviceManager.getDevice('key_resp') is None:
        # initialise key_resp
        key_resp = deviceManager.addDevice(
            deviceClass='keyboard',
            deviceName='key_resp',
        )
    if deviceManager.getDevice('key_resp_q_1') is None:
        # initialise key_resp_q_1
        key_resp_q_1 = deviceManager.addDevice(
            deviceClass='keyboard',
            deviceName='key_resp_q_1',
        )
    if deviceManager.getDevice('key_resp_pre_swas') is None:
        # initialise key_resp_pre_swas
        key_resp_pre_swas = deviceManager.addDevice(
            deviceClass='keyboard',
            deviceName='key_resp_pre_swas',
        )
    if deviceManager.getDevice('key_resp_swas1') is None:
        # initialise key_resp_swas1
        key_resp_swas1 = deviceManager.addDevice(
            deviceClass='keyboard',
            deviceName='key_resp_swas1',
        )
    if deviceManager.getDevice('break_key_resp') is None:
        # initialise break_key_resp
        break_key_resp = deviceManager.addDevice(
            deviceClass='keyboard',
            deviceName='break_key_resp',
        )
    # return True if completed successfully
    return True

def pauseExperiment(thisExp, win=None, timers=[], playbackComponents=[]):
    """
    Pause this experiment, preventing the flow from advancing to the next routine until resumed.
    
    Parameters
    ==========
    thisExp : psychopy.data.ExperimentHandler
        Handler object for this experiment, contains the data to save and information about 
        where to save it to.
    win : psychopy.visual.Window
        Window for this experiment.
    timers : list, tuple
        List of timers to reset once pausing is finished.
    playbackComponents : list, tuple
        List of any components with a `pause` method which need to be paused.
    """
    # if we are not paused, do nothing
    if thisExp.status != PAUSED:
        return
    
    # pause any playback components
    for comp in playbackComponents:
        comp.pause()
    # prevent components from auto-drawing
    win.stashAutoDraw()
    # make sure we have a keyboard
    defaultKeyboard = deviceManager.getDevice('defaultKeyboard')
    if defaultKeyboard is None:
        defaultKeyboard = deviceManager.addKeyboard(
            deviceClass='keyboard',
            deviceName='defaultKeyboard',
            backend='ioHub',
        )
    # run a while loop while we wait to unpause
    while thisExp.status == PAUSED:
        # check for quit (typically the Esc key)
        if defaultKeyboard.getKeys(keyList=['escape']):
            endExperiment(thisExp, win=win)
        # flip the screen
        win.flip()
    # if stop was requested while paused, quit
    if thisExp.status == FINISHED:
        endExperiment(thisExp, win=win)
    # resume any playback components
    for comp in playbackComponents:
        comp.play()
    # restore auto-drawn components
    win.retrieveAutoDraw()
    # reset any timers
    for timer in timers:
        timer.reset()


def run(expInfo, thisExp, win, globalClock=None, thisSession=None):
    """
    Run the experiment flow.
    
    Parameters
    ==========
    expInfo : dict
        Information about this experiment, created by the `setupExpInfo` function.
    thisExp : psychopy.data.ExperimentHandler
        Handler object for this experiment, contains the data to save and information about 
        where to save it to.
    psychopy.visual.Window
        Window in which to run this experiment.
    globalClock : psychopy.core.clock.Clock or None
        Clock to get global time from - supply None to make a new one.
    thisSession : psychopy.session.Session or None
        Handle of the Session object this experiment is being run from, if any.
    """
    # mark experiment as started
    thisExp.status = STARTED
    # make sure variables created by exec are available globally
    exec = environmenttools.setExecEnvironment(globals())
    # get device handles from dict of input devices
    ioServer = deviceManager.ioServer
    # get/create a default keyboard (e.g. to check for escape)
    defaultKeyboard = deviceManager.getDevice('defaultKeyboard')
    if defaultKeyboard is None:
        deviceManager.addDevice(
            deviceClass='keyboard', deviceName='defaultKeyboard', backend='ioHub'
        )
    eyetracker = deviceManager.getDevice('eyetracker')
    # make sure we're running in the directory for this experiment
    os.chdir(_thisDir)
    # get filename from ExperimentHandler for convenience
    filename = thisExp.dataFileName
    frameTolerance = 0.001  # how close to onset before 'same' frame
    endExpNow = False  # flag for 'escape' or other condition => quit the exp
    # get frame duration from frame rate in expInfo
    if 'frameRate' in expInfo and expInfo['frameRate'] is not None:
        frameDur = 1.0 / round(expInfo['frameRate'])
    else:
        frameDur = 1.0 / 60.0  # could not measure, so guess
    
    # Start Code - component code to be run after the window creation
    
    # --- Initialize components for Routine "instruct_1" ---
    ins_1 = visual.TextStim(win=win, name='ins_1',
        text='Welcome to our experiment!\n\nThank you for coming today to listen to our stories and answer some questions.\n\nPress Enter to Continue',
        font='Open Sans',
        pos=(0, 0), height=0.05, wrapWidth=None, ori=0.0, 
        color='white', colorSpace='rgb', opacity=None, 
        languageStyle='LTR',
        depth=0.0);
    key_resp_ins_1 = keyboard.Keyboard(deviceName='key_resp_ins_1')
    
    # --- Initialize components for Routine "instruct_2" ---
    ins_2 = visual.TextStim(win=win, name='ins_2',
        text='In this task, you will hear 3 stories,\nthen you will ask to answer some questions about the story you heard.\n\nPress Enter to Continue',
        font='Open Sans',
        pos=(0, 0), height=0.05, wrapWidth=None, ori=0.0, 
        color='white', colorSpace='rgb', opacity=None, 
        languageStyle='LTR',
        depth=0.0);
    key_resp_ins_2 = keyboard.Keyboard(deviceName='key_resp_ins_2')
    
    # --- Initialize components for Routine "instruct_4" ---
    ins_4 = visual.TextStim(win=win, name='ins_4',
        text='Try your best not to move and look at the book as best as you can.\n\nWhen you are ready to start the first story, press Enter',
        font='Open Sans',
        pos=(0, 0), height=0.05, wrapWidth=None, ori=0.0, 
        color='white', colorSpace='rgb', opacity=None, 
        languageStyle='LTR',
        depth=0.0);
    key_resp_ins_4 = keyboard.Keyboard(deviceName='key_resp_ins_4')
    
    # --- Initialize components for Routine "trial" ---
    narrative_audio = sound.Sound(
        'A', 
        secs=-1, 
        stereo=True, 
        hamming=True, 
        speaker='narrative_audio',    name='narrative_audio'
    )
    narrative_audio.setVolume(1.0)
    open_book = visual.ImageStim(
        win=win,
        name='open_book', 
        image='default.png', mask=None, anchor='center',
        ori=1.0, pos=[0,0], size=1.0,
        color=[1,1,1], colorSpace='rgb', opacity=None,
        flipHoriz=False, flipVert=False,
        texRes=128.0, interpolate=True, depth=-1.0)
    # Run 'Begin Experiment' code from code
    import pyxid2 as pyxid
    import time
    
    devices = pyxid.get_xid_devices()
    if len(devices) > 0:
        d = devices[0]
        print(d)
        d.init_device()
        d.set_pulse_duration(10)
    else:
        print("No XID devices found")
    skip_aud = keyboard.Keyboard(deviceName='skip_aud')
    
    # --- Initialize components for Routine "pre_comp" ---
    precomp = visual.TextStim(win=win, name='precomp',
        text='',
        font='Open Sans',
        pos=(0, 0), height=0.05, wrapWidth=None, ori=0.0, 
        color='white', colorSpace='rgb', opacity=None, 
        languageStyle='LTR',
        depth=0.0);
    key_resp = keyboard.Keyboard(deviceName='key_resp')
    
    # --- Initialize components for Routine "comp1" ---
    compq1 = visual.TextStim(win=win, name='compq1',
        text='',
        font='Open Sans',
        pos=(0, 0), height=0.05, wrapWidth=None, ori=0.0, 
        color='white', colorSpace='rgb', opacity=None, 
        languageStyle='LTR',
        depth=0.0);
    key_resp_q_1 = keyboard.Keyboard(deviceName='key_resp_q_1')
    
    # --- Initialize components for Routine "pre_swas" ---
    preswas = visual.TextStim(win=win, name='preswas',
        text='',
        font='Open Sans',
        pos=(0, 0), height=0.05, wrapWidth=None, ori=0.0, 
        color='white', colorSpace='rgb', opacity=None, 
        languageStyle='LTR',
        depth=0.0);
    key_resp_pre_swas = keyboard.Keyboard(deviceName='key_resp_pre_swas')
    
    # --- Initialize components for Routine "swas1" ---
    swasQ_1 = visual.TextStim(win=win, name='swasQ_1',
        text='',
        font='Open Sans',
        pos=(0, 0), height=0.05, wrapWidth=None, ori=0.0, 
        color='white', colorSpace='rgb', opacity=None, 
        languageStyle='LTR',
        depth=0.0);
    key_resp_swas1 = keyboard.Keyboard(deviceName='key_resp_swas1')
    
    # --- Initialize components for Routine "break_1" ---
    break_text = visual.TextStim(win=win, name='break_text',
        text='',
        font='Open Sans',
        pos=(0, 0), height=0.05, wrapWidth=None, ori=0.0, 
        color='white', colorSpace='rgb', opacity=None, 
        languageStyle='LTR',
        depth=0.0);
    break_key_resp = keyboard.Keyboard(deviceName='break_key_resp')
    
    # --- Initialize components for Routine "end" ---
    end_text = visual.TextStim(win=win, name='end_text',
        text='Thank you!\n\nAn experimenter will come shortly.',
        font='Open Sans',
        pos=(0, 0), height=0.05, wrapWidth=None, ori=0.0, 
        color='white', colorSpace='rgb', opacity=None, 
        languageStyle='LTR',
        depth=0.0);
    
    # create some handy timers
    
    # global clock to track the time since experiment started
    if globalClock is None:
        # create a clock if not given one
        globalClock = core.Clock()
    if isinstance(globalClock, str):
        # if given a string, make a clock accoridng to it
        if globalClock == 'float':
            # get timestamps as a simple value
            globalClock = core.Clock(format='float')
        elif globalClock == 'iso':
            # get timestamps in ISO format
            globalClock = core.Clock(format='%Y-%m-%d_%H:%M:%S.%f%z')
        else:
            # get timestamps in a custom format
            globalClock = core.Clock(format=globalClock)
    if ioServer is not None:
        ioServer.syncClock(globalClock)
    logging.setDefaultClock(globalClock)
    # routine timer to track time remaining of each (possibly non-slip) routine
    routineTimer = core.Clock()
    win.flip()  # flip window to reset last flip timer
    # store the exact time the global clock started
    expInfo['expStart'] = data.getDateStr(
        format='%Y-%m-%d %Hh%M.%S.%f %z', fractionalSecondDigits=6
    )
    
    # --- Prepare to start Routine "instruct_1" ---
    continueRoutine = True
    # update component parameters for each repeat
    thisExp.addData('instruct_1.started', globalClock.getTime(format='float'))
    # create starting attributes for key_resp_ins_1
    key_resp_ins_1.keys = []
    key_resp_ins_1.rt = []
    _key_resp_ins_1_allKeys = []
    # keep track of which components have finished
    instruct_1Components = [ins_1, key_resp_ins_1]
    for thisComponent in instruct_1Components:
        thisComponent.tStart = None
        thisComponent.tStop = None
        thisComponent.tStartRefresh = None
        thisComponent.tStopRefresh = None
        if hasattr(thisComponent, 'status'):
            thisComponent.status = NOT_STARTED
    # reset timers
    t = 0
    _timeToFirstFrame = win.getFutureFlipTime(clock="now")
    frameN = -1
    
    # --- Run Routine "instruct_1" ---
    routineForceEnded = not continueRoutine
    while continueRoutine:
        # get current time
        t = routineTimer.getTime()
        tThisFlip = win.getFutureFlipTime(clock=routineTimer)
        tThisFlipGlobal = win.getFutureFlipTime(clock=None)
        frameN = frameN + 1  # number of completed frames (so 0 is the first frame)
        # update/draw components on each frame
        
        # *ins_1* updates
        
        # if ins_1 is starting this frame...
        if ins_1.status == NOT_STARTED and tThisFlip >= 0.0-frameTolerance:
            # keep track of start time/frame for later
            ins_1.frameNStart = frameN  # exact frame index
            ins_1.tStart = t  # local t and not account for scr refresh
            ins_1.tStartRefresh = tThisFlipGlobal  # on global time
            win.timeOnFlip(ins_1, 'tStartRefresh')  # time at next scr refresh
            # add timestamp to datafile
            thisExp.timestampOnFlip(win, 'ins_1.started')
            # update status
            ins_1.status = STARTED
            ins_1.setAutoDraw(True)
        
        # if ins_1 is active this frame...
        if ins_1.status == STARTED:
            # update params
            pass
        
        # *key_resp_ins_1* updates
        waitOnFlip = False
        
        # if key_resp_ins_1 is starting this frame...
        if key_resp_ins_1.status == NOT_STARTED and tThisFlip >= 0.0-frameTolerance:
            # keep track of start time/frame for later
            key_resp_ins_1.frameNStart = frameN  # exact frame index
            key_resp_ins_1.tStart = t  # local t and not account for scr refresh
            key_resp_ins_1.tStartRefresh = tThisFlipGlobal  # on global time
            win.timeOnFlip(key_resp_ins_1, 'tStartRefresh')  # time at next scr refresh
            # add timestamp to datafile
            thisExp.timestampOnFlip(win, 'key_resp_ins_1.started')
            # update status
            key_resp_ins_1.status = STARTED
            # keyboard checking is just starting
            waitOnFlip = True
            win.callOnFlip(key_resp_ins_1.clock.reset)  # t=0 on next screen flip
            win.callOnFlip(key_resp_ins_1.clearEvents, eventType='keyboard')  # clear events on next screen flip
        if key_resp_ins_1.status == STARTED and not waitOnFlip:
            theseKeys = key_resp_ins_1.getKeys(keyList=['enter','return'], ignoreKeys=["escape"], waitRelease=False)
            _key_resp_ins_1_allKeys.extend(theseKeys)
            if len(_key_resp_ins_1_allKeys):
                key_resp_ins_1.keys = _key_resp_ins_1_allKeys[-1].name  # just the last key pressed
                key_resp_ins_1.rt = _key_resp_ins_1_allKeys[-1].rt
                key_resp_ins_1.duration = _key_resp_ins_1_allKeys[-1].duration
                # a response ends the routine
                continueRoutine = False
        
        # check for quit (typically the Esc key)
        if defaultKeyboard.getKeys(keyList=["escape"]):
            thisExp.status = FINISHED
        if thisExp.status == FINISHED or endExpNow:
            endExperiment(thisExp, win=win)
            return
        
        # check if all components have finished
        if not continueRoutine:  # a component has requested a forced-end of Routine
            routineForceEnded = True
            break
        continueRoutine = False  # will revert to True if at least one component still running
        for thisComponent in instruct_1Components:
            if hasattr(thisComponent, "status") and thisComponent.status != FINISHED:
                continueRoutine = True
                break  # at least one component has not yet finished
        
        # refresh the screen
        if continueRoutine:  # don't flip if this routine is over or we'll get a blank screen
            win.flip()
    
    # --- Ending Routine "instruct_1" ---
    for thisComponent in instruct_1Components:
        if hasattr(thisComponent, "setAutoDraw"):
            thisComponent.setAutoDraw(False)
    thisExp.addData('instruct_1.stopped', globalClock.getTime(format='float'))
    # check responses
    if key_resp_ins_1.keys in ['', [], None]:  # No response was made
        key_resp_ins_1.keys = None
    thisExp.addData('key_resp_ins_1.keys',key_resp_ins_1.keys)
    if key_resp_ins_1.keys != None:  # we had a response
        thisExp.addData('key_resp_ins_1.rt', key_resp_ins_1.rt)
        thisExp.addData('key_resp_ins_1.duration', key_resp_ins_1.duration)
    thisExp.nextEntry()
    # the Routine "instruct_1" was not non-slip safe, so reset the non-slip timer
    routineTimer.reset()
    
    # --- Prepare to start Routine "instruct_2" ---
    continueRoutine = True
    # update component parameters for each repeat
    thisExp.addData('instruct_2.started', globalClock.getTime(format='float'))
    # create starting attributes for key_resp_ins_2
    key_resp_ins_2.keys = []
    key_resp_ins_2.rt = []
    _key_resp_ins_2_allKeys = []
    # keep track of which components have finished
    instruct_2Components = [ins_2, key_resp_ins_2]
    for thisComponent in instruct_2Components:
        thisComponent.tStart = None
        thisComponent.tStop = None
        thisComponent.tStartRefresh = None
        thisComponent.tStopRefresh = None
        if hasattr(thisComponent, 'status'):
            thisComponent.status = NOT_STARTED
    # reset timers
    t = 0
    _timeToFirstFrame = win.getFutureFlipTime(clock="now")
    frameN = -1
    
    # --- Run Routine "instruct_2" ---
    routineForceEnded = not continueRoutine
    while continueRoutine:
        # get current time
        t = routineTimer.getTime()
        tThisFlip = win.getFutureFlipTime(clock=routineTimer)
        tThisFlipGlobal = win.getFutureFlipTime(clock=None)
        frameN = frameN + 1  # number of completed frames (so 0 is the first frame)
        # update/draw components on each frame
        
        # *ins_2* updates
        
        # if ins_2 is starting this frame...
        if ins_2.status == NOT_STARTED and tThisFlip >= 0.0-frameTolerance:
            # keep track of start time/frame for later
            ins_2.frameNStart = frameN  # exact frame index
            ins_2.tStart = t  # local t and not account for scr refresh
            ins_2.tStartRefresh = tThisFlipGlobal  # on global time
            win.timeOnFlip(ins_2, 'tStartRefresh')  # time at next scr refresh
            # add timestamp to datafile
            thisExp.timestampOnFlip(win, 'ins_2.started')
            # update status
            ins_2.status = STARTED
            ins_2.setAutoDraw(True)
        
        # if ins_2 is active this frame...
        if ins_2.status == STARTED:
            # update params
            pass
        
        # *key_resp_ins_2* updates
        waitOnFlip = False
        
        # if key_resp_ins_2 is starting this frame...
        if key_resp_ins_2.status == NOT_STARTED and tThisFlip >= 0.0-frameTolerance:
            # keep track of start time/frame for later
            key_resp_ins_2.frameNStart = frameN  # exact frame index
            key_resp_ins_2.tStart = t  # local t and not account for scr refresh
            key_resp_ins_2.tStartRefresh = tThisFlipGlobal  # on global time
            win.timeOnFlip(key_resp_ins_2, 'tStartRefresh')  # time at next scr refresh
            # add timestamp to datafile
            thisExp.timestampOnFlip(win, 'key_resp_ins_2.started')
            # update status
            key_resp_ins_2.status = STARTED
            # keyboard checking is just starting
            waitOnFlip = True
            win.callOnFlip(key_resp_ins_2.clock.reset)  # t=0 on next screen flip
            win.callOnFlip(key_resp_ins_2.clearEvents, eventType='keyboard')  # clear events on next screen flip
        if key_resp_ins_2.status == STARTED and not waitOnFlip:
            theseKeys = key_resp_ins_2.getKeys(keyList=['enter','return'], ignoreKeys=["escape"], waitRelease=False)
            _key_resp_ins_2_allKeys.extend(theseKeys)
            if len(_key_resp_ins_2_allKeys):
                key_resp_ins_2.keys = _key_resp_ins_2_allKeys[-1].name  # just the last key pressed
                key_resp_ins_2.rt = _key_resp_ins_2_allKeys[-1].rt
                key_resp_ins_2.duration = _key_resp_ins_2_allKeys[-1].duration
                # a response ends the routine
                continueRoutine = False
        
        # check for quit (typically the Esc key)
        if defaultKeyboard.getKeys(keyList=["escape"]):
            thisExp.status = FINISHED
        if thisExp.status == FINISHED or endExpNow:
            endExperiment(thisExp, win=win)
            return
        
        # check if all components have finished
        if not continueRoutine:  # a component has requested a forced-end of Routine
            routineForceEnded = True
            break
        continueRoutine = False  # will revert to True if at least one component still running
        for thisComponent in instruct_2Components:
            if hasattr(thisComponent, "status") and thisComponent.status != FINISHED:
                continueRoutine = True
                break  # at least one component has not yet finished
        
        # refresh the screen
        if continueRoutine:  # don't flip if this routine is over or we'll get a blank screen
            win.flip()
    
    # --- Ending Routine "instruct_2" ---
    for thisComponent in instruct_2Components:
        if hasattr(thisComponent, "setAutoDraw"):
            thisComponent.setAutoDraw(False)
    thisExp.addData('instruct_2.stopped', globalClock.getTime(format='float'))
    # check responses
    if key_resp_ins_2.keys in ['', [], None]:  # No response was made
        key_resp_ins_2.keys = None
    thisExp.addData('key_resp_ins_2.keys',key_resp_ins_2.keys)
    if key_resp_ins_2.keys != None:  # we had a response
        thisExp.addData('key_resp_ins_2.rt', key_resp_ins_2.rt)
        thisExp.addData('key_resp_ins_2.duration', key_resp_ins_2.duration)
    thisExp.nextEntry()
    # the Routine "instruct_2" was not non-slip safe, so reset the non-slip timer
    routineTimer.reset()
    
    # --- Prepare to start Routine "instruct_4" ---
    continueRoutine = True
    # update component parameters for each repeat
    thisExp.addData('instruct_4.started', globalClock.getTime(format='float'))
    # create starting attributes for key_resp_ins_4
    key_resp_ins_4.keys = []
    key_resp_ins_4.rt = []
    _key_resp_ins_4_allKeys = []
    # keep track of which components have finished
    instruct_4Components = [ins_4, key_resp_ins_4]
    for thisComponent in instruct_4Components:
        thisComponent.tStart = None
        thisComponent.tStop = None
        thisComponent.tStartRefresh = None
        thisComponent.tStopRefresh = None
        if hasattr(thisComponent, 'status'):
            thisComponent.status = NOT_STARTED
    # reset timers
    t = 0
    _timeToFirstFrame = win.getFutureFlipTime(clock="now")
    frameN = -1
    
    # --- Run Routine "instruct_4" ---
    routineForceEnded = not continueRoutine
    while continueRoutine:
        # get current time
        t = routineTimer.getTime()
        tThisFlip = win.getFutureFlipTime(clock=routineTimer)
        tThisFlipGlobal = win.getFutureFlipTime(clock=None)
        frameN = frameN + 1  # number of completed frames (so 0 is the first frame)
        # update/draw components on each frame
        
        # *ins_4* updates
        
        # if ins_4 is starting this frame...
        if ins_4.status == NOT_STARTED and tThisFlip >= 0.0-frameTolerance:
            # keep track of start time/frame for later
            ins_4.frameNStart = frameN  # exact frame index
            ins_4.tStart = t  # local t and not account for scr refresh
            ins_4.tStartRefresh = tThisFlipGlobal  # on global time
            win.timeOnFlip(ins_4, 'tStartRefresh')  # time at next scr refresh
            # add timestamp to datafile
            thisExp.timestampOnFlip(win, 'ins_4.started')
            # update status
            ins_4.status = STARTED
            ins_4.setAutoDraw(True)
        
        # if ins_4 is active this frame...
        if ins_4.status == STARTED:
            # update params
            pass
        
        # *key_resp_ins_4* updates
        waitOnFlip = False
        
        # if key_resp_ins_4 is starting this frame...
        if key_resp_ins_4.status == NOT_STARTED and tThisFlip >= 0.0-frameTolerance:
            # keep track of start time/frame for later
            key_resp_ins_4.frameNStart = frameN  # exact frame index
            key_resp_ins_4.tStart = t  # local t and not account for scr refresh
            key_resp_ins_4.tStartRefresh = tThisFlipGlobal  # on global time
            win.timeOnFlip(key_resp_ins_4, 'tStartRefresh')  # time at next scr refresh
            # add timestamp to datafile
            thisExp.timestampOnFlip(win, 'key_resp_ins_4.started')
            # update status
            key_resp_ins_4.status = STARTED
            # keyboard checking is just starting
            waitOnFlip = True
            win.callOnFlip(key_resp_ins_4.clock.reset)  # t=0 on next screen flip
            win.callOnFlip(key_resp_ins_4.clearEvents, eventType='keyboard')  # clear events on next screen flip
        if key_resp_ins_4.status == STARTED and not waitOnFlip:
            theseKeys = key_resp_ins_4.getKeys(keyList=['enter','return'], ignoreKeys=["escape"], waitRelease=False)
            _key_resp_ins_4_allKeys.extend(theseKeys)
            if len(_key_resp_ins_4_allKeys):
                key_resp_ins_4.keys = _key_resp_ins_4_allKeys[-1].name  # just the last key pressed
                key_resp_ins_4.rt = _key_resp_ins_4_allKeys[-1].rt
                key_resp_ins_4.duration = _key_resp_ins_4_allKeys[-1].duration
                # a response ends the routine
                continueRoutine = False
        
        # check for quit (typically the Esc key)
        if defaultKeyboard.getKeys(keyList=["escape"]):
            thisExp.status = FINISHED
        if thisExp.status == FINISHED or endExpNow:
            endExperiment(thisExp, win=win)
            return
        
        # check if all components have finished
        if not continueRoutine:  # a component has requested a forced-end of Routine
            routineForceEnded = True
            break
        continueRoutine = False  # will revert to True if at least one component still running
        for thisComponent in instruct_4Components:
            if hasattr(thisComponent, "status") and thisComponent.status != FINISHED:
                continueRoutine = True
                break  # at least one component has not yet finished
        
        # refresh the screen
        if continueRoutine:  # don't flip if this routine is over or we'll get a blank screen
            win.flip()
    
    # --- Ending Routine "instruct_4" ---
    for thisComponent in instruct_4Components:
        if hasattr(thisComponent, "setAutoDraw"):
            thisComponent.setAutoDraw(False)
    thisExp.addData('instruct_4.stopped', globalClock.getTime(format='float'))
    # check responses
    if key_resp_ins_4.keys in ['', [], None]:  # No response was made
        key_resp_ins_4.keys = None
    thisExp.addData('key_resp_ins_4.keys',key_resp_ins_4.keys)
    if key_resp_ins_4.keys != None:  # we had a response
        thisExp.addData('key_resp_ins_4.rt', key_resp_ins_4.rt)
        thisExp.addData('key_resp_ins_4.duration', key_resp_ins_4.duration)
    thisExp.nextEntry()
    # the Routine "instruct_4" was not non-slip safe, so reset the non-slip timer
    routineTimer.reset()
    
    # set up handler to look after randomisation of conditions etc
    narrative_loop = data.TrialHandler(nReps=1.0, method='sequential', 
        extraInfo=expInfo, originPath=-1,
        trialList=data.importConditions('NarEng_Conditions.xlsx'),
        seed=None, name='narrative_loop')
    thisExp.addLoop(narrative_loop)  # add the loop to the experiment
    thisNarrative_loop = narrative_loop.trialList[0]  # so we can initialise stimuli with some values
    # abbreviate parameter names if possible (e.g. rgb = thisNarrative_loop.rgb)
    if thisNarrative_loop != None:
        for paramName in thisNarrative_loop:
            globals()[paramName] = thisNarrative_loop[paramName]
    
    for thisNarrative_loop in narrative_loop:
        currentLoop = narrative_loop
        thisExp.timestampOnFlip(win, 'thisRow.t', format=globalClock.format)
        # pause experiment here if requested
        if thisExp.status == PAUSED:
            pauseExperiment(
                thisExp=thisExp, 
                win=win, 
                timers=[routineTimer], 
                playbackComponents=[]
        )
        # abbreviate parameter names if possible (e.g. rgb = thisNarrative_loop.rgb)
        if thisNarrative_loop != None:
            for paramName in thisNarrative_loop:
                globals()[paramName] = thisNarrative_loop[paramName]
        
        # --- Prepare to start Routine "trial" ---
        continueRoutine = True
        # update component parameters for each repeat
        thisExp.addData('trial.started', globalClock.getTime(format='float'))
        narrative_audio.setSound(narratives, hamming=True)
        narrative_audio.setVolume(1.0, log=False)
        narrative_audio.seek(0)
        open_book.setPos((0, 0))
        open_book.setSize((0.2, 0.2))
        open_book.setOri(0.0)
        open_book.setImage('open-book-clipart-13-760x760.png')
        # Run 'Begin Routine' code from code
        try:
            # Send the start trigger from the conditions file
            d.activate_line(bitmask = starttrigger)  # Use the start_trigger value from the file
            #time.sleep(0.01)
            
        except Exception as e:
            print(f"Error in sending start trigger: {e}")
        
        # create starting attributes for skip_aud
        skip_aud.keys = []
        skip_aud.rt = []
        _skip_aud_allKeys = []
        # keep track of which components have finished
        trialComponents = [narrative_audio, open_book, skip_aud]
        for thisComponent in trialComponents:
            thisComponent.tStart = None
            thisComponent.tStop = None
            thisComponent.tStartRefresh = None
            thisComponent.tStopRefresh = None
            if hasattr(thisComponent, 'status'):
                thisComponent.status = NOT_STARTED
        # reset timers
        t = 0
        _timeToFirstFrame = win.getFutureFlipTime(clock="now")
        frameN = -1
        
        # --- Run Routine "trial" ---
        routineForceEnded = not continueRoutine
        while continueRoutine:
            # get current time
            t = routineTimer.getTime()
            tThisFlip = win.getFutureFlipTime(clock=routineTimer)
            tThisFlipGlobal = win.getFutureFlipTime(clock=None)
            frameN = frameN + 1  # number of completed frames (so 0 is the first frame)
            # update/draw components on each frame
            # is it time to end the Routine? (based on condition)
            if bool(narrative_audio.status == FINISHED):
                continueRoutine = False
            
            # if narrative_audio is starting this frame...
            if narrative_audio.status == NOT_STARTED and tThisFlip >= 0.0-frameTolerance:
                # keep track of start time/frame for later
                narrative_audio.frameNStart = frameN  # exact frame index
                narrative_audio.tStart = t  # local t and not account for scr refresh
                narrative_audio.tStartRefresh = tThisFlipGlobal  # on global time
                # add timestamp to datafile
                thisExp.addData('narrative_audio.started', tThisFlipGlobal)
                # update status
                narrative_audio.status = STARTED
                narrative_audio.play(when=win)  # sync with win flip
            # update narrative_audio status according to whether it's playing
            if narrative_audio.isPlaying:
                narrative_audio.status = STARTED
            elif narrative_audio.isFinished:
                narrative_audio.status = FINISHED
            
            # *open_book* updates
            
            # if open_book is starting this frame...
            if open_book.status == NOT_STARTED and tThisFlip >= 0.0-frameTolerance:
                # keep track of start time/frame for later
                open_book.frameNStart = frameN  # exact frame index
                open_book.tStart = t  # local t and not account for scr refresh
                open_book.tStartRefresh = tThisFlipGlobal  # on global time
                win.timeOnFlip(open_book, 'tStartRefresh')  # time at next scr refresh
                # add timestamp to datafile
                thisExp.timestampOnFlip(win, 'open_book.started')
                # update status
                open_book.status = STARTED
                open_book.setAutoDraw(True)
            
            # if open_book is active this frame...
            if open_book.status == STARTED:
                # update params
                pass
            
            # *skip_aud* updates
            waitOnFlip = False
            
            # if skip_aud is starting this frame...
            if skip_aud.status == NOT_STARTED and tThisFlip >= 0.0-frameTolerance:
                # keep track of start time/frame for later
                skip_aud.frameNStart = frameN  # exact frame index
                skip_aud.tStart = t  # local t and not account for scr refresh
                skip_aud.tStartRefresh = tThisFlipGlobal  # on global time
                win.timeOnFlip(skip_aud, 'tStartRefresh')  # time at next scr refresh
                # add timestamp to datafile
                thisExp.timestampOnFlip(win, 'skip_aud.started')
                # update status
                skip_aud.status = STARTED
                # keyboard checking is just starting
                waitOnFlip = True
                win.callOnFlip(skip_aud.clock.reset)  # t=0 on next screen flip
                win.callOnFlip(skip_aud.clearEvents, eventType='keyboard')  # clear events on next screen flip
            if skip_aud.status == STARTED and not waitOnFlip:
                theseKeys = skip_aud.getKeys(keyList=['9','num_9'], ignoreKeys=["escape"], waitRelease=False)
                _skip_aud_allKeys.extend(theseKeys)
                if len(_skip_aud_allKeys):
                    skip_aud.keys = _skip_aud_allKeys[-1].name  # just the last key pressed
                    skip_aud.rt = _skip_aud_allKeys[-1].rt
                    skip_aud.duration = _skip_aud_allKeys[-1].duration
                    # a response ends the routine
                    continueRoutine = False
            
            # check for quit (typically the Esc key)
            if defaultKeyboard.getKeys(keyList=["escape"]):
                thisExp.status = FINISHED
            if thisExp.status == FINISHED or endExpNow:
                endExperiment(thisExp, win=win)
                return
            
            # check if all components have finished
            if not continueRoutine:  # a component has requested a forced-end of Routine
                routineForceEnded = True
                break
            continueRoutine = False  # will revert to True if at least one component still running
            for thisComponent in trialComponents:
                if hasattr(thisComponent, "status") and thisComponent.status != FINISHED:
                    continueRoutine = True
                    break  # at least one component has not yet finished
            
            # refresh the screen
            if continueRoutine:  # don't flip if this routine is over or we'll get a blank screen
                win.flip()
        
        # --- Ending Routine "trial" ---
        for thisComponent in trialComponents:
            if hasattr(thisComponent, "setAutoDraw"):
                thisComponent.setAutoDraw(False)
        thisExp.addData('trial.stopped', globalClock.getTime(format='float'))
        narrative_audio.pause()  # ensure sound has stopped at end of Routine
        # Run 'End Routine' code from code
        try:
            d.activate_line(bitmask = stoptrigger)
            #time.sleep(0.01)
           
        except Exception as e:
            print(f"Error in sending stop trigger: {e}")
        
        # check responses
        if skip_aud.keys in ['', [], None]:  # No response was made
            skip_aud.keys = None
        narrative_loop.addData('skip_aud.keys',skip_aud.keys)
        if skip_aud.keys != None:  # we had a response
            narrative_loop.addData('skip_aud.rt', skip_aud.rt)
            narrative_loop.addData('skip_aud.duration', skip_aud.duration)
        # the Routine "trial" was not non-slip safe, so reset the non-slip timer
        routineTimer.reset()
        
        # --- Prepare to start Routine "pre_comp" ---
        continueRoutine = True
        # update component parameters for each repeat
        thisExp.addData('pre_comp.started', globalClock.getTime(format='float'))
        precomp.setText('We will now ask you some questions about the story you heard.\n\nPress Enter to Continue')
        # create starting attributes for key_resp
        key_resp.keys = []
        key_resp.rt = []
        _key_resp_allKeys = []
        # keep track of which components have finished
        pre_compComponents = [precomp, key_resp]
        for thisComponent in pre_compComponents:
            thisComponent.tStart = None
            thisComponent.tStop = None
            thisComponent.tStartRefresh = None
            thisComponent.tStopRefresh = None
            if hasattr(thisComponent, 'status'):
                thisComponent.status = NOT_STARTED
        # reset timers
        t = 0
        _timeToFirstFrame = win.getFutureFlipTime(clock="now")
        frameN = -1
        
        # --- Run Routine "pre_comp" ---
        routineForceEnded = not continueRoutine
        while continueRoutine:
            # get current time
            t = routineTimer.getTime()
            tThisFlip = win.getFutureFlipTime(clock=routineTimer)
            tThisFlipGlobal = win.getFutureFlipTime(clock=None)
            frameN = frameN + 1  # number of completed frames (so 0 is the first frame)
            # update/draw components on each frame
            
            # *precomp* updates
            
            # if precomp is starting this frame...
            if precomp.status == NOT_STARTED and tThisFlip >= 0.0-frameTolerance:
                # keep track of start time/frame for later
                precomp.frameNStart = frameN  # exact frame index
                precomp.tStart = t  # local t and not account for scr refresh
                precomp.tStartRefresh = tThisFlipGlobal  # on global time
                win.timeOnFlip(precomp, 'tStartRefresh')  # time at next scr refresh
                # add timestamp to datafile
                thisExp.timestampOnFlip(win, 'precomp.started')
                # update status
                precomp.status = STARTED
                precomp.setAutoDraw(True)
            
            # if precomp is active this frame...
            if precomp.status == STARTED:
                # update params
                pass
            
            # *key_resp* updates
            waitOnFlip = False
            
            # if key_resp is starting this frame...
            if key_resp.status == NOT_STARTED and tThisFlip >= 0.0-frameTolerance:
                # keep track of start time/frame for later
                key_resp.frameNStart = frameN  # exact frame index
                key_resp.tStart = t  # local t and not account for scr refresh
                key_resp.tStartRefresh = tThisFlipGlobal  # on global time
                win.timeOnFlip(key_resp, 'tStartRefresh')  # time at next scr refresh
                # add timestamp to datafile
                thisExp.timestampOnFlip(win, 'key_resp.started')
                # update status
                key_resp.status = STARTED
                # keyboard checking is just starting
                waitOnFlip = True
                win.callOnFlip(key_resp.clock.reset)  # t=0 on next screen flip
                win.callOnFlip(key_resp.clearEvents, eventType='keyboard')  # clear events on next screen flip
            if key_resp.status == STARTED and not waitOnFlip:
                theseKeys = key_resp.getKeys(keyList=['enter','return'], ignoreKeys=["escape"], waitRelease=False)
                _key_resp_allKeys.extend(theseKeys)
                if len(_key_resp_allKeys):
                    key_resp.keys = _key_resp_allKeys[-1].name  # just the last key pressed
                    key_resp.rt = _key_resp_allKeys[-1].rt
                    key_resp.duration = _key_resp_allKeys[-1].duration
                    # a response ends the routine
                    continueRoutine = False
            
            # check for quit (typically the Esc key)
            if defaultKeyboard.getKeys(keyList=["escape"]):
                thisExp.status = FINISHED
            if thisExp.status == FINISHED or endExpNow:
                endExperiment(thisExp, win=win)
                return
            
            # check if all components have finished
            if not continueRoutine:  # a component has requested a forced-end of Routine
                routineForceEnded = True
                break
            continueRoutine = False  # will revert to True if at least one component still running
            for thisComponent in pre_compComponents:
                if hasattr(thisComponent, "status") and thisComponent.status != FINISHED:
                    continueRoutine = True
                    break  # at least one component has not yet finished
            
            # refresh the screen
            if continueRoutine:  # don't flip if this routine is over or we'll get a blank screen
                win.flip()
        
        # --- Ending Routine "pre_comp" ---
        for thisComponent in pre_compComponents:
            if hasattr(thisComponent, "setAutoDraw"):
                thisComponent.setAutoDraw(False)
        thisExp.addData('pre_comp.stopped', globalClock.getTime(format='float'))
        # check responses
        if key_resp.keys in ['', [], None]:  # No response was made
            key_resp.keys = None
        narrative_loop.addData('key_resp.keys',key_resp.keys)
        if key_resp.keys != None:  # we had a response
            narrative_loop.addData('key_resp.rt', key_resp.rt)
            narrative_loop.addData('key_resp.duration', key_resp.duration)
        # the Routine "pre_comp" was not non-slip safe, so reset the non-slip timer
        routineTimer.reset()
        
        # set up handler to look after randomisation of conditions etc
        Qnum = data.TrialHandler(nReps=6.0, method='sequential', 
            extraInfo=expInfo, originPath=-1,
            trialList=[None],
            seed=None, name='Qnum')
        thisExp.addLoop(Qnum)  # add the loop to the experiment
        thisQnum = Qnum.trialList[0]  # so we can initialise stimuli with some values
        # abbreviate parameter names if possible (e.g. rgb = thisQnum.rgb)
        if thisQnum != None:
            for paramName in thisQnum:
                globals()[paramName] = thisQnum[paramName]
        
        for thisQnum in Qnum:
            currentLoop = Qnum
            thisExp.timestampOnFlip(win, 'thisRow.t', format=globalClock.format)
            # pause experiment here if requested
            if thisExp.status == PAUSED:
                pauseExperiment(
                    thisExp=thisExp, 
                    win=win, 
                    timers=[routineTimer], 
                    playbackComponents=[]
            )
            # abbreviate parameter names if possible (e.g. rgb = thisQnum.rgb)
            if thisQnum != None:
                for paramName in thisQnum:
                    globals()[paramName] = thisQnum[paramName]
            
            # --- Prepare to start Routine "comp1" ---
            continueRoutine = True
            # update component parameters for each repeat
            thisExp.addData('comp1.started', globalClock.getTime(format='float'))
            compq1.setText(eval('CompQ'+str(Qnum.thisN)))
            # create starting attributes for key_resp_q_1
            key_resp_q_1.keys = []
            key_resp_q_1.rt = []
            _key_resp_q_1_allKeys = []
            # keep track of which components have finished
            comp1Components = [compq1, key_resp_q_1]
            for thisComponent in comp1Components:
                thisComponent.tStart = None
                thisComponent.tStop = None
                thisComponent.tStartRefresh = None
                thisComponent.tStopRefresh = None
                if hasattr(thisComponent, 'status'):
                    thisComponent.status = NOT_STARTED
            # reset timers
            t = 0
            _timeToFirstFrame = win.getFutureFlipTime(clock="now")
            frameN = -1
            
            # --- Run Routine "comp1" ---
            routineForceEnded = not continueRoutine
            while continueRoutine:
                # get current time
                t = routineTimer.getTime()
                tThisFlip = win.getFutureFlipTime(clock=routineTimer)
                tThisFlipGlobal = win.getFutureFlipTime(clock=None)
                frameN = frameN + 1  # number of completed frames (so 0 is the first frame)
                # update/draw components on each frame
                
                # *compq1* updates
                
                # if compq1 is starting this frame...
                if compq1.status == NOT_STARTED and tThisFlip >= 0.0-frameTolerance:
                    # keep track of start time/frame for later
                    compq1.frameNStart = frameN  # exact frame index
                    compq1.tStart = t  # local t and not account for scr refresh
                    compq1.tStartRefresh = tThisFlipGlobal  # on global time
                    win.timeOnFlip(compq1, 'tStartRefresh')  # time at next scr refresh
                    # add timestamp to datafile
                    thisExp.timestampOnFlip(win, 'compq1.started')
                    # update status
                    compq1.status = STARTED
                    compq1.setAutoDraw(True)
                
                # if compq1 is active this frame...
                if compq1.status == STARTED:
                    # update params
                    pass
                
                # *key_resp_q_1* updates
                waitOnFlip = False
                
                # if key_resp_q_1 is starting this frame...
                if key_resp_q_1.status == NOT_STARTED and tThisFlip >= 0.0-frameTolerance:
                    # keep track of start time/frame for later
                    key_resp_q_1.frameNStart = frameN  # exact frame index
                    key_resp_q_1.tStart = t  # local t and not account for scr refresh
                    key_resp_q_1.tStartRefresh = tThisFlipGlobal  # on global time
                    win.timeOnFlip(key_resp_q_1, 'tStartRefresh')  # time at next scr refresh
                    # add timestamp to datafile
                    thisExp.timestampOnFlip(win, 'key_resp_q_1.started')
                    # update status
                    key_resp_q_1.status = STARTED
                    # keyboard checking is just starting
                    waitOnFlip = True
                    win.callOnFlip(key_resp_q_1.clock.reset)  # t=0 on next screen flip
                    win.callOnFlip(key_resp_q_1.clearEvents, eventType='keyboard')  # clear events on next screen flip
                if key_resp_q_1.status == STARTED and not waitOnFlip:
                    theseKeys = key_resp_q_1.getKeys(keyList=['1','2','3','4','num_1','num_2','num_3','num_4'], ignoreKeys=["escape"], waitRelease=False)
                    _key_resp_q_1_allKeys.extend(theseKeys)
                    if len(_key_resp_q_1_allKeys):
                        key_resp_q_1.keys = _key_resp_q_1_allKeys[-1].name  # just the last key pressed
                        key_resp_q_1.rt = _key_resp_q_1_allKeys[-1].rt
                        key_resp_q_1.duration = _key_resp_q_1_allKeys[-1].duration
                        # a response ends the routine
                        continueRoutine = False
                
                # check for quit (typically the Esc key)
                if defaultKeyboard.getKeys(keyList=["escape"]):
                    thisExp.status = FINISHED
                if thisExp.status == FINISHED or endExpNow:
                    endExperiment(thisExp, win=win)
                    return
                
                # check if all components have finished
                if not continueRoutine:  # a component has requested a forced-end of Routine
                    routineForceEnded = True
                    break
                continueRoutine = False  # will revert to True if at least one component still running
                for thisComponent in comp1Components:
                    if hasattr(thisComponent, "status") and thisComponent.status != FINISHED:
                        continueRoutine = True
                        break  # at least one component has not yet finished
                
                # refresh the screen
                if continueRoutine:  # don't flip if this routine is over or we'll get a blank screen
                    win.flip()
            
            # --- Ending Routine "comp1" ---
            for thisComponent in comp1Components:
                if hasattr(thisComponent, "setAutoDraw"):
                    thisComponent.setAutoDraw(False)
            thisExp.addData('comp1.stopped', globalClock.getTime(format='float'))
            # check responses
            if key_resp_q_1.keys in ['', [], None]:  # No response was made
                key_resp_q_1.keys = None
            Qnum.addData('key_resp_q_1.keys',key_resp_q_1.keys)
            if key_resp_q_1.keys != None:  # we had a response
                Qnum.addData('key_resp_q_1.rt', key_resp_q_1.rt)
                Qnum.addData('key_resp_q_1.duration', key_resp_q_1.duration)
            # the Routine "comp1" was not non-slip safe, so reset the non-slip timer
            routineTimer.reset()
            thisExp.nextEntry()
            
            if thisSession is not None:
                # if running in a Session with a Liaison client, send data up to now
                thisSession.sendExperimentData()
        # completed 6.0 repeats of 'Qnum'
        
        
        # --- Prepare to start Routine "pre_swas" ---
        continueRoutine = True
        # update component parameters for each repeat
        thisExp.addData('pre_swas.started', globalClock.getTime(format='float'))
        preswas.setText('We will now ask how you felt when listening to the story. \nTry your best, there are no right or wrong answers\n\nPress Enter to Continue')
        # create starting attributes for key_resp_pre_swas
        key_resp_pre_swas.keys = []
        key_resp_pre_swas.rt = []
        _key_resp_pre_swas_allKeys = []
        # keep track of which components have finished
        pre_swasComponents = [preswas, key_resp_pre_swas]
        for thisComponent in pre_swasComponents:
            thisComponent.tStart = None
            thisComponent.tStop = None
            thisComponent.tStartRefresh = None
            thisComponent.tStopRefresh = None
            if hasattr(thisComponent, 'status'):
                thisComponent.status = NOT_STARTED
        # reset timers
        t = 0
        _timeToFirstFrame = win.getFutureFlipTime(clock="now")
        frameN = -1
        
        # --- Run Routine "pre_swas" ---
        routineForceEnded = not continueRoutine
        while continueRoutine:
            # get current time
            t = routineTimer.getTime()
            tThisFlip = win.getFutureFlipTime(clock=routineTimer)
            tThisFlipGlobal = win.getFutureFlipTime(clock=None)
            frameN = frameN + 1  # number of completed frames (so 0 is the first frame)
            # update/draw components on each frame
            
            # *preswas* updates
            
            # if preswas is starting this frame...
            if preswas.status == NOT_STARTED and tThisFlip >= 0.0-frameTolerance:
                # keep track of start time/frame for later
                preswas.frameNStart = frameN  # exact frame index
                preswas.tStart = t  # local t and not account for scr refresh
                preswas.tStartRefresh = tThisFlipGlobal  # on global time
                win.timeOnFlip(preswas, 'tStartRefresh')  # time at next scr refresh
                # add timestamp to datafile
                thisExp.timestampOnFlip(win, 'preswas.started')
                # update status
                preswas.status = STARTED
                preswas.setAutoDraw(True)
            
            # if preswas is active this frame...
            if preswas.status == STARTED:
                # update params
                pass
            
            # *key_resp_pre_swas* updates
            waitOnFlip = False
            
            # if key_resp_pre_swas is starting this frame...
            if key_resp_pre_swas.status == NOT_STARTED and tThisFlip >= 0.0-frameTolerance:
                # keep track of start time/frame for later
                key_resp_pre_swas.frameNStart = frameN  # exact frame index
                key_resp_pre_swas.tStart = t  # local t and not account for scr refresh
                key_resp_pre_swas.tStartRefresh = tThisFlipGlobal  # on global time
                win.timeOnFlip(key_resp_pre_swas, 'tStartRefresh')  # time at next scr refresh
                # add timestamp to datafile
                thisExp.timestampOnFlip(win, 'key_resp_pre_swas.started')
                # update status
                key_resp_pre_swas.status = STARTED
                # keyboard checking is just starting
                waitOnFlip = True
                win.callOnFlip(key_resp_pre_swas.clock.reset)  # t=0 on next screen flip
                win.callOnFlip(key_resp_pre_swas.clearEvents, eventType='keyboard')  # clear events on next screen flip
            if key_resp_pre_swas.status == STARTED and not waitOnFlip:
                theseKeys = key_resp_pre_swas.getKeys(keyList=['enter','return'], ignoreKeys=["escape"], waitRelease=False)
                _key_resp_pre_swas_allKeys.extend(theseKeys)
                if len(_key_resp_pre_swas_allKeys):
                    key_resp_pre_swas.keys = _key_resp_pre_swas_allKeys[-1].name  # just the last key pressed
                    key_resp_pre_swas.rt = _key_resp_pre_swas_allKeys[-1].rt
                    key_resp_pre_swas.duration = _key_resp_pre_swas_allKeys[-1].duration
                    # a response ends the routine
                    continueRoutine = False
            
            # check for quit (typically the Esc key)
            if defaultKeyboard.getKeys(keyList=["escape"]):
                thisExp.status = FINISHED
            if thisExp.status == FINISHED or endExpNow:
                endExperiment(thisExp, win=win)
                return
            
            # check if all components have finished
            if not continueRoutine:  # a component has requested a forced-end of Routine
                routineForceEnded = True
                break
            continueRoutine = False  # will revert to True if at least one component still running
            for thisComponent in pre_swasComponents:
                if hasattr(thisComponent, "status") and thisComponent.status != FINISHED:
                    continueRoutine = True
                    break  # at least one component has not yet finished
            
            # refresh the screen
            if continueRoutine:  # don't flip if this routine is over or we'll get a blank screen
                win.flip()
        
        # --- Ending Routine "pre_swas" ---
        for thisComponent in pre_swasComponents:
            if hasattr(thisComponent, "setAutoDraw"):
                thisComponent.setAutoDraw(False)
        thisExp.addData('pre_swas.stopped', globalClock.getTime(format='float'))
        # check responses
        if key_resp_pre_swas.keys in ['', [], None]:  # No response was made
            key_resp_pre_swas.keys = None
        narrative_loop.addData('key_resp_pre_swas.keys',key_resp_pre_swas.keys)
        if key_resp_pre_swas.keys != None:  # we had a response
            narrative_loop.addData('key_resp_pre_swas.rt', key_resp_pre_swas.rt)
            narrative_loop.addData('key_resp_pre_swas.duration', key_resp_pre_swas.duration)
        # the Routine "pre_swas" was not non-slip safe, so reset the non-slip timer
        routineTimer.reset()
        
        # set up handler to look after randomisation of conditions etc
        SwasQnum = data.TrialHandler(nReps=10.0, method='random', 
            extraInfo=expInfo, originPath=-1,
            trialList=[None],
            seed=None, name='SwasQnum')
        thisExp.addLoop(SwasQnum)  # add the loop to the experiment
        thisSwasQnum = SwasQnum.trialList[0]  # so we can initialise stimuli with some values
        # abbreviate parameter names if possible (e.g. rgb = thisSwasQnum.rgb)
        if thisSwasQnum != None:
            for paramName in thisSwasQnum:
                globals()[paramName] = thisSwasQnum[paramName]
        
        for thisSwasQnum in SwasQnum:
            currentLoop = SwasQnum
            thisExp.timestampOnFlip(win, 'thisRow.t', format=globalClock.format)
            # pause experiment here if requested
            if thisExp.status == PAUSED:
                pauseExperiment(
                    thisExp=thisExp, 
                    win=win, 
                    timers=[routineTimer], 
                    playbackComponents=[]
            )
            # abbreviate parameter names if possible (e.g. rgb = thisSwasQnum.rgb)
            if thisSwasQnum != None:
                for paramName in thisSwasQnum:
                    globals()[paramName] = thisSwasQnum[paramName]
            
            # --- Prepare to start Routine "swas1" ---
            continueRoutine = True
            # update component parameters for each repeat
            thisExp.addData('swas1.started', globalClock.getTime(format='float'))
            swasQ_1.setText(eval('swasQ'+str(SwasQnum.thisN))
            )
            # create starting attributes for key_resp_swas1
            key_resp_swas1.keys = []
            key_resp_swas1.rt = []
            _key_resp_swas1_allKeys = []
            # keep track of which components have finished
            swas1Components = [swasQ_1, key_resp_swas1]
            for thisComponent in swas1Components:
                thisComponent.tStart = None
                thisComponent.tStop = None
                thisComponent.tStartRefresh = None
                thisComponent.tStopRefresh = None
                if hasattr(thisComponent, 'status'):
                    thisComponent.status = NOT_STARTED
            # reset timers
            t = 0
            _timeToFirstFrame = win.getFutureFlipTime(clock="now")
            frameN = -1
            
            # --- Run Routine "swas1" ---
            routineForceEnded = not continueRoutine
            while continueRoutine:
                # get current time
                t = routineTimer.getTime()
                tThisFlip = win.getFutureFlipTime(clock=routineTimer)
                tThisFlipGlobal = win.getFutureFlipTime(clock=None)
                frameN = frameN + 1  # number of completed frames (so 0 is the first frame)
                # update/draw components on each frame
                
                # *swasQ_1* updates
                
                # if swasQ_1 is starting this frame...
                if swasQ_1.status == NOT_STARTED and tThisFlip >= 0.0-frameTolerance:
                    # keep track of start time/frame for later
                    swasQ_1.frameNStart = frameN  # exact frame index
                    swasQ_1.tStart = t  # local t and not account for scr refresh
                    swasQ_1.tStartRefresh = tThisFlipGlobal  # on global time
                    win.timeOnFlip(swasQ_1, 'tStartRefresh')  # time at next scr refresh
                    # add timestamp to datafile
                    thisExp.timestampOnFlip(win, 'swasQ_1.started')
                    # update status
                    swasQ_1.status = STARTED
                    swasQ_1.setAutoDraw(True)
                
                # if swasQ_1 is active this frame...
                if swasQ_1.status == STARTED:
                    # update params
                    pass
                
                # *key_resp_swas1* updates
                waitOnFlip = False
                
                # if key_resp_swas1 is starting this frame...
                if key_resp_swas1.status == NOT_STARTED and tThisFlip >= 0.0-frameTolerance:
                    # keep track of start time/frame for later
                    key_resp_swas1.frameNStart = frameN  # exact frame index
                    key_resp_swas1.tStart = t  # local t and not account for scr refresh
                    key_resp_swas1.tStartRefresh = tThisFlipGlobal  # on global time
                    win.timeOnFlip(key_resp_swas1, 'tStartRefresh')  # time at next scr refresh
                    # add timestamp to datafile
                    thisExp.timestampOnFlip(win, 'key_resp_swas1.started')
                    # update status
                    key_resp_swas1.status = STARTED
                    # keyboard checking is just starting
                    waitOnFlip = True
                    win.callOnFlip(key_resp_swas1.clock.reset)  # t=0 on next screen flip
                    win.callOnFlip(key_resp_swas1.clearEvents, eventType='keyboard')  # clear events on next screen flip
                if key_resp_swas1.status == STARTED and not waitOnFlip:
                    theseKeys = key_resp_swas1.getKeys(keyList=['1','2','3','4','5','num_1','num_2','num_3','num_4','num_5'], ignoreKeys=["escape"], waitRelease=False)
                    _key_resp_swas1_allKeys.extend(theseKeys)
                    if len(_key_resp_swas1_allKeys):
                        key_resp_swas1.keys = _key_resp_swas1_allKeys[-1].name  # just the last key pressed
                        key_resp_swas1.rt = _key_resp_swas1_allKeys[-1].rt
                        key_resp_swas1.duration = _key_resp_swas1_allKeys[-1].duration
                        # a response ends the routine
                        continueRoutine = False
                
                # check for quit (typically the Esc key)
                if defaultKeyboard.getKeys(keyList=["escape"]):
                    thisExp.status = FINISHED
                if thisExp.status == FINISHED or endExpNow:
                    endExperiment(thisExp, win=win)
                    return
                
                # check if all components have finished
                if not continueRoutine:  # a component has requested a forced-end of Routine
                    routineForceEnded = True
                    break
                continueRoutine = False  # will revert to True if at least one component still running
                for thisComponent in swas1Components:
                    if hasattr(thisComponent, "status") and thisComponent.status != FINISHED:
                        continueRoutine = True
                        break  # at least one component has not yet finished
                
                # refresh the screen
                if continueRoutine:  # don't flip if this routine is over or we'll get a blank screen
                    win.flip()
            
            # --- Ending Routine "swas1" ---
            for thisComponent in swas1Components:
                if hasattr(thisComponent, "setAutoDraw"):
                    thisComponent.setAutoDraw(False)
            thisExp.addData('swas1.stopped', globalClock.getTime(format='float'))
            # check responses
            if key_resp_swas1.keys in ['', [], None]:  # No response was made
                key_resp_swas1.keys = None
            SwasQnum.addData('key_resp_swas1.keys',key_resp_swas1.keys)
            if key_resp_swas1.keys != None:  # we had a response
                SwasQnum.addData('key_resp_swas1.rt', key_resp_swas1.rt)
                SwasQnum.addData('key_resp_swas1.duration', key_resp_swas1.duration)
            # the Routine "swas1" was not non-slip safe, so reset the non-slip timer
            routineTimer.reset()
            thisExp.nextEntry()
            
            if thisSession is not None:
                # if running in a Session with a Liaison client, send data up to now
                thisSession.sendExperimentData()
        # completed 10.0 repeats of 'SwasQnum'
        
        
        # --- Prepare to start Routine "break_1" ---
        continueRoutine = True
        # update component parameters for each repeat
        thisExp.addData('break_1.started', globalClock.getTime(format='float'))
        break_text.setText('You may now take a break if you wish.\n\nWhen you are ready to hear the next story, \nPress Enter')
        # create starting attributes for break_key_resp
        break_key_resp.keys = []
        break_key_resp.rt = []
        _break_key_resp_allKeys = []
        # keep track of which components have finished
        break_1Components = [break_text, break_key_resp]
        for thisComponent in break_1Components:
            thisComponent.tStart = None
            thisComponent.tStop = None
            thisComponent.tStartRefresh = None
            thisComponent.tStopRefresh = None
            if hasattr(thisComponent, 'status'):
                thisComponent.status = NOT_STARTED
        # reset timers
        t = 0
        _timeToFirstFrame = win.getFutureFlipTime(clock="now")
        frameN = -1
        
        # --- Run Routine "break_1" ---
        routineForceEnded = not continueRoutine
        while continueRoutine:
            # get current time
            t = routineTimer.getTime()
            tThisFlip = win.getFutureFlipTime(clock=routineTimer)
            tThisFlipGlobal = win.getFutureFlipTime(clock=None)
            frameN = frameN + 1  # number of completed frames (so 0 is the first frame)
            # update/draw components on each frame
            
            # *break_text* updates
            
            # if break_text is starting this frame...
            if break_text.status == NOT_STARTED and tThisFlip >= 0.0-frameTolerance:
                # keep track of start time/frame for later
                break_text.frameNStart = frameN  # exact frame index
                break_text.tStart = t  # local t and not account for scr refresh
                break_text.tStartRefresh = tThisFlipGlobal  # on global time
                win.timeOnFlip(break_text, 'tStartRefresh')  # time at next scr refresh
                # add timestamp to datafile
                thisExp.timestampOnFlip(win, 'break_text.started')
                # update status
                break_text.status = STARTED
                break_text.setAutoDraw(True)
            
            # if break_text is active this frame...
            if break_text.status == STARTED:
                # update params
                pass
            
            # *break_key_resp* updates
            waitOnFlip = False
            
            # if break_key_resp is starting this frame...
            if break_key_resp.status == NOT_STARTED and tThisFlip >= 0.0-frameTolerance:
                # keep track of start time/frame for later
                break_key_resp.frameNStart = frameN  # exact frame index
                break_key_resp.tStart = t  # local t and not account for scr refresh
                break_key_resp.tStartRefresh = tThisFlipGlobal  # on global time
                win.timeOnFlip(break_key_resp, 'tStartRefresh')  # time at next scr refresh
                # add timestamp to datafile
                thisExp.timestampOnFlip(win, 'break_key_resp.started')
                # update status
                break_key_resp.status = STARTED
                # keyboard checking is just starting
                waitOnFlip = True
                win.callOnFlip(break_key_resp.clock.reset)  # t=0 on next screen flip
                win.callOnFlip(break_key_resp.clearEvents, eventType='keyboard')  # clear events on next screen flip
            if break_key_resp.status == STARTED and not waitOnFlip:
                theseKeys = break_key_resp.getKeys(keyList=['enter','return'], ignoreKeys=["escape"], waitRelease=False)
                _break_key_resp_allKeys.extend(theseKeys)
                if len(_break_key_resp_allKeys):
                    break_key_resp.keys = _break_key_resp_allKeys[-1].name  # just the last key pressed
                    break_key_resp.rt = _break_key_resp_allKeys[-1].rt
                    break_key_resp.duration = _break_key_resp_allKeys[-1].duration
                    # a response ends the routine
                    continueRoutine = False
            
            # check for quit (typically the Esc key)
            if defaultKeyboard.getKeys(keyList=["escape"]):
                thisExp.status = FINISHED
            if thisExp.status == FINISHED or endExpNow:
                endExperiment(thisExp, win=win)
                return
            
            # check if all components have finished
            if not continueRoutine:  # a component has requested a forced-end of Routine
                routineForceEnded = True
                break
            continueRoutine = False  # will revert to True if at least one component still running
            for thisComponent in break_1Components:
                if hasattr(thisComponent, "status") and thisComponent.status != FINISHED:
                    continueRoutine = True
                    break  # at least one component has not yet finished
            
            # refresh the screen
            if continueRoutine:  # don't flip if this routine is over or we'll get a blank screen
                win.flip()
        
        # --- Ending Routine "break_1" ---
        for thisComponent in break_1Components:
            if hasattr(thisComponent, "setAutoDraw"):
                thisComponent.setAutoDraw(False)
        thisExp.addData('break_1.stopped', globalClock.getTime(format='float'))
        # check responses
        if break_key_resp.keys in ['', [], None]:  # No response was made
            break_key_resp.keys = None
        narrative_loop.addData('break_key_resp.keys',break_key_resp.keys)
        if break_key_resp.keys != None:  # we had a response
            narrative_loop.addData('break_key_resp.rt', break_key_resp.rt)
            narrative_loop.addData('break_key_resp.duration', break_key_resp.duration)
        # the Routine "break_1" was not non-slip safe, so reset the non-slip timer
        routineTimer.reset()
        thisExp.nextEntry()
        
        if thisSession is not None:
            # if running in a Session with a Liaison client, send data up to now
            thisSession.sendExperimentData()
    # completed 1.0 repeats of 'narrative_loop'
    
    
    # --- Prepare to start Routine "end" ---
    continueRoutine = True
    # update component parameters for each repeat
    thisExp.addData('end.started', globalClock.getTime(format='float'))
    # keep track of which components have finished
    endComponents = [end_text]
    for thisComponent in endComponents:
        thisComponent.tStart = None
        thisComponent.tStop = None
        thisComponent.tStartRefresh = None
        thisComponent.tStopRefresh = None
        if hasattr(thisComponent, 'status'):
            thisComponent.status = NOT_STARTED
    # reset timers
    t = 0
    _timeToFirstFrame = win.getFutureFlipTime(clock="now")
    frameN = -1
    
    # --- Run Routine "end" ---
    routineForceEnded = not continueRoutine
    while continueRoutine and routineTimer.getTime() < 10.0:
        # get current time
        t = routineTimer.getTime()
        tThisFlip = win.getFutureFlipTime(clock=routineTimer)
        tThisFlipGlobal = win.getFutureFlipTime(clock=None)
        frameN = frameN + 1  # number of completed frames (so 0 is the first frame)
        # update/draw components on each frame
        
        # *end_text* updates
        
        # if end_text is starting this frame...
        if end_text.status == NOT_STARTED and tThisFlip >= 0.0-frameTolerance:
            # keep track of start time/frame for later
            end_text.frameNStart = frameN  # exact frame index
            end_text.tStart = t  # local t and not account for scr refresh
            end_text.tStartRefresh = tThisFlipGlobal  # on global time
            win.timeOnFlip(end_text, 'tStartRefresh')  # time at next scr refresh
            # add timestamp to datafile
            thisExp.timestampOnFlip(win, 'end_text.started')
            # update status
            end_text.status = STARTED
            end_text.setAutoDraw(True)
        
        # if end_text is active this frame...
        if end_text.status == STARTED:
            # update params
            pass
        
        # if end_text is stopping this frame...
        if end_text.status == STARTED:
            # is it time to stop? (based on global clock, using actual start)
            if tThisFlipGlobal > end_text.tStartRefresh + 10-frameTolerance:
                # keep track of stop time/frame for later
                end_text.tStop = t  # not accounting for scr refresh
                end_text.tStopRefresh = tThisFlipGlobal  # on global time
                end_text.frameNStop = frameN  # exact frame index
                # add timestamp to datafile
                thisExp.timestampOnFlip(win, 'end_text.stopped')
                # update status
                end_text.status = FINISHED
                end_text.setAutoDraw(False)
        
        # check for quit (typically the Esc key)
        if defaultKeyboard.getKeys(keyList=["escape"]):
            thisExp.status = FINISHED
        if thisExp.status == FINISHED or endExpNow:
            endExperiment(thisExp, win=win)
            return
        
        # check if all components have finished
        if not continueRoutine:  # a component has requested a forced-end of Routine
            routineForceEnded = True
            break
        continueRoutine = False  # will revert to True if at least one component still running
        for thisComponent in endComponents:
            if hasattr(thisComponent, "status") and thisComponent.status != FINISHED:
                continueRoutine = True
                break  # at least one component has not yet finished
        
        # refresh the screen
        if continueRoutine:  # don't flip if this routine is over or we'll get a blank screen
            win.flip()
    
    # --- Ending Routine "end" ---
    for thisComponent in endComponents:
        if hasattr(thisComponent, "setAutoDraw"):
            thisComponent.setAutoDraw(False)
    thisExp.addData('end.stopped', globalClock.getTime(format='float'))
    # using non-slip timing so subtract the expected duration of this Routine (unless ended on request)
    if routineForceEnded:
        routineTimer.reset()
    else:
        routineTimer.addTime(-10.000000)
    thisExp.nextEntry()
    
    # mark experiment as finished
    endExperiment(thisExp, win=win)


def saveData(thisExp):
    """
    Save data from this experiment
    
    Parameters
    ==========
    thisExp : psychopy.data.ExperimentHandler
        Handler object for this experiment, contains the data to save and information about 
        where to save it to.
    """
    filename = thisExp.dataFileName
    # these shouldn't be strictly necessary (should auto-save)
    thisExp.saveAsWideText(filename + '.csv', delim='auto')
    thisExp.saveAsPickle(filename)


def endExperiment(thisExp, win=None):
    """
    End this experiment, performing final shut down operations.
    
    This function does NOT close the window or end the Python process - use `quit` for this.
    
    Parameters
    ==========
    thisExp : psychopy.data.ExperimentHandler
        Handler object for this experiment, contains the data to save and information about 
        where to save it to.
    win : psychopy.visual.Window
        Window for this experiment.
    """
    if win is not None:
        # remove autodraw from all current components
        win.clearAutoDraw()
        # Flip one final time so any remaining win.callOnFlip() 
        # and win.timeOnFlip() tasks get executed
        win.flip()
    # mark experiment handler as finished
    thisExp.status = FINISHED
    # shut down eyetracker, if there is one
    if deviceManager.getDevice('eyetracker') is not None:
        deviceManager.removeDevice('eyetracker')
    logging.flush()


def quit(thisExp, win=None, thisSession=None):
    """
    Fully quit, closing the window and ending the Python process.
    
    Parameters
    ==========
    win : psychopy.visual.Window
        Window to close.
    thisSession : psychopy.session.Session or None
        Handle of the Session object this experiment is being run from, if any.
    """
    thisExp.abort()  # or data files will save again on exit
    # make sure everything is closed down
    if win is not None:
        # Flip one final time so any remaining win.callOnFlip() 
        # and win.timeOnFlip() tasks get executed before quitting
        win.flip()
        win.close()
    # shut down eyetracker, if there is one
    if deviceManager.getDevice('eyetracker') is not None:
        deviceManager.removeDevice('eyetracker')
    logging.flush()
    if thisSession is not None:
        thisSession.stop()
    # terminate Python process
    core.quit()


# if running this experiment as a script...
if __name__ == '__main__':
    # call all functions in order
    expInfo = showExpInfoDlg(expInfo=expInfo)
    thisExp = setupData(expInfo=expInfo)
    logFile = setupLogging(filename=thisExp.dataFileName)
    win = setupWindow(expInfo=expInfo)
    setupDevices(expInfo=expInfo, thisExp=thisExp, win=win)
    run(
        expInfo=expInfo, 
        thisExp=thisExp, 
        win=win,
        globalClock='float'
    )
    saveData(thisExp=thisExp)
    quit(thisExp=thisExp, win=win)
