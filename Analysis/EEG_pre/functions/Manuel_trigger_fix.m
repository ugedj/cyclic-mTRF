function EEG = Manuel_trigger_fix(EEG,Trig_fix,iiSub)

% This function loops through the EEGLAB events, removing or adding
% triggers as specified in the appropriate settings file.

%% removing trigger
if isfield(Trig_fix.rm,sprintf( 'S%03d', iiSub ))
    temp= Trig_fix.rm.(sprintf( 'S%03d', iiSub ));
    for E=fields(temp).'
        EE=temp.(E{1});
        %%
        Ei=([EEG.event.latency]==EE.latency);
        Ei=Ei+strcmp({EEG.event.type},EE.type);

        EEG.event=EEG.event(Ei~=2);
        EEG.urevent=EEG.urevent(Ei~=2);
        for ii=1:size(EEG.event,2)
            EEG.event(ii).urevent=ii;
        end
    end

end

%% adding trigger
if isfield(Trig_fix.add,sprintf( 'S%03d', iiSub ))
    temp= Trig_fix.add.(sprintf( 'S%03d', iiSub ));
    for E=fields(temp).'
        index=[EEG.event.latency]>temp.(E{1}).latency;
        EEG.urevent([false,index])=EEG.urevent(index);
        EEG.event([false,index])=EEG.event(index);
        for i=find([false,index])
            EEG.event(i).urevent=EEG.event(i).urevent+1;
        end
        i=min(find(index));
        EEG.urevent(i).type=temp.(E{1}).type;
        EEG.event(i).type=temp.(E{1}).type;

        EEG.urevent(i).edftype=temp.(E{1}).edftype;
        EEG.event(i).edftype=temp.(E{1}).edftype;

        EEG.urevent(i).latency=temp.(E{1}).latency;
        EEG.event(i).latency=temp.(E{1}).latency;
    end
end
end

