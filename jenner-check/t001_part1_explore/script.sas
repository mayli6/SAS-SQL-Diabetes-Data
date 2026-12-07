/*8.1 - Analysis of Variables Found in Dataset – DIABETES_DS*/
TITLE1 'Structure Display of DIABETES_DS Dataset';
TITLE2 '(Data Dictionary)';
FOOTNOTE '-----END-----';

PROC CONTENTS DATA = DMFT4992.DIABETES_DS;
RUN;

/**************************************************/

/*8.2 - Univariate Analysis on Categorical Variables*/
/*Categorical Variable 1 - Age*/
TITLE 'Univariate Analysis of Categorical Variable - Age';
PROC FREQ DATA = DMFT4992.DIABETES_DS;
TABLE Age;
RUN;
ODS GRAPHICS / RESET WIDTH=4.0 IN HEIGHT=3.0 IN IMAGEMAP;
PROC SGPLOT DATA = DMFT4992.DIABETES_DS;
VBAR Age;
TITLE1 'Frequency of Age Ranges in DIABETES_DS';
RUN;

/**************************************************/

/*Categorical Variable 2 - Alcohol*/
TITLE 'Univariate Analysis of Categorical Variable - Alcohol';
PROC FREQ DATA = DMFT4992.DIABETES_DS;
TABLE Alcohol;
RUN;
ODS GRAPHICS / RESET WIDTH=4.0 IN HEIGHT=3.0 IN IMAGEMAP;
PROC SGPLOT DATA = DMFT4992.DIABETES_DS;
VBAR Alcohol;
TITLE 'Frequency of Alcohol Consumptions in DIABETES_DS';
RUN;

/**************************************************/

/*Categorical Variable 3 - BPLevel*/
TITLE 'Univariate Analysis of Categorical Variable - BPLevel';
PROC FREQ DATA = DMFT4992.DIABETES_DS;
TABLE BPLevel;
RUN;
ODS GRAPHICS / RESET WIDTH=4.0 IN HEIGHT=3.0 IN IMAGEMAP;
PROC SGPLOT DATA = DMFT4992.DIABETES_DS;
VBAR BPLevel;
TITLE 'Frequency of Blood Pressure Levels in DIABETES_DS';
RUN;

/**************************************************/

/*Categorical Variable 4 - Diabetic*/
TITLE 'Univariate Analysis of Categorical Variable - Diabetic';
PROC FREQ DATA = DMFT4992.DIABETES_DS;
TABLE Diabetic;
RUN;
ODS GRAPHICS / RESET WIDTH=4.0 IN HEIGHT=3.0 IN IMAGEMAP;
PROC SGPLOT DATA = DMFT4992.DIABETES_DS;
VBAR Diabetic;
TITLE 'Number of Participants with Diabetes in DIABETES_DS';
RUN;

/**************************************************/

/*Categorical Variable 5 - Family_Diabetes*/
TITLE 'Univariate Analysis of Categorical Variable - Family_Diabetes';
PROC FREQ DATA = DMFT4992.DIABETES_DS;
TABLE Family_Diabetes;
RUN;
ODS GRAPHICS / RESET WIDTH=4.0 IN HEIGHT=3.0 IN IMAGEMAP;
PROC SGPLOT DATA = DMFT4992.DIABETES_DS;
VBAR Family_Diabetes;
TITLE 'Number of Participants with Diabetic Family History in DIABETES_DS';
RUN;

/**************************************************/

/*Categorical Variable 6 - Gender*/
TITLE 'Univariate Analysis of Categorical Variable - Gender';
PROC FREQ DATA = DMFT4992.DIABETES_DS;
TABLE Gender;
RUN;
ODS GRAPHICS / RESET WIDTH=4.0 IN HEIGHT=3.0 IN IMAGEMAP;
PROC SGPLOT DATA = DMFT4992.DIABETES_DS;
VBAR Gender;
TITLE 'Gender Frequency in DIABETES_DS';
RUN;

/**************************************************/

/*Categorical Variable 7 - JunkFood*/
TITLE 'Univariate Analysis of Categorical Variable - JunkFood';
PROC FREQ DATA = DMFT4992.DIABETES_DS;
TABLE JunkFood;
RUN;
ODS GRAPHICS / RESET WIDTH=4.0 IN HEIGHT=3.0 IN IMAGEMAP;
PROC SGPLOT DATA = DMFT4992.DIABETES_DS;
VBAR JunkFood;
TITLE 'Frequency of Junk Food Consumptions in DIABETES_DS';
RUN;

/**************************************************/

/*Categorical Variable 8 - PhysicallyActive*/
TITLE 'Univariate Analysis of Categorical Variable - PhysicallyActive';
PROC FREQ DATA = DMFT4992.DIABETES_DS;
TABLE PhysicallyActive;
RUN;
ODS GRAPHICS / RESET WIDTH=4.0 IN HEIGHT=3.0 IN IMAGEMAP;
PROC SGPLOT DATA = DMFT4992.DIABETES_DS;
VBAR PhysicallyActive;
TITLE 'Frequency of Time Being Physically Active Per Day in DIABETES_DS';
RUN;

/**************************************************/

/*Categorical Variable 9 - RegularMedicine*/
TITLE 'Univariate Analysis of Categorical Variable - RegularMedicine';
PROC FREQ DATA = DMFT4992.DIABETES_DS;
TABLE RegularMedicine;
RUN;
ODS GRAPHICS / RESET WIDTH=4.0 IN HEIGHT=3.0 IN IMAGEMAP;
PROC SGPLOT DATA = DMFT4992.DIABETES_DS;
VBAR RegularMedicine;
TITLE 'Number of Participants with Regular Intake of Medicine in DIABETES_DS';
RUN;

/**************************************************/

/*Categorical Variable 10 - Smoking*/
TITLE 'Univariate Analysis of Categorical Variable - Smoking';
PROC FREQ DATA = DMFT4992.DIABETES_DS;
TABLE Smoking;
RUN;
ODS GRAPHICS / RESET WIDTH=4.0 IN HEIGHT=3.0 IN IMAGEMAP;
PROC SGPLOT DATA = DMFT4992.DIABETES_DS;
VBAR Smoking;
TITLE 'Number of Participants with Smoking Habit in DIABETES_DS';
RUN;

/**************************************************/

/*Categorical Variable 11 - Stress*/
TITLE 'Univariate Analysis of Categorical Variable - Stress';
PROC FREQ DATA = DMFT4992.DIABETES_DS;
TABLE Stress;
RUN;
ODS GRAPHICS / RESET WIDTH=4.0 IN HEIGHT=3.0 IN IMAGEMAP;
PROC SGPLOT DATA = DMFT4992.DIABETES_DS;
VBAR Stress;
TITLE 'Stress Frequency in DIABETES_DS';
RUN;

/**************************************************/

/*Categorical Variable 12 - UriationFreq*/
TITLE 'Univariate Analysis of Categorical Variable - UriationFreq';
PROC FREQ DATA = DMFT4992.DIABETES_DS;
TABLE UriationFreq;
RUN;
ODS GRAPHICS / RESET WIDTH=4.0 IN HEIGHT=3.0 IN IMAGEMAP;
PROC SGPLOT DATA = DMFT4992.DIABETES_DS;
VBAR UriationFreq;
TITLE 'Urination Frequency in DIABETES_DS';
RUN;

/**************************************************/

/*Categorical Variable 13 - highBP*/
TITLE 'Univariate Analysis of Categorical Variable - highBP';
PROC FREQ DATA = DMFT4992.DIABETES_DS;
TABLE highBP;
RUN;
ODS GRAPHICS / RESET WIDTH=4.0 IN HEIGHT=3.0 IN IMAGEMAP;
PROC SGPLOT DATA = DMFT4992.DIABETES_DS;
VBAR highBP;
TITLE 'Number of Participants with High Blood Pressure in DIABETES_DS';
RUN;

/**************************************************/

/*8.3 - Univariate Analysis on Continuous Variables*/
/*Continuous Variable 1 - BMI*/
PROC MEANS DATA = DMFT4992.DIABETES_DS N NMISS MIN MAX MEAN MEDIAN STD;
VAR BMI;
TITLE 'Univariate Analysis of Continuous Variable - BMI';
RUN;
ODS GRAPHICS / RESET WIDTH=4.0 IN HEIGHT=3.0 IN IMAGEMAP;
PROC SGPLOT DATA = DMFT4992.DIABETES_DS;
HISTOGRAM BMI;
TITLE 'Histogram of BMI Values in DIABETES_DS';
RUN;

/**************************************************/

/*Continuous Variable 2 - Pdiabetes*/
PROC MEANS DATA = DMFT4992.DIABETES_DS N NMISS MIN MAX MEAN MEDIAN STD;
VAR Pdiabetes;
TITLE 'Univariate Analysis of Continuous Variable - Pdiabetes';
RUN;
ODS GRAPHICS / RESET WIDTH=4.0 IN HEIGHT=3.0 IN IMAGEMAP;
PROC SGPLOT DATA = DMFT4992.DIABETES_DS;
HISTOGRAM Pdiabetes;
TITLE 'Histogram of Pdiabetes Values in DIABETES_DS';
RUN;

/**************************************************/

/*Continuous Variable 3 - Pregancies*/
PROC MEANS DATA = DMFT4992.DIABETES_DS N NMISS MIN MAX MEAN MEDIAN STD;
VAR Pregancies;
TITLE 'Univariate Analysis of Continuous Variable - Pregancies';
RUN;
ODS GRAPHICS / RESET WIDTH=4.0 IN HEIGHT=3.0 IN IMAGEMAP;
PROC SGPLOT DATA = DMFT4992.DIABETES_DS;
HISTOGRAM Pregancies;
TITLE 'Histogram of Pregnancies Numbers in DIABETES_DS';
RUN;

/**************************************************/

/*Continuous Variable 4 - Sleep*/
PROC MEANS DATA = DMFT4992.DIABETES_DS N NMISS MIN MAX MEAN MEDIAN STD;
VAR Sleep;
TITLE 'Univariate Analysis of Continuous Variable - Sleep';
RUN;
ODS GRAPHICS / RESET WIDTH=4.0 IN HEIGHT=3.0 IN IMAGEMAP;
PROC SGPLOT DATA = DMFT4992.DIABETES_DS;
HISTOGRAM Sleep;
TITLE 'Histogram of Sleeping Hours in DIABETES_DS';
RUN;

/**************************************************/

/*Continuous Variable 5 - SoundSleep*/
PROC MEANS DATA = DMFT4992.DIABETES_DS N NMISS MIN MAX MEAN MEDIAN STD;
VAR SoundSleep;
TITLE 'Univariate Analysis of Continuous Variable - SoundSleep';
RUN;
ODS GRAPHICS / RESET WIDTH=4.0 IN HEIGHT=3.0 IN IMAGEMAP;
PROC SGPLOT DATA = DMFT4992.DIABETES_DS;
HISTOGRAM SoundSleep;
TITLE 'Histogram of SoundSleep Hours in DIABETES_DS';
RUN;

/**************************************************/

