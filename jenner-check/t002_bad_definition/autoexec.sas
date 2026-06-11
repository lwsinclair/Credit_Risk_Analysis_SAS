options obs=100;

/* Mock delinquency tracking data (substituting a.bad_def from the original libname) */
data bad_def;
  input pid $ month dq_status;
  datalines;
C001 1 0
C001 2 1
C001 3 2
C001 4 3
C001 5 2
C002 1 0
C002 2 0
C002 3 1
C002 4 0
C002 5 0
C003 1 1
C003 2 2
C003 3 3
C003 4 4
C003 5 3
C004 1 0
C004 2 0
C004 3 0
C004 4 1
C004 5 0
C005 1 2
C005 2 3
C005 3 3
C005 4 2
C005 5 1
;
run;
