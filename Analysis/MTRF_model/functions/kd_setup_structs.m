function [rAll,rAll_val,modelAll,accepted] = kd_setup_structs(conf_model)
        if conf_model.merge_stories
            prefix='SM';
            index=conf_model.merge_stories_list;
        else
            prefix='S';
            index=1:6;
        end
        for jj=index
            rAll.([prefix num2str(jj)])=[];
            rAll_val.([prefix num2str(jj)])=[];
            modelAll.([prefix num2str(jj)])=[];
            accepted.([prefix num2str(jj)])=[];
        end
end
