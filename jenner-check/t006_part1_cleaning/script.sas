/*8.7.2	Cleaning Inconsistent Values Found in Variable – RegularMedicine*/
/*Step 1 - Before Cleaning – Find Observations with Inconsistent Values*/
PROC SQL;

TITLE1 'List of Observations with Inconsistent Values in RegularMedicine Variable';
FOOTNOTE '-----END-----';
SELECT * FROM DMFT4992.DIABETES_DS_IMP
WHERE ( ( RegularMedicine NE 'no' ) AND
		( RegularMedicine NE 'yes' ) );

QUIT;

PROC SQL;

TITLE1 'Number of Observations with Inconsistent Values in RegularMedicine Variable';
FOOTNOTE '-----END-----';
SELECT COUNT(*) Label 'Number of Observations'
FROM DMFT4992.DIABETES_DS_IMP
WHERE ( ( RegularMedicine NE 'no' ) AND
		( RegularMedicine NE 'yes' ) );
		
QUIT;


/*Step 2 - Replacing Inconsistent Values Found in RegularMedicine Variable*/
PROC SQL;

UPDATE DMFT4992.DIABETES_DS_IMP
SET RegularMedicine = 'no'
WHERE RegularMedicine EQ 'o';
		
QUIT;


/*Step 3 - After Cleaning - Find Observations with Inconsistent Values*/
PROC SQL;

TITLE1 'List of Observations with Inconsistent Values in RegularMedicine Variable';
FOOTNOTE '-----END-----';
SELECT * FROM DMFT4992.DIABETES_DS_IMP
WHERE ( ( RegularMedicine NE 'no' ) AND
		( RegularMedicine NE 'yes' ) );

QUIT;

PROC SQL;

TITLE1 'Number of Observations with Inconsistent Values in RegularMedicine Variable';
FOOTNOTE '-----END-----';
SELECT COUNT(*) Label 'Number of Observations'
FROM DMFT4992.DIABETES_DS_IMP
WHERE ( ( RegularMedicine NE 'no' ) AND
		( RegularMedicine NE 'yes' ) );
		
QUIT;

PROC SQL;

TITLE1 'Counts of Observations for Each Value Group in RegularMedicine Variable';
FOOTNOTE '-----END-----';
SELECT RegularMedicine, COUNT(*) Label 'Number of Observations'
FROM DMFT4992.DIABETES_DS_IMP
GROUP BY RegularMedicine;

QUIT;

/**************************************************/

/*8.7.3 - Cleaning Inconsistent Values Found in Variable – BPLevel*/
/*Step 1 - Before Cleaning - Find Observations with Inconsistent Values*/
PROC SQL;

TITLE1 'List of Observations with Inconsistent Values in BPLevel Variable';
FOOTNOTE '-----END-----';
SELECT * FROM DMFT4992.DIABETES_DS_IMP
WHERE ( ( BPLevel NE 'high' ) AND
		( BPLevel NE 'normal' ) AND
		( BPLevel NE 'low' ) );

QUIT;

PROC SQL;

TITLE1 'Number of Observations with Inconsistent Values in BPLevel Variable';
FOOTNOTE '-----END-----';
SELECT COUNT(*) Label 'Number of Observations'
FROM DMFT4992.DIABETES_DS_IMP
WHERE ( ( BPLevel NE 'high' ) AND
		( BPLevel NE 'normal' ) AND
		( BPLevel NE 'low' ) );
		
QUIT;


/*Step 2 - Replacing Inconsistent Values Found in BPLevel Variable*/
PROC SQL;

UPDATE DMFT4992.DIABETES_DS_IMP
SET BPLevel = 'high'
WHERE BPLevel EQ 'High';
		
QUIT;

PROC SQL;

UPDATE DMFT4992.DIABETES_DS_IMP
SET BPLevel = 'low'
WHERE BPLevel EQ 'Low';
		
QUIT;


/*Step 3 - After Cleaning - Find Observations with Inconsistent Values*/
PROC SQL;

TITLE1 'List of Observations with Inconsistent Values in BPLevel Variable';
FOOTNOTE '-----END-----';
SELECT * FROM DMFT4992.DIABETES_DS_IMP
WHERE ( ( BPLevel NE 'high' ) AND
		( BPLevel NE 'normal' ) AND
		( BPLevel NE 'low' ) );

QUIT;

PROC SQL;

TITLE1 'Number of Observations with Inconsistent Values in BPLevel Variable';
FOOTNOTE '-----END-----';
SELECT COUNT(*) Label 'Number of Observations'
FROM DMFT4992.DIABETES_DS_IMP
WHERE ( ( BPLevel NE 'high' ) AND
		( BPLevel NE 'normal' ) AND
		( BPLevel NE 'low' ) );
		
QUIT;

PROC SQL;

TITLE1 'Counts of Observations for Each Value Group in BPLevel Variable';
FOOTNOTE '-----END-----';
SELECT BPLevel, COUNT(*) Label 'Number of Observations'
FROM DMFT4992.DIABETES_DS_IMP
GROUP BY BPLevel;

QUIT;

/**************************************************/
