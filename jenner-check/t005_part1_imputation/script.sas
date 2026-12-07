/*8.6.2 - Duplication of Original Dataset Before Missing Values Imputation*/
PROC SQL;

CREATE TABLE DMFT4992.DIABETES_DS_IMP AS 
SELECT * FROM DMFT4992.DIABETES_DS;

QUIT;

/**************************************************/

/*8.6.3 - Imputation of Missing Values Found in Categorical Variable - Diabetic*/
/*Step 1 - Before Imputation - Find Observations with Missing Values*/
PROC SQL;

TITLE1 'List of Observations with Missing Values in Diabetic Variable';
FOOTNOTE '-----END-----';
SELECT * FROM DMFT4992.DIABETES_DS_IMP
WHERE ( ( Diabetic IS MISSING ) OR 
		( Diabetic IS NULL ) OR 
		( Diabetic EQ ' ') );

QUIT;

PROC SQL;

TITLE1 'Number of Observations with Missing Values in Diabetic Variable';
FOOTNOTE '-----END-----';
SELECT COUNT(*) Label 'Number of Observations'
FROM DMFT4992.DIABETES_DS_IMP
WHERE ( ( Diabetic IS MISSING ) OR 
		( Diabetic IS NULL ) OR 
		( Diabetic EQ ' ') );
		
QUIT;


/*Step 2 - Create a New Dataset to Store Diabetic Variable and Number of Participants*/
PROC SQL;

CREATE TABLE DMFT4992.DIABETES_DS_IMP_DIABETIC_MODE AS
SELECT Diabetic, COUNT(*) AS No_of_participants
FROM DMFT4992.DIABETES_DS_IMP
WHERE ( ( Diabetic IS NOT MISSING ) OR 
		( Diabetic IS NOT NULL ) OR 
		( Diabetic NE ' ') )
GROUP BY Diabetic;
		
QUIT;


/*Step 3 - Display Contents of Dataset DIABETES_DS_IMP_DIABETIC_MODE*/
PROC SQL;

TITLE1 'Contents in DIABETES_DS_IMP_DIABETIC_MODE Dataset';
FOOTNOTE '-----END-----';
SELECT *
FROM DMFT4992.DIABETES_DS_IMP_DIABETIC_MODE;
		
QUIT;


/*Step 4 - Impute Missing Values Found in Diabetic Variable*/
PROC SQL;

UPDATE DMFT4992.DIABETES_DS_IMP
SET Diabetic = ( SELECT Diabetic
				 FROM DMFT4992.DIABETES_DS_IMP_DIABETIC_MODE
				 WHERE No_of_participants EQ ( SELECT MAX(No_of_participants) AS Diabetic_mode
							  				   FROM DMFT4992.DIABETES_DS_IMP_DIABETIC_MODE ) ) 
							  				   /*Sub-program to find highest number*/

WHERE ( ( Diabetic IS MISSING ) OR 
		( Diabetic IS NULL ) OR 
		( Diabetic EQ ' ') );
		
QUIT;


/*Step 5 - After Imputation - Find Observations with Missing Values*/
PROC SQL;

TITLE1 'List of Observations with Missing Values in Diabetic Variable';
FOOTNOTE '-----END-----';
SELECT * FROM DMFT4992.DIABETES_DS_IMP
WHERE ( ( Diabetic IS MISSING ) OR 
		( Diabetic IS NULL ) OR 
		( Diabetic EQ ' ') );

QUIT;

PROC SQL;

TITLE1 'Number of Observations with Missing Values in Diabetic Variable';
FOOTNOTE '-----END-----';
SELECT COUNT(*) Label 'Number of Observations'
FROM DMFT4992.DIABETES_DS_IMP
WHERE ( ( Diabetic IS MISSING ) OR 
		( Diabetic IS NULL ) OR 
		( Diabetic EQ ' ') );
		
QUIT;

/**************************************************/

/*8.6.4 - Imputation of Missing Values Found in Continuous Variable - BMI*/
/*Step 1 - Before Imputation - Find Observations with Missing Values*/
PROC SQL;

TITLE1 'List of Observations with Missing Values in BMI Variable';
FOOTNOTE '-----END-----';
SELECT * FROM DMFT4992.DIABETES_DS_IMP
WHERE ( ( BMI IS MISSING ) OR 
		( BMI EQ . ) );

QUIT;

PROC SQL;

TITLE1 'Number of Observations with Missing Values in BMI Variable';
FOOTNOTE '-----END-----';
SELECT COUNT(*) Label 'Number of Observations'
FROM DMFT4992.DIABETES_DS_IMP
WHERE ( ( BMI IS MISSING ) OR 
		( BMI EQ . ) );
		
QUIT;


/*Step 2 - Impute Missing Values Found in BMI Variable*/
PROC STDIZE DATA=DMFT4992.DIABETES_DS_IMP REPONLY

METHOD=MEAN OUT=DMFT4992.DIABETES_DS_IMP;
VAR BMI;

QUIT;


/*Step 3 - After Imputation - Find Observations with Missing Values*/
PROC SQL;

TITLE1 'List of Observations with Missing Values in BMI Variable';
FOOTNOTE '-----END-----';
SELECT * FROM DMFT4992.DIABETES_DS_IMP
WHERE ( ( BMI IS MISSING ) OR 
		( BMI EQ . ) );

QUIT;

PROC SQL;

TITLE1 'Number of Observations with Missing Values in BMI Variable';
FOOTNOTE '-----END-----';
SELECT COUNT(*) Label 'Number of Observations'
FROM DMFT4992.DIABETES_DS_IMP
WHERE ( ( BMI IS MISSING ) OR 
		( BMI EQ . ) );
		
QUIT;

/**************************************************/

/*8.6.5 - Imputation of Missing Values Found in Continuous Variable - Pregancies*/
/*Step 1 - Before Imputation - Find Observations with Missing Values*/
PROC SQL;

TITLE1 'List of Observations with Missing Values in Pregancies Variable';
FOOTNOTE '-----END-----';
SELECT * FROM DMFT4992.DIABETES_DS_IMP
WHERE ( ( Pregancies IS MISSING ) OR 
		( Pregancies EQ . ) );

QUIT;

PROC SQL;

TITLE1 'Number of Observations with Missing Values in Pregancies Variable';
FOOTNOTE '-----END-----';
SELECT COUNT(*) Label 'Number of Observations'
FROM DMFT4992.DIABETES_DS_IMP
WHERE ( ( Pregancies IS MISSING ) OR 
		( Pregancies EQ . ) );
		
QUIT;


/*Step 2 - Impute Missing Values Found in Pregancies Variable*/
PROC STDIZE DATA=DMFT4992.DIABETES_DS_IMP REPONLY

METHOD=MEDIAN OUT=DMFT4992.DIABETES_DS_IMP;
VAR Pregancies;

QUIT;


/*Step 3 - After Imputation - Find Observations with Missing Values*/
PROC SQL;

TITLE1 'List of Observations with Missing Values in Pregancies Variable';
FOOTNOTE '-----END-----';
SELECT * FROM DMFT4992.DIABETES_DS_IMP
WHERE ( ( Pregancies IS MISSING ) OR 
		( Pregancies EQ . ) );

QUIT;

PROC SQL;

TITLE1 'Number of Observations with Missing Values in Pregancies Variable';
FOOTNOTE '-----END-----';
SELECT COUNT(*) Label 'Number of Observations'
FROM DMFT4992.DIABETES_DS_IMP
WHERE ( ( Pregancies IS MISSING ) OR 
		( Pregancies EQ . ) );
		
QUIT;


/**************************************************/

