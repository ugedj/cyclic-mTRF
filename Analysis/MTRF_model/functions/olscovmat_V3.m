function  [Cxxi,Cxyi]=olscovmat_V3(xlag,y,sobs,sobs_perm,fixed)


% modified version of OLSCOVMAT of the olscovmatfunction from the 
% conventional mTRF toolbox  

% 12.12.2025 KD 




index=unique(sobs);
index=sort(index(index~=0));

ii=0;

for i = index
    ii=ii+1;
    % shuffeling 
    
    index_y=(sobs==i);
    xt(:,fixed)=xlag(index_y,fixed);

    index_x=(sobs_perm==i);
    xt(:,~fixed)=xlag(index_x,~fixed);

    % Compute covariance matrices
    Cxxi(ii,:,:) = xt'*xt;
    Cxyi(ii,:,:) = xt'*y(index_y,:);

end


end










