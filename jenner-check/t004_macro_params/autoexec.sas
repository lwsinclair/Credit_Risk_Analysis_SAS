options obs=100;

/* Mock tu_bad data for macro parameter demo */
data tu_bad;
  input pid $ ssn $ acq_score bad;
  datalines;
A0000001 S001 720 0
A0000002 S002 650 0
A0000003 S003 580 1
A0000004 S004 700 0
A0000005 S005 490 1
A0000006 S006 780 0
A0000007 S007 610 0
A0000008 S008 540 1
;
run;
