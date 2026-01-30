function [sobs_perm,fixed_chan] = kd_get_sobs_perm_cycel(sobs_perm,scale,sobs,fixed_chan,nlags,bias)

%The sobs_perm object generates a matrix containing the configurations 
% for permutation analysis.

% cyclic pemruation analysis 

%12.11.2025 KD

sobs_perm= circshift(sobs,sobs_perm);

fixed_chan=repmat(fixed_chan,1,nlags);
if bias
    fixed_chan=cat(2,true,fixed_chan);
end



end