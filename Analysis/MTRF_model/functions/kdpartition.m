function [stim_out,sobs_out,resp_out,accepted_out,sobs_perm_out] = kdpartition(stim_in,S_ID_in,resp_in,k,testfold,varargin)
%MTRFPARTITION  Partition data into folds for cross-validation.
%   [STRAIN,RTRAIN] = MTRFPARTITION(STIM,RESP,K) partitions the stimulus
%   and response data into K equal folds for cross-validation. STIM and
%   RESP are vectors or matrices of continuous data and are returned as
%   K-by-1 cell arrays. To utilize all available data, the number of
%   samples in each fold is rounded up and adjusted for in the size of the
%   last fold. If K is not specified, it is set to 10 by default.
%
%   [STRAIN,RTRAIN,STEST,RTEST] = MTRFPARTITION(STIM,RESP,K,TESTFOLD) holds
%   out the fold specified by TESTFOLD and returns it as a separate test
%   set. If TESTFOLD is not specified, it is chosen at random by default.
%
%   [...] = MTRFPARTITION(...,'PARAM1',VAL1,'PARAM2',VAL2,...) specifies
%   additional parameters and their values. Valid parameters are the
%   following:
%
%       Parameter   Value
%       'dim'       A scalar specifying the dimension to work along: pass
%                   in 1 to work along the columns (default), or 2 to work
%                   along the rows. Applies to both STIM and RESP.
%       'equal'     A numeric or logical specifying whether to return folds
%                   of equal size or use all available data: pass in 1 for
%                   equal folds, or 0 to use all available data (default).
%
%   See also CVPARTITION, MTRFCROSSVAL.
%
%   mTRF-Toolbox https://github.com/mickcrosse/mTRF-Toolbox

%   Authors: Mick Crosse <crossemj@tcd.ie>
%   Copyright 2014-2024 Lalor Lab, Trinity College Dublin.

% Parse input arguments
arg = parsevarargin(varargin);
il=0;
sobs_out=[];

for S_ID= S_ID_in
    S_ID=S_ID{1};
    il=il+1;
    stim=stim_in.(S_ID).';
    resp=resp_in{il} ;





    % Get dimensions
    xobs = size(stim,1);
    yobs = size(resp,1);

    % Check equal number of observations
    if ~isequal(xobs,yobs)
        error(['STIM and RESP arguments must have the same number of '...
            'observations.'])
    end


    accepted=-1; % default output;
    % Generate training set
    switch arg.partitiontype
        case 'standard'

            % Define fold size
        
                fold = floor(xobs/k);
     
            for i = 1:k
                idx = fold*(i-1)+1:min(fold*i,xobs);
                if i~= testfold
                    sobs(idx)=  i*ones(1,size(idx,2));
                else
                    sobs(idx)=  -1*ones(1,size(idx,2));
                end

            end
            sobs_perm=[0,0];

        case 'multiwindow'
            fold_n= floor(xobs/(arg.subsegment_size*k))
            for i = 1:k*fold_n
                idx = arg.subsegment_size*(i-1)+1:min(arg.subsegment_size*i,xobs);
                if mod(i,k)+1~= testfold
                    sobs(idx)=  mod(i,k)*ones(1,size(idx,2));
                else
                    sobs(idx)=  -1*ones(1,size(idx,2));
                end
            end
        case 'multiwindow_denoise'
            n_s= floor(xobs/(arg.subsegment_size));
            if arg.autocorr_padding
                n_s= floor(xobs/(arg.subsegment_size+8));
            end

            vars=zeros(1,n_s);
            for i = 1:n_s
                if ~arg.autocorr_padding
                    idx = arg.subsegment_size*(i-1)+1:min(arg.subsegment_size*i,xobs);
                else
                    idx = (arg.subsegment_size+8)*(i-1)+1:min((arg.subsegment_size+8)*i,xobs);
                end
                vars(i)=mean(var(resp(idx,:)));
            end
            v_mea=0;
            v_std=1e10;
            for i=1:100
                idx=find(abs(vars-v_mea)/v_std<arg.z_lim);
                v_mea=mean(vars(idx));
                v_std=std(vars(idx));
                if v_std==0
                    break
                end
            end
            accepted= size(idx,2)/n_s;

            idx_acpt=idx;
            fold_n=floor(size(idx,2)/k);
          
             if arg.perm_an
                N_perm=arg.perm_N;
                Map= zeros(N_perm,k);
                sobs_perm=zeros(N_perm,max(idx_acpt(1:k*fold_n)));
             else
                 sobs_perm=[0,0];
             end
            for ii = 1:k*fold_n
                i=idx_acpt(ii);
                temp_i=(mod(ii-1,k)+1);
                if arg.perm_an
                    Map(1,:)=1:k;
                    
                    if temp_i==1
                        Map(1,Map(1,:)==testfold)=-1;
                        indexmap=Map(1,:)>0;
                        folds_l=Map(1,indexmap);
                        for iperm=2:N_perm
                            
                            %out = randperm(k-1);
                            % while any(out==(1:k-1))
                            %     out = randperm(k-1);
                            % end
                            
                            Map(iperm,indexmap)=folds_l(randperm(k-1));
                            Map(iperm,Map(1,:)==-1)=-1;
                            %Map(iperm,Map(iperm,:)==testfold)=-1;
                        end
                    end
                    sobs_perm(:,i)=Map(:,temp_i);
                end
                
                if ~arg.autocorr_padding
                    idx = arg.subsegment_size*(i-1)+1:min(arg.subsegment_size*i,xobs);
                    if temp_i~= testfold
                        sobs(idx)=  temp_i*ones(1,size(idx,2));
                    else
                        sobs(idx)=  -1*ones(1,size(idx,2));
                    end   

                else
                    % autocorrelation
                    
                    
                    idx = (arg.subsegment_size+8)*(i-1)+1:min((arg.subsegment_size+8)*i,xobs);
                    if temp_i~= testfold
                        sobs(idx)=  temp_i*cat(2,zeros(1,8),ones(1,size(idx,2)-8));
                    else

                        sobs(idx)=  -1*cat(2,zeros(1,8),ones(1,size(idx,2)-8));
                    end
                end
            end
            if arg.perm_an
                temp= reshape(repmat(sobs_perm(1,:),arg.subsegment_size,1),1,size(sobs,2));
                if max(abs(sobs-temp))~=0
                    disp("incorrect permutation sobs")
                end
            end


    end
    stim=stim.';
   
    % This  should  never be actuvated the sectinon only rectrats and
    % a buck in the olds model
    if arg.zeropadd_partitions
        index =find(abs(sobs(2:end)-sobs(1:end-1))>0);
        zeros_stim=zeros(size(stim,1),arg.zeropadd_partitions_length);
        zeros_sobs=zeros(1,arg.zeropadd_partitions_length);
        zeros_resp=zeros(arg.zeropadd_partitions_length,size(resp,2));
        for ii=sort(index,'descend')
            stim=cat(2,stim(:,1:ii),zeros_stim,stim(:,ii+1:end));
            sobs=cat(2,sobs(:,1:ii),zeros_sobs,sobs(:,ii+1:end));
            resp=cat(1,resp(1:ii,:),zeros_resp,resp(ii+1:end,:));
        end
    end
    if size(sobs_out,1)==0
        sobs_out = sobs;
        stim_out = stim(:,1:size(sobs,2));
        resp_out = resp(1:size(sobs,2),:);
        accepted_out=accepted;
        sobs_perm_out=sobs_perm;
    else
        sobs_out = cat(2,sobs_out,...
                        zeros(1,arg.subsegment_size),...
                        sobs);
        stim_out = cat(2,stim_out,...
                        zeros(size(stim_out,1),arg.subsegment_size),...
                        stim(:,1:size(sobs,2)));
        resp_out = cat(1,resp_out,...
                        zeros(size(resp_out,2),arg.subsegment_size),...
                        resp(1:size(sobs,2),:));
        accepted_out=cat(1,accepted_out,accepted);
        sobs_perm_out=cat(2,sobs_perm_out,zeros(size(sobs_perm_out,1),1),sobs_perm);
    end
    
    sobs=[];
           if arg.perm_an
                temp= reshape(repmat(sobs_perm_out(1,:),arg.subsegment_size,1),1,size(sobs_out,2));
                if max(abs(sobs_out-temp))~=0
                    disp("incorrect permutation sobs")
                end
           else
               sobs_perm_out=[0,0];
            end
end



function arg = parsevarargin(varargin)
%PARSEVARARGIN  Parse input arguments.
%   [PARAM1,PARAM2,...] = PARSEVARARGIN('PARAM1',VAL1,'PARAM2',VAL2,...)
%   parses the input arguments of the main function.

% Create parser object
p = inputParser;

% Dimension to work along
errorMsg = 'It must be a positive integer scalar within indexing range.';
validFcn = @(x) assert(x==1||x==2,errorMsg);
addParameter(p,'dim',1,validFcn);

% Boolean arguments
errorMsg = 'It must be a numeric scalar (0,1) or logical.';
validFcn = @(x) assert(x==0||x==1||islogical(x),errorMsg);
addParameter(p,'equal',false,validFcn); % equal fold size


%partitiontype
partitiontypeOptions = {'standard','multiwindow','multiwindow_denoise'};
validFcn = @(x) any(validatestring(x,partitiontypeOptions));
addParameter(p,'partitiontype','standard',validFcn);



% zeropadd_partition
errorMsg = 'It must be a numeric scalar (0,1) or logical.';
validFcn = @(x) assert(x==0||x==1||islogical(x),errorMsg);
addParameter(p,'zeropadd_partitions',false,validFcn); % equal fold size


% zeropadd_partition_lnegth
errorMsg = 'It must be a numeric (0,1) or logical.';
validFcn = @(x) assert(isnumeric(x),errorMsg);
addParameter(p,'zeropadd_partitions_length',53,validFcn);


% zeropadd_partition
errorMsg = 'It must be a numeric scalar (0,1) or logical.';
validFcn = @(x) assert(x==0||x==1||islogical(x),errorMsg);
addParameter(p,'autocorr_padding',false,validFcn);

%z_lim
errorMsg = '';
validFcn = @(x) assert(isnumeric(x),errorMsg);
addParameter(p,'z_lim',5,validFcn);

%subsegment_size
errorMsg = 'It must be a numeric (0,1) or logical.';
validFcn = @(x) assert(isnumeric(x),errorMsg);
addParameter(p,'subsegment_size',64,validFcn);


%perm_an
errorMsg = 'It must be a numeric scalar (0,1) or logical.';
validFcn = @(x) assert(x==0||x==1||islogical(x),errorMsg);
addParameter(p,'perm_an',false,validFcn); % equal fold size
%perm_N
errorMsg = 'It must be a numeric (0,1) or logical.';
validFcn = @(x) assert(isnumeric(x),errorMsg);
addParameter(p,'perm_N',100,validFcn);

% Parse input arguments
parse(p,varargin{1,1}{:});
arg = p.Results;