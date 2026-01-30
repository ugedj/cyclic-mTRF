
clear all

path_in='..\..\Data\EEG\CND_128_ICA';
path_in2='..\..\Data\EEG\CND_128';
path_in3='..\..\Data\EEG\EEG_filterd_512';


run addPathDependencies.m

files=dir(path_in)
files=files(contains({files.name},'.mat'))

for f = files.'
    neuralICA=load([path_in '\' f.name] ).neural
    neuralraw=load([path_in2 '\' f.name] ).neural
    for i =1:size(neuralICA.data,2)

        % setName = [path_in3,'/' f.name(1:end-4),'.set'];
        %
        % disp(['Loading EEG data: ',setName])
        % EEG = pop_loadset('filename',setName);

        neuralraw.data{:,i}=neuralraw.data{:,i}- movmean(neuralraw.data{:,i},5*neuralICA.fs);
        unmix=neuralICA.weights{1}*neuralICA.sphere{1};             % IC= ummix EEG
        mix=eye(size(unmix,1))/unmix;                               % EEG= mix IC
        EEG.icawinv=mix;

        % EEG.icaact = neuralICA.data{i}
        %
        % EEG.icasphere =neuralICA.sphere{i}
        %
        %
        % EEG.data=neuralraw.data{i}
        % EEG.ref= ''
        % EEG.nbchan= size(neuralraw.data{i},2)
        % EEG.icachansind=size(neuralraw.data{i},2);
        % EEG.srate=neuralraw.fs
        %
        % EEG.chanlocs= neuralraw.chanlocs(1:64)
        % EEG = iclabel(EEG)


        EEG.pnts=size(neuralICA.data{i},1);
        EEG.icaact=neuralICA.data{i}.';
        EEG.srate=neuralraw.fs;
        autocorr = eeg_autocorr(EEG)
        EEG.trials=1;
        EEG.icaweights=neuralICA.weights{i}

        ncomp=64
        topo = zeros(32, 32, 1, ncomp);
        for it = 1:ncomp
            if ~exist('OCTAVE_VERSION', 'builtin')
                [~, temp_topo] = ...
                    topoplotFast(EEG.icawinv(:, it), neuralraw.chanlocs(1:64), ...
                    'noplot', 'on');
            else
                [~, temp_topo] = ...
                    topoplot(EEG.icawinv(:, it), neuralraw.chanlocs(1:64), ...
                    'noplot', 'on', 'gridscale', 32);
            end
            temp_topo(isnan(temp_topo)) = 0;
            topo(:, :, 1, it) = temp_topo / max(abs(temp_topo(:)));
        end

        % %% calc psd
        psd = eeg_rpsd(EEG, 100);
        %
        % % extrapolate or prune as needed
        nfreq = size(psd, 2);
        if nfreq < 100
            psd = [psd, repmat(psd(:, end), 1, 100 - nfreq)];
        end
        %
        % undo notch filter
        for linenoise_ind = [50, 60]
            linenoise_around = [linenoise_ind - 1, linenoise_ind + 1];
            difference = bsxfun(@minus, psd(:, linenoise_around), ...
                psd(:, linenoise_ind));
            notch_ind = all(difference > 5, 2);
            if any(notch_ind)
                psd(notch_ind, linenoise_ind) = mean(psd(notch_ind, linenoise_around), 2);
            end
        end
        %
        % % normalize
        psd = bsxfun(@rdivide, psd, max(abs(psd), [], 2));
        % reshape and cast
        psd = single(permute(psd, [3 2 4 1]));



        labels = run_ICL('default', topo, psd, autocorr)

    {'Brain', 'Muscle', 'Eye', 'Heart', ...
     'Line Noise', 'Channel Noise', 'Other'};
max(labels(:,:))
    end
    %save([path_out '\' f.name],"neural")
end