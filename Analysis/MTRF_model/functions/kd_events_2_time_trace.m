function res= kd_events_2_time_trace(stim,conf)
%KD_EVENTS_2_TIME_TRACE Summary converts a struct containg an into a time
%trace that can be better alighnt to the stimulus

%12.11.2025 KD

scale= conf.fs_model/stim.fs;

M=max([stim.event.latency])+max([stim.event.duration])

m=min([stim.event.latency])-max([stim.event.duration])

M=round(M*scale)
m=round(m*scale)

res.stim=zeros(conf.dim,M-m+1);

res.time=1/conf.fs_model *[m:M]

%%  define Kernal (aka the time trace of indeviduall events )

switch conf.type

    case 'onset_word'
        func=@onset;
        if conf.ignor_gaps
            stim.event=stim.event( ...
                find(~strcmp([stim.event(:).lable],'')) ...
                );
        end
    case 'marcov_phonem'
        func=@marcov_phonem;
        conf.stim= stim;
        if conf.ignor_gaps
            stim.event=stim.event( ...
                find(~contains([stim.event(:).lable_simpel],'_')) ...
                );
        end

    otherwise
        disp('please define a function type')
end


%% creation the time cause
for i=1:size(stim.event,2)
    temp=stim.event(i);
    d=max([round(scale*(temp.duration)),conf.duration]);

    s=round(scale*temp.latency)+1-m;
    e= s+ d-1;

    conf.i=i;
    res.stim(:,s:e)=func(conf,d);


end




    function x= onset(conf,b)
        dur=conf.duration;
        x=zeros(conf.dim,b);

        x(:,1:dur)=ones(conf.dim,dur);
    end

    function x= marcov_phonem(conf,b)
        x=zeros(conf.dim,b);
        ii=0;
        dur=conf.duration;
        j=find(strcmp(conf.Model.ledger,...
            conf.stim.event(conf.i).lable_simpel));
        if conf.i-1>0
            i=find(strcmp(conf.Model.ledger,...
                conf.stim.event(conf.i-1).lable_simpel));
        else
            i=0;

        end
        for l=conf.layout
            ii=ii+1;
            switch l{1}

                case 'entropy'
                    x(ii,1:dur)= conf.Model.E(j)*ones(1,dur).';
                case 'supris'
                    if i==0
                        x(ii,1:dur)= 0*ones(1,dur).';
                    else
                        x(ii,1:dur)= conf.Model.S(i,j)*ones(1,dur).';
                    end

            end
        end
    end

end

