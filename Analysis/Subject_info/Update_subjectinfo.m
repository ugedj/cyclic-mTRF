%% Update_subjectinfo.m
% *** Step 1 ***
% This script loads the information of the questioner and behavioral data % into a Matlab struct for better machine accessibility. 
% Input:  is an Excel sheet (\Data\Raw_Data\Questionnaire Responses.xls)
% Output: PI.mat

% Author: Konrad Dapper (KD)
% Last update: 5 July 2025

clear all
clc
PI= struct();

opts = spreadsheetImportOptions("NumVariables", 19);

% Specify sheet and range
opts.Sheet = "Prescreen Q";
opts.DataRange = "A2:S348";

% Specify column names and types
opts.VariableNames = ["ParticipantID", "Age", "Sex", "Handedness", "HighestLevelOfEducaitonAttained", "EnglishFirstLanguage", "LanguageDisorder", "VisualAuditoryImpairment", "LearningDisorderOrNeurologicalImpairment", "PreviousHeadInjury", "RegularMedications", "Language", "Exposure", "Speak", "Understand", "Read", "Write", "PrimaryMethodOfLearning", "Comment"];
opts.VariableTypes = ["string", "double", "string", "string", "string", "string", "string", "string", "string", "string", "string", "string", "string", "double", "double", "double", "double", "string", "string"];



% Import the data
QuestionnaireResponses = readtable("..\..\Data\Raw_Data\Questionnaire Responses.xlsx", opts, "UseExcel", false);

Sub=0;
for i=1:size(QuestionnaireResponses,1)

    if ~ismissing(QuestionnaireResponses(i,1).ParticipantID)
        Sub=Sub+1;
        ID=sprintf( 'S%03d', Sub );
        PI.(ID)=struct();
        PI.(ID).ParticipantID=QuestionnaireResponses(i,1).ParticipantID;
        for var=opts.VariableNames
            PI.(ID).Prescreen_Q.(var{1})= ...
                QuestionnaireResponses(i,:).(var{1});
        end
    else

        if ~ismissing(QuestionnaireResponses(i,:).(opts.VariableNames{12}))
            for var=opts.VariableNames(12:19)
                PI.(ID).Prescreen_Q.(var{1})= ...
                    cat(2,PI.(ID).Prescreen_Q.(var{1}),...
                    QuestionnaireResponses(i,:).(var{1}));
            end
        end

    end

end



Sheets(1)="ARHQ";
Sheets_name(1)="ARHQ";
VariableNames.ARHQ=["Participant", "Q1", "Q2", "Q3", "Q4", "Q5", "Q6", "Q7", "Q8", "Q9", "Q10", "Q11", "Q12", "Q13", "Q14", "Q15", "Q16", "Q17", "Q18", "Q19", "Q20", "Q21", "Q22", "Q23", "Q24", "Q25", "Q26", "Score"];
VariableTypes.ARHQ=["string", "double", "double", "double", "double", "double", "double", "double", "double", "double", "double", "double", "double", "double", "double", "double", "double", "double", "double", "double", "double", "double", "double", "double", "string", "string", "string", "double"];
DataRange.ARHQ="A2:AB128";

Sheets(2)="CTOPP";
Sheets_name(2)="CTOPP";
VariableNames.CTOPP = ["Participant", "MemoryForDigitsScore", "RapidLetterNamingScore", "NonwordRepetitionScore"];
VariableTypes.CTOPP = ["string", "double", "double", "string"];
DataRange.CTOPP = "A2:D128";

Sheets(3)="TOWRE-2";
Sheets_name(3)="TOWRE_2";
VariableNames.TOWRE_2 = ["Participant", "Age", "SWERawScore", "SWEScaledScore", "PDERawScore", "PDEScaledScore", "SumOfScaledScores", "TWREScore", "TWREPercentileRank"];
VariableTypes.TOWRE_2 = ["string", "double", "double", "double", "double", "double", "double", "double", "double"];
DataRange.TOWRE_2 = "A2:I128";


Sheets(4)="TROG-2";
Sheets_name(4)="TROG_2";
VariableNames.TROG_2 = ["Participant", "TotalBlocksPassed", "StandardScore", "Percentile", "NumberOfRepetitions", "NumberOfLexicalErrors", "BlocksWhereAllItemsFailed", "TotalOfErrorsInLast5Blocks", "OverallErrorPattern", "A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M", "N", "O", "P", "Q", "R", "S", "T"];
VariableTypes.TROG_2 = ["string", "double", "double", "double", "string", "double", "double", "double", "string", "string", "string", "string", "string", "string", "string", "string", "string", "string", "string", "string", "string", "string", "string", "string", "string", "string", "string", "string", "string"];
DataRange.TROG_2 = "A2:AC128";



Sheets(5)="TONI-4";
Sheets_name(5)="TONI_4";
VariableNames.TONI_4 = ["Participant", "Age", "RawScore", "IndexScore", "PercentileRank"];
VariableTypes.TONI_4 =  ["string", "double", "double", "double", "double"];
DataRange.TONI_4 = "A2:E128";


Sheets(6)="Audiometer Test";
Sheets_name(6)="PTA";
VariableNames.PTA = ["Participant", "right_1khz", "right_2khz", "right_4khz", "right_0_5khz",...
                                    "left_1khz", "left_2khz", "left_4khz", "left_0_5khz"];
VariableTypes.PTA =  ["string", "string", "string", "string", "string", "string", "string", "string", "string"];
DataRange.PTA = "A3:I128";



Sheets(7)="Post-Story Questions";
Sheets_name(7)="Post_Story_Questions";
VariableNames.Post_Story_Questions = ["Participant","FunnyStory_correct", "Fantasy_correct", "Boring_correct", "Realistic_correct", "Adventure_correct", "Boring2_correct", ...
                                  "FunnyStory_likeability", "Fantasy_likeability", "Boring_likeability", "Realistic_likeability", "Adventure_likeability", "Boring2_likeability"];
VariableTypes.Post_Story_Questions =  ["string", "double", "double", "double", "double", "double", "double", "double", "double", "double", "double", "double", "double"];


DataRange.Post_Story_Questions = "A3:M128";




for j= 1:size(Sheets,2)

    opts = spreadsheetImportOptions("NumVariables", size(VariableNames.(Sheets_name{j}),2));

    % Specify sheet and range
    opts.Sheet = Sheets{j};
    opts.DataRange = DataRange.(Sheets_name{j});

    % Specify column names and types
    opts.VariableNames = VariableNames.(Sheets_name{j});
    opts.VariableTypes = VariableTypes.(Sheets_name{j});


    % Import the data
    QuestionnaireResponses = readtable("..\..\Data\Raw_Data\Questionnaire Responses.xlsx", opts, "UseExcel", false);

    Sub=0;
    for i=1:size(QuestionnaireResponses,1)

        if ~ismissing(QuestionnaireResponses(i,1).Participant)
            Sub=Sub+1;
            ID=sprintf( 'S%03d', Sub );
            if strcmp(QuestionnaireResponses(i,1).Participant,PI.(ID).ParticipantID)
                PI.(ID).(Sheets_name{j})=struct();
                for var=opts.VariableNames
                    PI.(ID).(Sheets_name{j}).(var{1})= ...
                        QuestionnaireResponses(i,:).(var{1});
                end
            else
                disp('error detected')
            end
        end
    end
end

save('..\..\Data\PI.mat','PI')
