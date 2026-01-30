parallel.gpu.enableCUDAForwardCompatibility(true)
clear all
X=rand(1000,1000);

tic 
for i=1:1000
    X2=X;
    Y=eye(1000)/X;
end
toc

X=gpuArray(X);
tic 
   for i=1:1000
    X2=X;
    Y2=eye(1000)/X2;
   end
toc





tic 
   for i=1:1000
    X2=gather(X);
    Y3=gpuArray(eye(1000)/X2);
   end
toc



X=array(X)

%%

tic

y=gpuArray(y{1})
x=gpuArray(x{1})
[Cxx,Cxy,yl,folds] = olscovmat_V2(x,y,arg.sobs,sobs_perm,lags,arg.type,arg.zeropad,arg.verbose);
toc

f.X=X


parfor i=1:10

code = fileread("temp.m");

eval(code);

 
end


