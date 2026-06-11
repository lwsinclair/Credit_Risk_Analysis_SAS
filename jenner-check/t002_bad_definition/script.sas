/*Missing 3 payments at least once within 12 months*/
data create_bad;
	set bad_def;
	by pid month;
	retain max_dq;

	if first.pid then
		max_dq=dq_status;
	else
		max_dq=max(max_dq, dq_status);
run;

data create_bad_final (drop=dq_status);
	set create_bad;
	by pid month;

	if max_dq >=3 then
		bad=1;
	else
		bad=0;

	if last.pid;
run;

proc print data=create_bad_final;
	title "Bad Definition: Worst DQ >= 3 within observation window";
run;

proc freq data=create_bad_final;
	tables bad / nocum;
	title "Bad Rate Distribution";
run;
