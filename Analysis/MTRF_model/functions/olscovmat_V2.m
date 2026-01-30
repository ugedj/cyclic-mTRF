function [Cxx,Cxy,y,folds] = olscovmat_V2(x,y,sobs,sobs_perm,lags,type,zeropad,verbose)

% modified version of OLSCOVMAT of the olscovmatfunction from the 
% conventional mTRF toolbox  

% 12.12.2025 KD 

%% conventiocn mtrF model 

%OLSCOVMAT  Covariance matrices for ordinary least squares estimation.
%   [CXX,CXY] = OLSCOVMAT(X,Y,LAGS) returns the covariance matrices for
%   ordinary least squares (OLS) estimation using time-lagged features of
%   X. X and Y are matrices or cell arrays containing corresponding trials
%   of continuous data. LAGS is a vector of time lags in samples.
%
%   If X or Y are matrices, it is assumed that the rows correspond to
%   observations and the columns to variables. If they are cell arrays
%   containing multiple trials, the covariance matrices of each trial are
%   summed to produce CXX and CXY.
%
%   [CXX,CXY,FOLDS] = OLSCOVMAT(...) returns cell arrays containing the
%   individual folds in a structure with the following fields:
%       'xlag'      -- design matrices containing time-lagged features of X
%       'Cxx'       -- autocovariance matrices of XLAG
%       'Cxy'       -- cross-covariance matrices of XLAG and Y
%
%   [...] = OLSCOVMAT(X,Y,LAGS,TYPE) specifies the type of model that the
%   covariance matrices will be used to fit. Pass in 'multi' for TYPE to
%   use all lags simultaneously (default), or 'single' to use each lag
%   individually.
%
%   [...] = OLSCOVMAT(X,Y,LAGS,TYPE,ZEROPAD) specifies whether to zero-pad
%   the outer rows of the design matrix or delete them. Pass in 1 for
%   ZEROPAD to zero-pad them (default), or 0 to delete them.
%
%   [...] = OLSCOVMAT(X,Y,LAGS,TYPE,ZEROPAD,VERBOSE) specifies whether to
%   execute in verbose mode. Pass in 1 for VERBOSE to execute in verbose
%   mode (default), or 0 to execute in non-verbose mode.
%
%   See also COV, LSCOV, MLSCOVMAT.
%
%   mTRF-Toolbox https://github.com/mickcrosse/mTRF-Toolbox

%   Authors: Mick Crosse <crossemj@tcd.ie>
%            Nate Zuk <zukn@tcd.ie>
%   Copyright 2014-2024 Lalor Lab, Trinity College Dublin.

% Set default values
if nargin < 4 || isempty(type)
    type = 'multi';
end
if nargin < 5 || isempty(zeropad)
    zeropad = true;
end
if nargin < 6 || isempty(verbose)
    verbose = true;
end

% Get dimensions
xvar = size(x{1},2);
yvar = size(y{1},2);
nfold = sum(unique(sobs)>0);


switch type
    case 'multi'
        nvar = xvar*numel(lags)+1;
        nlag = 1;
    case 'single'
        nvar = xvar+1;
        nlag = numel(lags);
end
if nargout > 2
    ncell = nfold;
else
    ncell = 1;
end

% Verbose mode
if verbose
    v = verbosemode([],0,nfold);
end

% Initialize variables
CxxInit = zeros(nvar,nvar,nlag);
CxyInit = zeros(nvar,yvar,nlag);
Cxx = CxxInit;
Cxy = CxyInit;
Cxxi = cell(ncell,1);
Cxyi = cell(ncell,1);
xlag = cell(ncell,1);
ii = 1;

%% this part is effect by the new mode



% Generate design matrix

xlag= lagGen(x{1},lags,zeropad,1);
xlags={};
ys={};
for i = 1:nfold
    temp=unique(sobs);
    temp= temp(temp>0);

    switch type

        case 'multi'
            
            if size(sobs_perm,1)==1
                index_y=(sobs==temp(i));
                index_x=(sobs_perm==temp(i));
                xlags(i)={xlag(index_x,:)};
                ys(i)={y{1}(index_y,:)};
                % Compute covariance matrices
                Cxxi{ii} = xlag(index_x,:)'*xlag(index_x,:);
                Cxyi{ii} = xlag(index_x,:)'*y{1}(index_y,:);
            else
                index_y=(sobs==temp(ii));
                index_x=(sobs_perm==temp(ii));
                xlags(ii)={xlag(index_x)};
                ys(ii)={y{1}(index_y,:)};
                % Compute covariance matrices
                Cxxi{ii} = xlag(index_x)'*xlag(index_x);
                Cxyi{ii} = xlag(index_x)'*y{1}(index_y,:);

            end
                


            case 'single'
            
                index=find(sobs==temp(ii));
                
                % Initialize cells
                Cxxi{ii} = CxxInit;
                Cxyi{ii} = CxyInit;

                for j = 1:nlag

                    % Index lag
                    idx = [1,xvar*(j-1)+2:xvar*j+1];

                    % Compute covariance matrices
                    Cxxi{ii}(:,:,j) = xlag{ii}(index,idx)'*xlag{ii}(index,idx);
                    Cxyi{ii}(:,:,j) = xlag{ii}(index,idx)'*y{1}(index,:);

                end

            end

            % Sum covariance matrices
            Cxx = Cxx + Cxxi{ii};
            Cxy = Cxy + Cxyi{ii};

            if nargout > 2
                ii = ii+1;
            end

            % Verbose mode
            if verbose
                v = verbosemode(v,i,nfold);
            end

    end
    y=ys;
    % Format output
    if nargout > 2
        folds = struct('xlag',{xlags},'Cxx',{Cxxi},'Cxy',{Cxyi});
    end

function v = verbosemode(v,fold,nfold)
%VERBOSEMODE  Execute verbose mode.
%   V = VERBOSEMODE(V,FOLD,NFOLD) prints details about the progress of the
%   main function to the screen.

if fold == 0
    v = struct('msg',[],'h',[],'tocs',0);
    fprintf('Computing covariance matrices\n')
    v.msg = ['%d/%d [',repmat(' ',1,nfold),']\n'];
    v.h = fprintf(v.msg,fold,nfold);
else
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
end