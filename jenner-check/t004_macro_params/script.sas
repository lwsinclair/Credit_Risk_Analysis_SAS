/*debugging: simple macro with mprint*/
%macro test;
	%let a=1;

	data temp;
		x=&a;
	run;

	proc print data=temp;
	run;

%mend;

options mprint nomlogic;
%test;

/* Positional parameters: when the macro is
called, the parameters have to be in the same
order, but only the values are required */
%macro test2(dsn_in, dsn_out, varlist, id);
	proc sql;
		create table &dsn_out. as select &id., &varlist.
		from &dsn_in.
		order by &id.;
	quit;

%mend;

%test2(tu_bad, temp, %bquote(ssn,acq_score,bad), pid);
proc print data=temp;
  title "Positional Macro Parameters - Sorted by PID";
run;

/* Keyword parameters: the parameters are
referenced by name, so the order does not matter */
%macro test3(dsn_in=, dsn_out=, varlist=, id=);
	proc sql;
		create table &dsn_out. as select &id., &varlist.
		from &dsn_in.
		order by &id.;
	quit;

%mend;

%test3(id=pid, varlist=%bquote(ssn,acq_score,bad), dsn_in=tu_bad,
	dsn_out=temp);
proc print data=temp;
  title "Keyword Macro Parameters - Same Result";
run;
