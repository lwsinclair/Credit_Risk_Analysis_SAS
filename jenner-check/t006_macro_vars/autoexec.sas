options obs=100;

/* Mock tu_bad for macro variable demo */
data tu_bad;
  input pid $ acq_score bad;
  datalines;
A0000001 720 0
A0000002 650 0
A0000003 580 1
A0000004 700 0
A0000005 490 1
;
run;
