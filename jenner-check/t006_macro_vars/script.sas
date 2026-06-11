/* Macro variables via CALL SYMPUT in data step */
data _NULL_;
	set tu_bad end=last;
	retain maxscore;
	maxscore=max(acq_score, maxscore);

	if last then
		do;
			call symput("ms", compress(maxscore));
		end;
run;

%put max score = &ms;

/* Multiple macro variables from obs identifiers */
data _NULL_;
	set tu_bad (obs=5);
	call symput(pid, compress(acq_score));
run;

%put _user_;

/* Macro variable from PROC SQL */
proc sql noprint;
	select max(acq_score) into: ms2 from tu_bad;
quit;

%put max score from sql = &ms2;

/* Multiple values into one macro */
proc sql noprint;
	select distinct acq_score into: all_scores separated by ' ' from tu_bad;
quit;

%put all_scores = &all_scores;
