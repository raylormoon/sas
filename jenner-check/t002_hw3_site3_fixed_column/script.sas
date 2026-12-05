libname hw3 ".";
options nodate;
ods noproctitle;

data HW3.site3;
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
  input subj 1-3 sfReas $8-57 sfStatus $59 BioSex $62 VisitDate $63-72 
        failDate $73-82 sbp 83-85 dbp 86-88 bpUnits $89-93 pulse 95-97 
        pulseUnits $98-106 position $108-116 temp 121-123 tempUnits $124 
        weight 125-127 weightUnits $128-129 pain 132;
  list;
datalines;
301                                                       1  F01/05/2018          11876 mm/Hg 64 beats/min SITTING      986F142lb  2
302    Blood pressure too high                            0  M01/09/201801/12/201815295 mm/Hg 80 beats/min RECLINED     989F190lb  3
303    Pregnant                                           0  F01/15/201801/18/201812178 mm/Hg 76 beats/min RECLINED     981F138lb  4
304    Too many medications                               0  M01/20/201801/22/201814086 mm/Hg 70 beats/min STANDING     984F185lb  1
305                                                       1  M01/21/2018          12674 mm/Hg 62 beats/min SITTING      983F201lb  0
306    Withdrew consent                                   0  F01/25/201801/26/201813381 mm/Hg 74 beats/min SITTING      987F150lb  2
;
run;

proc sort data = HW3.Site3;
  by descending sfStatus sfReas descending visitdate descending faildate subj;
run;

title "Variable-level Attributes and Sort Information: Site 3";
proc contents data = HW3.Site3 varnum;
run;
title;

title "Selected Listing of Patients with a Screen Failure and Hypertension";
title2 "for patients from Site 3";
footnote j=left h=13pt "Hypertension (high blood pressure) begins when systolic reaches 130 or diastolic reaches 80";
footnote2 j=left h=13pt "Only patients with a screen failure are included.";
proc print data = HW3.Site3(where=((sfstatus='0') and (dbp>80))) label;
  id subj pain;
  var visitDate sfstatus sfReas failDate biosex sbp dbp bpunits weight weightunits;
run;
title;
footnote;
