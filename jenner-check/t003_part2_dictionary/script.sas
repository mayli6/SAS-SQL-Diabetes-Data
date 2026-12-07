/*~~~~~~~~~~~ CHAPTER 4: Data Dictionary ~~~~~~~~~~~*/

/* 4.1 - Structure of Dictionary Table */

PROC SQL;

DESCRIBE TABLE DICTIONARY.TABLES;

QUIT;

/**************************************************/

/* 4.2 - Dictionary Table: Display of Datasets Stored in DMFT4992 Library */

TITLE1 'Dictionary Table:';
TITLE2 'Display of Datasets Stored in DMFT4992 Library';

PROC SQL;

SELECT 
libname Label 'Library Name',
memname Label 'Member Name',
crdate Label 'Date Created',
nobs Label 'Number of Physical Observations',
nvar Label 'Number of Variables',
num_character Label 'Number of Character Variables',
num_numeric Label 'Number of Numeric Variables'
FROM DICTIONARY.TABLES
WHERE libname EQ 'DMFT4992';

QUIT;

/**************************************************/

/* 4.3 - Dictionary Table: List of All Dictionary Tables */

TITLE1 'Dictionary Table:';
TITLE2 'List of All Dictionary Tables';

PROC SQL;

SELECT *
FROM dictionary.dictionaries;

QUIT;

/**************************************************/

/* 4.4 - View: List of All View Objects in Data Dictionary */
/* (Before Creating a New View) */

TITLE1 'View:';
TITLE2 'List of All View Objects in Data Dictionary';

PROC SQL;

SELECT *
FROM dictionary.members
WHERE memtype EQ 'VIEW';

QUIT;

/**************************************************/

/* 4.5 - View: Formation of a New View from Dataset */

TITLE1 'View:';
TITLE2 'Formation of a New View from Dataset';

PROC SQL;

CREATE VIEW DMFT4992.DIABETES_DS_IMP_VIEW_GABP AS
SELECT Gender, Age, BPLevel
FROM DMFT4992.DIABETES_DS_IMP
WHERE ( BPLevel EQ 'high' );

QUIT;

/**************************************************/

/* 4.6 - View: List of Contents in View Object */

TITLE1 'View:';
TITLE2 'List of Contents in View Object';

PROC SQL;

SELECT *
FROM DMFT4992.DIABETES_DS_IMP_VIEW_GABP;

QUIT;

/**************************************************/

/* 4.7 - List of All View Objects in Data Dictionary */
/* (After Creating a New View) */

TITLE1 'View:';
TITLE2 'List of All View Objects in Data Dictionary';

PROC SQL;

SELECT *
FROM dictionary.members
WHERE memtype EQ 'VIEW';

QUIT;

/**************************************************/

/* 4.8 - Dataset: List of All Datasets in Data Dictionary */

TITLE1 'Dataset:';
TITLE2 'List of All Datasets in Data Dictionary';

PROC SQL;

SELECT *
FROM dictionary.members
WHERE memtype EQ 'DATA';

QUIT;

/**************************************************/

/* 4.9 - Dataset: Change of Variable Name */

DATA DMFT4992.DIABETES_DS_IMP_NEW (RENAME=(Pregancies=Pregnancies));

SET DMFT4992.DIABETES_DS_IMP;

RUN;

/**************************************************/

/* 4.10.1 - Before Labelling: Display of Dataset Structure */

PROC SQL;

DESCRIBE TABLE DMFT4992.DIABETES_DS_IMP_NEW;

QUIT;

/**************************************************/

/* 4.10.2 - Before Labelling: Display of Dataset Contents */

TITLE1 'Before Labelling:';
TITLE2 'Display of Dataset Contents';

PROC SQL;

SELECT *
FROM DMFT4992.DIABETES_DS_IMP_NEW;

QUIT;

/**************************************************/

/* 4.10.4 - After Labelling: Display of Dataset Structure */

PROC SQL;

DESCRIBE TABLE DMFT4992.DIABETES_DS_IMP_NEW;

QUIT;

/**************************************************/

/* 4.10.5 - After Labelling: Display of Dataset Contents */

TITLE1 'After Labelling:';
TITLE2 'Display of Dataset Contents';

PROC SQL;

SELECT *
FROM DMFT4992.DIABETES_DS_IMP_NEW;

QUIT;

/**************************************************/

