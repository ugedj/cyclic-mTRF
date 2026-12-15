function [xlag,y,r,err,M,Cxxi,Cxyi,mix]= setup_GUPU_variabels(stim,neural,neural_ICA,S_ID,conf_model)

% Pre-allocation of memory reserves the required space in advance, 
% minimizing dynamic memory allocation during runtime. This approach 
% significantly speeds up the computation by reducing memory fragmentation 
% and improving processing efficiency.


%12.12.2025 KD


% pramentes that shoudl be better adressed
arg.dim=1;
arg.split=1;
arg.window=0;
arg.zeropad=1;
arg.verbose=1;
arg.method="ridge";

%% applz ICA
if conf_model.ICA_space
    if ~conf_model.merge_stories
        iii=str2num(S_ID(2:end)); %fixed 8.7.2026  old 
       
        unmix=neural_ICA.weights{iii}*neural_ICA.sphere{iii};
        resp=(unmix*neural.').';
    else
        unmix=neural_ICA.(S_ID).weights{1}*neural_ICA.(S_ID).sphere{1};
        resp=(unmix*neural.').';
    end
else
    unmix=1;
    resp=neural;
end

mix=eye(size(unmix,1))/unmix;
if conf_model.back_projection
    switch conf_model.back_projection_type
        case"rejet_top_3"
            mix(:,1:3)=zeros(size(mix,1),3);
    end
end



if conf_model.dirTRF == 1
    x = stim.'; y = resp;
elseif conf_model.dirTRF == -1
    x = resp; y = stim.';
    [tmin,tmax] = deal(tmax,tmin);
end

% Format data in cell arrays
xobs=size(x,1);
xvar=size(x,2);




yobs=size(y,1);
yvar=size(y,2);


% Check equal number of observations
if ~isequal(xobs,yobs)
    error(['STIM and RESP arguments must have the same number of '...
        'observations.'])
end
fs=conf_model.fs;
% Convert time lags to samples
tmin = floor(conf_model.tmin/1e3*fs*conf_model.dirTRF);
tmax = ceil(conf_model.tmax/1e3*fs*conf_model.dirTRF);
lags = tmin:tmax;
arg.window = round(arg.window*fs);

% Compute sampling interval
delta = 1/fs;

% Get dimensions
xvar = unique(xvar);
yvar = unique(yvar);
nreg = numel(conf_model.lambdas);
nfold = numel(x);
switch conf_model.perm_type
    case'cycel_val_indep'

            switch conf_model.corr_correction_mtrf_replace
                case {'remove','remove_nr'}
                    nvar = xvar*numel(lags)+1;
                case {'replace-indep', 'replace-indep_nr'}
                    nvar = 2*sum(~conf_model.independent_channel)*numel(lags)+1;
                case 'replace-dep'
                    nvar = (sum(~conf_model.independent_channel)+sum(conf_model.independent_channel))*numel(lags)+1;
                case {'append' ,'append_nr'}
                    nvar = (2*sum(~conf_model.independent_channel)+sum(conf_model.independent_channel))*numel(lags)+1;
                case {'pred','replace-dep-val'}
                    nvar = sum(~conf_model.independent_channel)*numel(lags)+1;
                case {'replace-dep-val-multi'}
                            nvar = size( conf_model.w_red_L,2)*sum(~conf_model.independent_channel)*numel(lags)+1;

            end
        %nvar = 2*sum(~conf_model.independent_channel)*numel(lags)+1;
    otherwise
        nvar = xvar*numel(lags)+1;
end
nlag = 1;


% Truncate output
if ~arg.zeropad
    [y,yobs] = truncate(y,tmin,tmax,yobs);
    y=y{1};
end
if arg.window
    nwin = sum(floor(yobs/arg.window));
else
    nwin = nfold;
end

% Verbose mode
% if arg.verbose
%     v = verbosemode([],[],nfold);
% end
if strcmp(conf_model.perm_type,'cycel')

    x=cat(1,x(end-tmax:end,:),x,x(1:-tmin-1,:));
    xlag= lagGen(x,lags,0,1);
    xlag= cat(1,xlag,xlag);
    
else
    xlag= lagGen(x,lags,arg.zeropad,1);
end
% Set up sparse regularization matrix
M = regmat(nvar,arg.method)/delta;


r=zeros(conf_model.perm_N,yvar);
err=zeros(conf_model.perm_N,yvar);


% Initialize variables



Cxxi = zeros(conf_model.folds,nvar,nvar,nlag);
Cxyi = zeros(conf_model.folds,nvar,yvar,nlag);



end

function v = verbosemode(v,fold,nfold,stats)
%VERBOSEMODE  Execute verbose mode.
%   V = VERBOSEMODE(V,FOLD,NFOLD,STATS) prints details about the progress
%   of the main function to the screen.

if isempty(fold)
    v = struct('msg',[],'h',[],'tocs',0);
    fprintf('\nTrain on %d folds, validate on 1 fold\n',nfold-1)
elseif fold == 0
    fprintf('Training/validating model\n')
    v.msg = ['%d/%d [',repmat(' ',1,nfold),']\n'];
    v.h = fprintf(v.msg,fold,nfold);
elseif fold <= nfold
    if fold == 1 && toc < 0.1
        pause(0.1)
    end
    v.tocs = v.tocs + toc;
    fprintf(repmat('\b',1,v.h))
    v.msg = ['%d/%d [',repmat('=',1,fold),repmat(' ',1,nfold-fold),'] - ',...
        '%.3fs/fold\n'];
    v.h = fprintf(v.msg,fold,nfold,v.tocs/fold);
end
if fold < nfold
    tic
elseif fold > nfold
    rmax = mean(stats.r,1); rmax = max(rmax(:));
    emax = mean(stats.err,1); emax = max(emax(:));
    fprintf('val_correlation: %.4f - val_error: %.4f\n',rmax,emax)
end
end