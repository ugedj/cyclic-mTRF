function conf_model = kd_corr_correction_mtrf_sub(stim,conf_model,nl)



conf_model_set=kd_corr_correction_mtrf(stim,conf_model,nl);

N_inputs=size(stim,2)+1;

temp= ones(1,nl(end));
for i=1:size(stim,2)
    temp(conf_model.independent_channel{i}+nl(i))=...
        zeros(1,size(conf_model.independent_channel{i},2));
end

conf_modelt=conf_model;
conf_modelt.independent_channel=~temp;

tmin=conf_model.tmin/1000;
tmax=conf_model.tmax/1000;
fs=conf_model.fs;

index_tmin=floor(tmin*fs);
index_tmax=ceil(tmax*fs);

   
stim_datai=kd_aligne_stim_to_neural(stim,[],conf_modelt,'All');

for is =conf_model.stories
    w_red.(['S' num2str(is)])=zeros(1+sum(~temp)*(index_tmax-index_tmin+1),sum(temp));
    x=stim_datai.(['S' num2str(is)]);    
    x=x(~logical(temp),:) ;
   
    X_spect=lagGen( x.',[index_tmin:index_tmax],1,1);

    pred.(['S' num2str(is)])=(X_spect*conf_model_set.w_red.(['S' num2str(is)])).';
end




stim_datait= stim_datai;

stimt=stim;
duplicates=[];
%% fittine iertative models
for i=1:size(conf_model.independent_channel_sub',2)-1
    conf_modelt=conf_model;
    conf_modelt.independent_channel=conf_model.independent_channel_sub(:,i);



    % prep stim

    index=[];
     index2=[];
          index3=[];
    for ii = 1:size( conf_model.independent_channel,1)


        A=[conf_model.independent_channel{ii},conf_modelt.independent_channel{ii}].';
        u = unique(A);
        duplicates = cat(2,duplicates ,u(histc(A,u) > 1));

        duplicates = sort(duplicates);


        % selecting indepene variables
        if size(duplicates,1)~=0
            conf_modelt.independent_channel{ii}=1:size(duplicates,1);
            nlt=nl;
            temp=zeros(1,nl(ii+1)-nl(ii));
            temp(duplicates)=ones(1,size(duplicates,1));
            index=cat(2,index,temp);
            index2=cat(2,index2,temp);
            index3=cat(2,index3,zeros(1,nl(ii+1)-nl(ii)));
            nlt(ii+1: end) =  nlt(ii+1: end) - size(conf_model.independent_channel{ii},2) +size(conf_modelt.independent_channel{ii},2);


            for is =conf_model.stories


                if  strcmp(stim{ii}.type,'event')
                    for it = 1:size(stim{ii}.(['S' num2str(is)]),2)
                        stimt{ii}.(['S' num2str(is)])(it).vector=stim{ii}.(['S' num2str(is)])(it).vector(duplicates);
                    end
                else
                    stimt{ii}.(['S' num2str(is)])=stimt{ii}.(['S' num2str(is)])(:,duplicates);
                end
            end
        else
            index=cat(2,index,ones(1,nl(ii+1)-nl(ii)));
            index3=cat(2,index3,ones(1,nl(ii+1)-nl(ii)));
        end


    end
    %% modeling
    for is =conf_model.stories
        stim_datait.(['S' num2str(is)])=stim_datai.(['S' num2str(is)])(logical(index),:);
    end
    conf_modeltt=kd_corr_correction_mtrf(stimt,conf_modelt,nlt,stim_datait);

    %% reducing dependet




    temp= ones(1,nlt(end));
    for i_nl=1:size(stimt,2)
        temp(conf_modelt.independent_channel{i_nl}+nlt(i_nl))=...
            zeros(1,size(conf_modelt.independent_channel{i_nl},2));
    end
    for is =conf_model.stories
        x=stim_datai.(['S' num2str(is)])(logical(index),:);

        y=x(logical(temp),:) ;
        x=x(~logical(temp),:) ;

        X_spect=lagGen( x.',[index_tmin:index_tmax],1,1);
        
        pred2=(X_spect*conf_modeltt.w_red.(['S' num2str(is)])).';


        pred0= pred.(['S' num2str(is)]);


        

        a=mean(mean(pred0.*pred2));
        b=mean(mean(pred2.*pred2));

        pred1=pred0-a/b *pred2;

      c=mean(mean(pred1.*pred1));

     
        w_red.(['S' num2str(is)])= conf_model_set.w_red.(['S' num2str(is)])
        if i==1

            w_red_L(i).(['S' num2str(is)])=zeros(size(w_red.(['S' num2str(is)])));

            w_red_L(i).(['S' num2str(is)])(logical([1,repmat(index2,1,(index_tmax-index_tmin+1))]),:)...
                =conf_modeltt.w_red.(['S' num2str(is)]);

        end

        
        w_red_L(i+1).(['S' num2str(is)])=zeros(size(w_red.(['S' num2str(is)])));
        
        w_red_L(i+1).(['S' num2str(is)]) = conf_model_set.w_red.(['S' num2str(is)])...
                                        -a/b*w_red_L(i).(['S' num2str(is)]);


        
        
   %      temp= ones(1,nl(end));
   %      for itt=1:size(stim,2)
   %          temp(conf_model.independent_channel{itt}+nl(itt))=...
   %              zeros(1,size(conf_model.independent_channel{itt},2));
   %      end
   % 
   % 
   %       x=stim_datai.(['S' num2str(is)]);    
   %  x=x(~logical(temp),:) ;
   % 
   %  X_spect=lagGen( x.',[index_tmin:index_tmax],1,1);
   % 
   %   pred11=(X_spect* w_red_L(i+1).(['S' num2str(is)])).';
   %   plot(abs(pred1-pred11))

   if isfield(conf_model,'independent_channel_sub_scale')
       scales=conf_model.independent_channel_sub_scale.';

   else
       scales=ones(1,size(conf_model.independent_channel_sub',2));
   end

   if i==1

     w_red_L(1).(['S' num2str(is)])=scales(i)*sqrt(1/b)*w_red_L(1).(['S' num2str(is)]);

   end

    w_red_L(i+1).(['S' num2str(is)])=scales(i+1)*sqrt(1/c)*w_red_L(i+1).(['S' num2str(is)]);

  



    end
  
end

if isfield(conf_model,'independent_channel_sub_select')
    w_red_L = w_red_L( conf_model.independent_channel_sub_select);
end

conf_model=conf_model_set;
conf_model.w_red_L=w_red_L;
end