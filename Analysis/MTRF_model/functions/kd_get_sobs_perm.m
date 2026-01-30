function [sobs_perm,fixed_chan] = kd_get_sobs_perm(sobs_perm,scale,sobs,fixed_chan,nlags,bias)

%The sobs_perm object generates a matrix containing the configurations 
% for permutation analysis.

% local shuffel pemruation analysis 

sobs_perm =reshape(repmat(sobs_perm,scale,1),1,scale*size(sobs_perm,2));

if nargin>3
 fixed_chan=repmat(fixed_chan,1,nlags);
 if bias
     fixed_chan=cat(2,true,fixed_chan);
 end
end


end