libname hw3 ".";

options fmtsearch = (hw3);
options nodate;
ods noproctitle;

proc format library = hw3;
  value sbp(fuzz=0) low -< 130 = 'Acceptable'
                    130 - high = 'High';
  value dbp(fuzz=0) low -< 80 = 'Acceptable'
                    80 - high = 'High';
run;

data hw3.site2;
  attrib Subj label = 'Subject Number'
            sfReas      label = 'Screen Failure Reason' length=$50
            sfStatus    label = 'Screen Failure Status (0 = Failed)' length=$1
            BioSex      label = 'Biological Sex' length=$1
            VisitDate   label = 'Visit Date' length=$10
            failDate    label = 'Failure Notification Date' length=$10
            sbp         label = 'Systolic Blood Pressure'
            dbp         label = 'Diastolic Blood Pressure'
            bpUnits     label = 'Units (BP)' length=$5
            pulse       label = 'Pulse'
            pulseUnits  label = 'Units (Pulse)' length=$9
            position    label = 'Position' length=$9
            temp        label = 'Temperature' format=3.1
            tempUnits   label = 'Units (Temp)' length=$1
            weight      label = 'Weight'
            weightUnits label = 'Units (Weight)' length=$2
            pain        label = 'Pain Score';
     infile datalines dsd;
     input subj sfReas $ sfStatus $ BioSex $ VisitDate $ failDate $ 
        sbp dbp bpUnits $ pulse pulseUnits $ position $ temp 
        tempUnits $ weight weightUnits $ pain;
datalines;
201,,1,F,01/05/2018,,118,76,mm/Hg,64,beats/min,SITTING,98.6,F,142,lb,2
202,,1,M,01/06/2018,,134,82,mm/Hg,72,beats/min,SITTING,98.2,F,81,kg,0
203,Blood pressure too high,0,M,01/09/2018,01/12/2018,152,95,mm/Hg,80,beats/min,RECLINED,98.9,F,190,lb,3
204,,1,F,01/10/2018,,124,79,mm/Hg,68,beats/min,STANDING,37.0,C,65,kg,1
205,,1,F,01/11/2018,,130,80,mm/Hg,70,beats/min,SITTING,98.4,F,155,lb,2
206,Pregnant,0,F,01/15/2018,01/18/2018,121,78,mm/Hg,76,beats/min,RECLINED,98.1,F,138,lb,4
207,,1,M,01/16/2018,,142,88,mm/Hg,66,beats/min,STANDING,98.7,F,92,kg,1
208,,1,M,01/20/2018,,126,74,mm/Hg,62,beats/min,SITTING,98.3,F,201,lb,0
;
run;

proc sort data = HW3.Site2;
  by descending sfStatus sfReas descending visitdate descending faildate subj;
run;

title "Variable-level Attributes and Sort Information: Site 2";
proc contents data = HW3.Site2 varnum;
run;
title;

title "Frequency Analysis of Baseline Positions and Pain Measurements by Blood Pressure Status";
title2 "for Patients from Site 2";
footnote j=left h=13pt "Hypertension (high blood pressure) begins when systolic reaches 130 or diastolic reaches 80";
proc freq data=HW3.Site2;
  table position pain*dbp*sbp / norow nocol;
  format dbp dbp. sbp sbp.;
run;
title;
footnote;
