function   kdsave(conf_model,accepted,rAll,rAll_val,modelAll,lamda_model)
%After training and validation, the program saves the completed model to a 
% designated file. This allows you to reload and reuse the model later for 
% prediction, analysis, or further refinement, without the need to retrain 
% it from scratch.

% 12.11.2025 KD

svpath=['..\..\Data\model\kdmrtf_modelsV10\' conf_model.namm '\' conf_model.nammc];
        mkdir(svpath)
        save([svpath '\accepted'],'accepted')
        save([svpath '\rAll'],'rAll')
        save([svpath '\rAll_val'],'rAll_val') % on offerfitte R values
        save([svpath '\modelAll'],'modelAll')
        save([svpath '\lamda_model'],'lamda_model')
end