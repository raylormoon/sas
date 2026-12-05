libname final ".";
options nodate;
ods noproctitle;
options fmtsearch = (final);

proc format library = final;
   value screen(fuzz=0) 0 = 'fail'
                        1 = 'pass';
   value sbp(fuzz=0) low - 120 = 'Acceptable (120 or below)'
                    120 <- high = 'High';
   value $ sex(fuzz=0) 'F' = 'Female'
                     'M' = 'Male';
run; 

*read in data visit 3;
data final.visit3;
  attrib    Subject label = ''
            sf_reason label = 'Screen Failure Reason' length=$50
            screen    label = 'Screening Flag, 0=Failure, 1=Pass'
            Sex       label = '' length=$1
            dov       label = 'Visit Date' 
            notif_date  label = 'Notification Date'
            sbp         label = 'Systolic Blood Pressure'
            dbp         label = 'Diastolic Blood Pressure'
            bpUnits     label = 'BP Units' length=$5
            pulse       label = 'Pulse'
            pulseUnits  label = 'Units (Pulse)' length=$9
            position    label = 'Position (Pos)' length=$9
            temperature label = 'Temperature' format=5.1
            tempUnits   label = 'Temperature Units' length=$1
            weight      label = 'Weight'
            weightUnits label = 'Weight Units' length=$2
            pain        label = ''
            start_trt   label = 'Starting Treatment' length=$3
;
     infile datalines dsd truncover;
     input subject sf_Reason $ screen Sex $ dov : date9.  notif_date : date9. 
        sbp dbp bpUnits $ pulse pulseUnits $ position $ temperature 
        tempUnits $ weight weightUnits $ pain start_trt $;
datalines;
100,,1,F,10FEB2018,,127,71,mm/Hg,84,beats/min,STANDING,97.8,F,90,kg,0,Axx
101,,1,M,27FEB2018,,125,92,mm/Hg,80,beats/min,RECLINED,98.1,F,123,lb,2,Bxx
102,,1,F,03FEB2018,,118,77,mm/Hg,79,beats/min,RECUMBANT,98.9,F,167,lb,2,Bxx
103,Blood pressure too high,0,F,27FEB2018,10FEB2018,119,75,mm/Hg,60,beats/min,STANDING,37.4,C,190,lb,2,Bxx
104,,1,F,03FEB2018,,134,81,mm/Hg,61,beats/min,RECUMBANT,97.9,F,57,kg,3,Bxx
105,,1,M,09FEB2018,,129,72,mm/Hg,65,beats/min,RECLINED,37.4,C,176,lb,2,Bxx
106,,1,M,20FEB2018,,120,78,mm/Hg,67,beats/min,SITTING,98.9,F,92,kg,0,Bxx
107,,1,F,24FEB2018,,126,82,mm/Hg,81,beats/min,SITTING,37.2,C,156,lb,2,Axx
;
run;

*read in data visit 6;
data final.visit6;
  attrib    Subject label = ''
            sf_reason label = 'Screen Failure Reason' length=$50
            screen    label = 'Screening Flag, 0=Failure, 1=Pass'
            Sex       label = '' length=$1
            dov       label = 'Visit Date' 
            notif_date  label = 'Notification Date'
            sbp         label = 'Systolic Blood Pressure'
            dbp         label = 'Diastolic Blood Pressure'
            bpUnits     label = 'BP Units' length=$5
            pulse       label = 'Pulse'
            pulseUnits  label = 'Units (Pulse)' length=$9
            position    label = 'Position (Pos)' length=$9
            temperature label = 'Temperature' format=5.1
            tempUnits   label = 'Temperature Units' length=$1
            weight      label = 'Weight'
            weightUnits label = 'Weight Units' length=$2
            pain        label = ''
            start_trt   label = 'Starting Treatment' length=$3
;
     infile datalines dsd truncover;
     input subject sf_Reason $ screen Sex $ dov : date9.  notif_date : date9. 
        sbp dbp bpUnits $ pulse pulseUnits $ position $ temperature 
        tempUnits $ weight weightUnits $ pain start_trt $;
datalines;
200,,1,M,22APR2018,,126,78,mm/Hg,62,beats/min,RECLINED,98.3,F,199,lb,2,Axx
201,,1,M,12APR2018,,126,72,mm/Hg,61,beats/min,RECUMBANT,37.5,C,55,kg,3,Axx
202,,1,M,02APR2018,,131,77,mm/Hg,61,beats/min,SITTING,98.0,F,134,lb,0,Axx
203,Blood pressure too high,0,F,10APR2018,25APR2018,110,85,mm/Hg,73,beats/min,STANDING,98.2,F,88,kg,1,Bxx
204,,1,F,14APR2018,,123,82,mm/Hg,66,beats/min,STANDING,98.0,F,202,lb,3,Axx
205,,1,F,05APR2018,,110,76,mm/Hg,70,beats/min,RECUMBANT,36.7,C,71,kg,0,Bxx
206,,1,F,06APR2018,,133,88,mm/Hg,70,beats/min,SITTING,97.8,F,91,kg,2,Bxx
207,,1,M,16APR2018,,134,84,mm/Hg,62,beats/min,RECLINED,98.8,F,80,kg,2,Axx
;
run;

*read in data visit 9;
data final.visit9;
  attrib    Subject label = ''
            sf_reason label = 'Screen Failure Reason' length=$50
            screen    label = 'Screening Flag, 0=Failure, 1=Pass'
            Sex       label = '' length=$1
            dov       label = 'Visit Date' 
            notif_date  label = 'Notification Date'
            sbp         label = 'Systolic Blood Pressure'
            dbp         label = 'Diastolic Blood Pressure'
            bpUnits     label = 'BP Units' length=$5
            pulse       label = 'Pulse'
            pulseUnits  label = 'Units (Pulse)' length=$9
            position    label = 'Position (Pos)' length=$9
            temperature label = 'Temperature' format=5.1
            tempUnits   label = 'Temperature Units' length=$1
            weight      label = 'Weight'
            weightUnits label = 'Weight Units' length=$2
            pain        label = ''
            start_trt   label = 'Starting Treatment' length=$3
;
     infile datalines dsd truncover;
     input subject sf_Reason $ screen Sex $ dov : date9.  notif_date : date9. 
        sbp dbp bpUnits $ pulse pulseUnits $ position $ temperature 
        tempUnits $ weight weightUnits $ pain start_trt $;
datalines;
300,,1,F,23JUL2018,,133,87,mm/Hg,80,beats/min,RECLINED,98.1,F,141,lb,3,Bxx
301,,1,M,04JUL2018,,132,74,mm/Hg,72,beats/min,SITTING,36.7,C,152,lb,3,Axx
302,,1,F,15JUL2018,,120,73,mm/Hg,60,beats/min,RECUMBANT,98.6,F,187,lb,0,Axx
303,Blood pressure too high,0,F,01JUL2018,10JUL2018,139,85,mm/Hg,71,beats/min,RECUMBANT,97.8,F,88,kg,0,Axx
304,,1,M,04JUL2018,,132,74,mm/Hg,62,beats/min,RECUMBANT,37.3,C,171,lb,0,Bxx
305,,1,M,27JUL2018,,134,90,mm/Hg,75,beats/min,STANDING,37.4,C,74,kg,3,Axx
306,,1,F,18JUL2018,,131,73,mm/Hg,60,beats/min,RECLINED,98.2,F,153,lb,1,Axx
307,,1,M,17JUL2018,,115,85,mm/Hg,67,beats/min,SITTING,98.9,F,129,lb,3,Bxx
;
run;

*read in data visit 12;
data final.visit12;
  attrib    Subject label = ''
            sf_reason label = 'Screen Failure Reason' length=$50
            screen    label = 'Screening Flag, 0=Failure, 1=Pass'
            Sex       label = '' length=$1
            dov       label = 'Visit Date' 
            notif_date  label = 'Notification Date'
            sbp         label = 'Systolic Blood Pressure'
            dbp         label = 'Diastolic Blood Pressure'
            bpUnits     label = 'BP Units' length=$5
            pulse       label = 'Pulse'
            pulseUnits  label = 'Units (Pulse)' length=$9
            position    label = 'Position (Pos)' length=$9
            temperature label = 'Temperature' format=5.1
            tempUnits   label = 'Temperature Units' length=$1
            weight      label = 'Weight'
            weightUnits label = 'Weight Units' length=$2
            pain        label = ''
            start_trt   label = 'Starting Treatment' length=$3
;
     infile datalines dsd truncover;
     input subject sf_Reason $ screen Sex $ dov : date9.  notif_date : date9. 
        sbp dbp bpUnits $ pulse pulseUnits $ position $ temperature 
        tempUnits $ weight weightUnits $ pain start_trt $;
datalines;
400,,1,M,11OCT2018,,122,92,mm/Hg,77,beats/min,RECLINED,98.7,F,198,lb,3,Bxx
401,,1,M,05OCT2018,,136,80,mm/Hg,73,beats/min,RECLINED,37.1,C,163,lb,0,Axx
402,,1,F,03OCT2018,,126,79,mm/Hg,72,beats/min,RECLINED,98.2,F,131,lb,1,Bxx
403,Blood pressure too high,0,M,26OCT2018,12OCT2018,128,73,mm/Hg,63,beats/min,RECUMBANT,98.7,F,131,lb,1,Axx
404,,1,M,20OCT2018,,112,92,mm/Hg,81,beats/min,SITTING,37.0,C,148,lb,2,Bxx
405,,1,F,17OCT2018,,139,90,mm/Hg,74,beats/min,RECLINED,36.7,C,95,kg,3,Bxx
406,,1,M,23OCT2018,,126,82,mm/Hg,77,beats/min,STANDING,98.1,F,178,lb,4,Bxx
407,,1,M,12OCT2018,,132,87,mm/Hg,79,beats/min,SITTING,36.6,C,200,lb,2,Axx
;
run;

*read in data visit baseline;
data final.visit1;
  attrib    Subject label = ''
            sf_reason label = 'Screen Failure Reason' length=$50
            screen    label = 'Screening Flag, 0=Failure, 1=Pass'
            Sex       label = '' length=$1
            dov       label = 'Visit Date' 
            notif_date  label = 'Notification Date'
            sbp         label = 'Systolic Blood Pressure'
            dbp         label = 'Diastolic Blood Pressure'
            bpUnits     label = 'BP Units' length=$5
            pulse       label = 'Pulse'
            pulseUnits  label = 'Units (Pulse)' length=$9
            position    label = 'Position (Pos)' length=$9
            temperature label = 'Temperature' format=5.1
            tempUnits   label = 'Temperature Units' length=$1
            weight      label = 'Weight'
            weightUnits label = 'Weight Units' length=$2
            pain        label = ''
            ;
     infile datalines dsd truncover;
     input subject sf_Reason $ screen Sex $ dov : date9.  notif_date : date9. 
        sbp dbp bpUnits $ pulse pulseUnits $ position $ temperature 
        tempUnits $ weight weightUnits $ pain;
datalines;
500,,1,M,03JAN2018,,138,75,mm/Hg,69,beats/min,STANDING,99.0,F,70,kg,1
501,,1,F,02JAN2018,,118,80,mm/Hg,70,beats/min,RECUMBANT,36.7,C,146,lb,0
502,,1,F,21JAN2018,,125,69,mm/Hg,73,beats/min,RECUMBANT,98.7,F,64,kg,1
503,Blood pressure too high,0,F,07JAN2018,28JAN2018,131,90,mm/Hg,69,beats/min,SITTING,98.6,F,139,lb,3
504,,1,F,28JAN2018,,132,73,mm/Hg,72,beats/min,RECLINED,98.1,F,74,kg,2
505,,1,F,26JAN2018,,132,69,mm/Hg,64,beats/min,STANDING,98.1,F,158,lb,0
506,,1,F,06JAN2018,,115,87,mm/Hg,74,beats/min,SITTING,37.1,C,188,lb,3
507,,1,M,21JAN2018,,119,84,mm/Hg,73,beats/min,RECLINED,37.1,C,159,lb,4
;
run;

title "Sex Versus Pain Level Split on Screen Failure Versus Pass, Site 1 Baseline";
proc freq data=final.visit1;
      table screen*sex*pain/nocol;
      format Sex $sex. screen screen.;
run;
title;

title "Diastolic Blood Pressure and Pulse Summary Statistics at Baseline Visit in Site 1";
proc means data = final.visit1 nolabels maxdec = 1 n mean std min max;
  class sex sbp;
  var dbp pulse;
  format sex $sex. sbp sbp.;
run;
title;

data final.visits;
  attrib dov format = mmddyy10.
         notif_date format = mmddyy10.;
  set final.visit1(in = inone)
      final.visit3(in = inthree)
      final.visit6(in = insix)
      final.visit9(in = innine)
      final.visit12(in = intwelve);
      if position in ('RECUMBANT' , 'RECLINED') then position = 'RECUMBENT';
      else if position = "SITTING" then position = "SEATED";
      if tempUnits = "C" then do;
          temperature=(1.8*temperature)+32;
          tempUnits="F";
      end;
      if weightUnits ="kg" then do;
          weight=2.20462*weight;
          weightUnits="lb";
      end;
      if inone = 1 then do;
            Visit = "Baseline Visit";
            VisitNum='0';
            VisitMonth="Baseline";
            end;
            if inthree = 1 then do;
               Visit = '3 Month Visit';
               VisitNum='1';
               VisitMonth='3 Month';
               end;
               if insix = 1 then do;
                  Visit = '6 Month Visit';
                  VisitNum='2';
                  VisitMonth='6 Month';
                  end;
                  if innine = 1 then do;
                     Visit = '9 Month Visit';
                     VisitNum='3';
                     VisitMonth='9 Month';
                     end;
                     if intwelve = 1 then do;
                       Visit = '12 Month Visit';
                       VisitNum='4';
                       VisitMonth='12 Month';
                       end;

run;

title "Systolic Blood Pressure Quartiles, Site 1";
proc means data = final.visits q1 q3;
  var sbp;
  class VisitMonth;
run;
title;
