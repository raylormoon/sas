libname hw6 ".";
options nodate;
ods noproctitle;

data hw6.cities;
  infile datalines firstobs = 2 dlm = "09"x truncover;
  input city : $40. citypop : comma6.;
  city = tranwrd(city,'/','-');
datalines;
city	pop
Raleigh/Durham	1,200
Charlotte	2,500
Asheville	450
Boston	4,100
;
run;

data hw6.states;
  infile datalines firstobs = 2 dlm = "09"x truncover;
  input serial state $20. city:$40.;
datalines;
serial	state	city
1001	North Carolina      	Raleigh-Durham
1002	North Carolina      	Charlotte
1003	North Carolina      	Asheville
1004	Massachusetts       	Boston
1005	North Carolina      	Charlotte
;
run;

proc sort data = HW6.cities;
  by city;
run;

proc sort data = HW6.states;
  by city;
run;

data hw6.xuipumscity;
  merge hw6.cities 
        HW6.states;
  by city;
run;

proc sort data=hw6.xuipumscity
  out=hw6.city2;
  by serial;
run;

proc print data=hw6.city2;
run;
