

run('paradigm\PsychoPy_Code_audio_presentation\story-tone\merge_audio.m')

run("Analysis\auditory_phonetic_linguistic_feauturs\auditory_preprocessing\Spectrogramms.m")

f=dir("libs\")

f=f(contains({f.name},'.zip'))

for fs =f.'
unzip(['libs\' fs.name],'libs\')
end