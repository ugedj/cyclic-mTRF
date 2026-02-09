function EEG = Manuel_trigger_fix(EEG,Trig_fix,iiSub)




if isfield(Trig_fix.rm,sprintf( 'S%03d', iiSub ))
    temp= Trig_fix.rm.(sprintf( 'S%03d', iiSub ));
    for E=fields(temp).'
        index=[EEG.event.latency]>temp.(E{1}).latency;

        i=find([EEG.event.latency]==temp.(E{1}).latency)-1;

        EEG.urevent(i).type=temp.(E{1}).type;
        EEG.event(i).type=temp.(E{1}).type;

        EEG.urevent(i).edftype=temp.(E{1}).edftype;
        EEG.event(i).edftype=temp.(E{1}).edftype;

        EEG.urevent(i).latency=temp.(E{1}).latency;
        EEG.event(i).latency=temp.(E{1}).latency;


        EEG.urevent(index(2:end))=EEG.urevent(index);
        EEG.event(index(2:end))=EEG.event(index);

        EEG.urevent=EEG.urevent(1:(end-1));
        EEG.event=EEG.event(1:(end-1));


        for i=find(index(2:end))
            EEG.event(i).urevent=EEG.event(i).urevent-1;
        end

    end

end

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

