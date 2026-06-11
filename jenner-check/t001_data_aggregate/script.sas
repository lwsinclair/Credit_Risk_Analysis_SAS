/*select rows*/
data tu_first10;
	set tu;
	if _N_<=10;
run;

data tmp;
	set tu;
	if pid='A0000004' then
		delete;
run;

data tmp;
	set tu;
	drop num_trade_auto_1y;
run;

/*select column*/
data tmp;
	set tu;
	keep num_trade_auto_1y pid acq_score;
run;

/*random sampling*/
proc surveyselect data=tu out=tu_sample samprate=0.4 seed=42;
run;

/*missing value analysis*/
data tmp;
	set tu;
	where wrst_dq_sts_3m=3;
run;

proc means data=tu (where=(wrst_dq_sts_3m ne 3));
	var wrst_dq_sts_3m acq_score;
	output out=findmedian median=median;
run;

proc print data=findmedian;
run;

/*univariate analysis*/
proc univariate data=tu;
	var wrst_dq_sts_3m acq_score;
run;
