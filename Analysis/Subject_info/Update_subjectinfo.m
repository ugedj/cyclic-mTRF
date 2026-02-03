%% Update_subjectinfo.m
% *** Step 1 ***
% This script loads the information of the questioner and behavioral data
% into a Matlab struct for better machine accessibility.
% Input:  is an Excel sheet (\Data\Raw_Data\Questionnaire Responses.xls)
% Output: PI.mat

% Author: Konrad Dapper (KD)
% Last update: 5 July 2025

clear all
clc
PI= struct();
% chose you setting 
run("Settings\exampel.m")


Sub=0;
%% Importing the data from the prescreening questionnaire (multiple lines per participant)
for j= 1:size(SheetsM,2)
    opts = spreadsheetImportOptions("NumVariables",...
        size(VariableNamesM.(Sheets_nameM{j}),2));

    % Specify sheet and range
    opts.Sheet = SheetsM{j};
    opts.DataRange = DataRangeM.(Sheets_nameM{j});

    % Specify column names and types
    opts.VariableNames = VariableNamesM.(Sheets_nameM{j});
    opts.VariableTypes = VariableTypesM.(Sheets_nameM{j});

    % Import the data
    QuestionnaireResponses = readtable(input_path,...
        opts, "UseExcel", false);
    for i=1:size(QuestionnaireResponses,1)

        if ~ismissing(QuestionnaireResponses(i,1).ParticipantID)
            Sub=QuestionnaireResponses(i,1).ParticipantID{1};
            Sub=str2num(Sub(4:end));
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

end


%% Importing the data from the prescreening questionnaire (ONE per participant)


for j= 1:size(Sheets,2)

    opts = spreadsheetImportOptions("NumVariables",...
        size(VariableNames.(Sheets_name{j}),2));

    % Specify sheet and range
    opts.Sheet = Sheets{j};
    opts.DataRange = DataRange.(Sheets_name{j});

    % Specify column names and types
    opts.VariableNames = VariableNames.(Sheets_name{j});
    opts.VariableTypes = VariableTypes.(Sheets_name{j});


    % Import the data
    QuestionnaireResponses = ...
        readtable("..\..\Data\Raw_Data\QuestionnaireResponses.xlsx",...
        opts, "UseExcel", false);

    Sub=0;
    for i=1:size(QuestionnaireResponses,1)

        if ~ismissing(QuestionnaireResponses(i,1).Participant)
            Sub=QuestionnaireResponses(i,1).Participant{1};
            Sub=str2num(Sub(4:end));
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
