


conf_model.path_in_CND='../../Data/Processed_Data_BIDS/%s/CND';
conf_model.path_out_ICA='../../Data/Processed_Data_BIDS/%s/CND_ICA';


conf_model.perm_an=false;
conf_model.perm_N=1;
conf_model.corr_correction=false;
conf_model.perm_type='non';
conf_model.corr_correction_mtrf=false;
conf_model.perm_fixed_channel=[];
conf_model.partitiontype='multiwindow_denoise';  
   conf_model.folds=[6];
       conf_model.validation_label=1;
conf_model.subsegment_size=64;  % in sampel  
   % artifactrejection 
        conf_model.z_lim=5;  
   % settings used fore testing(pleas irgnor)     
        conf_model.zeropadd_partitions=false;    %  all subsegements are zero padded(only) 
        conf_model.zeropadd_partitions_length=53;%  length of the zero padding in sampel points   
        conf_model.autocorr_padding=false;       %  only intend for testing 
                                             