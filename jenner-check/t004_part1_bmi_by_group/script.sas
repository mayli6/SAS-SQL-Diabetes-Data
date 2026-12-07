/*8.5 - Bivariate Analysis on Continuous and Categorical Variables*/
/*8.5.1 - Bivariate Analysis on BMI vs Gender*/
TITLE1 'Bivariate Analysis of Variables:';
TITLE2 'BMI (Continuous) vs Gender (Categorical)';

PROC MEANS DATA = DMFT4992.DIABETES_DS;
CLASS Gender; /*Categorical*/
VAR BMI; /*Continuous*/
RUN;

PROC SGPLOT DATA = DMFT4992.DIABETES_DS;
VBOX BMI / CATEGORY = Gender;
/*LL X-AXIS CI Y-AXIS*/
TITLE 'Box Plots for Bivariate Analysis on BMI and Gender Variables';
RUN;

/**************************************************/

/*8.5.2 - Bivariate Analysis on Sleep vs Diabetic*/
TITLE1 'Bivariate Analysis of Variables:';
TITLE2 'Sleep (Continuous) vs Diabetic (Categorical)';

PROC MEANS DATA = DMFT4992.DIABETES_DS;
CLASS Diabetic; /*Categorical*/
VAR Sleep; /*Continuous*/
RUN;

PROC SGPLOT DATA = DMFT4992.DIABETES_DS;
VBOX Sleep / CATEGORY = Diabetic;
/*LL X-AXIS CI Y-AXIS*/
TITLE 'Box Plots for Bivariate Analysis on Sleep and Diabetic Variables';
RUN;

/**************************************************/

