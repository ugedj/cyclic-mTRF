
%***Warning****:This script configures the preprocessing should only be 
%considered an outline.

%% setting for tha data partioning 

conf_model.subsegment_size=64;  % Specifies the size of the data segments 
                                % used for partitioning.
conf_model.z_lim=5;             % Standard deviation threshold beyond which 
                                % an epoch is considered an outlier.

%% These are the default parameters required for the script to execute properly. 
% Please do not make changes unless you have a valid reason to do so.

        conf_model.zeropadd_partitions=false;    %  all subsegements are zero padded(only) 
        conf_model.zeropadd_partitions_length=53;%  length of the zero padding in sampel points   
        conf_model.autocorr_padding=false;       %  only intend for testing 
        conf_model.validation_label=1;
        conf_model.perm_an=false;
        conf_model.perm_N=1;
        conf_model.corr_correction=false;
        conf_model.perm_type='non';
        conf_model.corr_correction_mtrf=false;
        conf_model.perm_fixed_channel=[];
        conf_model.folds=[6];
        conf_model.partitiontype='multiwindow_denoise';  