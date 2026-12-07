/* cap input rows for the captured run */
options obs=100;

/* mock sample standing in for the external DMFT4992 library (Kaggle diabetes survey shape) */
libname DMFT4992 ".";

data DMFT4992.DIABETES_DS;
  length Age $13 Alcohol $4 BPLevel $8 Diabetic $12 Family_Diabetes $4 Gender $6
         JunkFood $12 PhysicallyActive $12 RegularMedicine $4 Smoking $4 Stress $12
         UriationFreq $12 highBP $4;
  input Age $ Alcohol $ BPLevel $ Diabetic $ Family_Diabetes $ Gender $ JunkFood $
        PhysicallyActive $ RegularMedicine $ Smoking $ Stress $ UriationFreq $ highBP $
        BMI Pdiabetes Pregancies Sleep SoundSleep;
  datalines;
50-59 no high no yes Male occasionally one_hr no no no sometimes quite_often yes 27 0 0 6 4
50-59 no normal no no Male often less_than_half yes no sometimes not_much yes 30 . 0 6 4
40-49 yes normal yes yes Male occasionally more_than_hr no no sometimes not_much no 25 0 0 8 6
less_than_40 no normal no no Female very_often none no no not_at_all not_much no 24 0 1 7 6
60-or-above yes High yes yes Male often one_hr yes yes very_often quite_often yes 31 0 0 7 5
40-49 no low no yes Female occasionally less_than_half no no sometimes not_much no . 0 2 8 6
50-59 no high yes yes Female often none yes no very_often quite_often yes 33 . 3 5 3
less_than_40 yes normal no no Male occasionally more_than_hr no yes sometimes not_much no 22 0 0 8 7
60-or-above no Low yes yes Female very_often none o no always quite_often yes 29 . 1 6 4
50-59 no normal . no Female occasionally one_hr no no sometimes not_much no 26 0 . 7 5
40-49 yes high no yes Male often less_than_half yes yes sometimes quite_often yes 28 0 0 7 5
less_than_40 no normal no no Female occasionally more_than_hr no no not_at_all not_much no 23 0 0 9 7
60-or-above no high yes yes Male very_often none yes no very_often quite_often yes 35 . 0 6 4
50-59 yes normal no no Male occasionally one_hr no yes sometimes not_much no 27 0 0 7 6
40-49 no low no no Female occasionally less_than_half no no sometimes not_much no 24 0 2 8 6
;
run;

/* Part 2 starts from the partially cleaned dataset produced by Part 1 */
data DMFT4992.DIABETES_DS_IMP;
  set DMFT4992.DIABETES_DS;
  if Diabetic = ' ' then Diabetic = 'no';
  if BMI = . then BMI = 27;
  if Pregancies = . then Pregancies = 0;
  if RegularMedicine = 'o' then RegularMedicine = 'no';
  BPLevel = lowcase(BPLevel);
  length Pdiabetes_new $3;
  if Pdiabetes = . then Pdiabetes_new = 'yes'; else Pdiabetes_new = 'no';
  drop Pdiabetes;
run;
