
function [maxR,bestLambda] = kd_find_bestLambda(conf_model,stats,neural_ICA,jj)

%Extracts the best lambda value.

% 12.11.2025

if conf_model.ICA_space
    if size(stats.r,1)>1
        [maxR,bestLambda] = max(squeeze(mean(mean(stats.r,2),4)).');
        temp=squeeze(mean(stats.r,2));
        if ~conf_model.merge_stories
            scale=neural_ICA.meanvar{jj};
        else
            scale=neural_ICA.(['SM' num2str(jj)]).meanvar;
        end
        scale=scale/sum(scale);
        for i_perm=1: size(maxR,2)
            temp2=squeeze(temp(i_perm,:,:));
            temp2=sum(times(temp2.*(temp2>0),scale),2);
            maxR(i_perm)= temp2(bestLambda(i_perm));
        end
    else
        [maxR,bestLambda] = max(squeeze(mean(mean(stats.r,2),4)));
        temp=squeeze(mean(stats.r,2));
        if ~conf_model.merge_stories
            scale=neural_ICA.meanvar{jj};
        else
            scale=neural_ICA.(['SM' num2str(jj)]).meanvar;
        end
        scale=scale/sum(scale);
        temp=sum((temp.*(temp>0)).*scale,2);
        maxR= temp(bestLambda);
    end
else
    if size(stats.r,1)>1
        [maxR,bestLambda] = max(squeeze(mean(mean(stats.r,2),4)).');
    else
        [maxR,bestLambda] = max(squeeze(mean(mean(stats.r,2),4)));
    end
end
end
