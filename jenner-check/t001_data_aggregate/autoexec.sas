options obs=100;

/* Mock credit bureau data (substituting a.tu from the original SAS University Edition libname) */
data tu;
  input pid $ acq_score wrst_dq_sts_3m wrst_dq_sts_1y num_tot_trade_1y dti trade_util
        num_trade_auto_1y num_inquiries_3m num_inquiries_6m num_inquiries_1y
        age_oldest_trade tot_trade_open tot_trade_limit num_trade_card_1y
        num_trade_co_3y num_trade_mtg_1y active_bk;
  datalines;
A0000001 720 0 0 5 0.4 0.25 1 1 2 3 120 8 25000 2 1 0 0
A0000002 650 1 2 3 0.65 0.55 0 2 3 4 84 5 15000 1 0 1 0
A0000003 580 2 3 8 0.85 0.75 2 3 4 5 60 12 35000 4 2 0 1
A0000004 700 0 0 4 0.35 0.20 1 0 1 2 96 6 20000 2 1 0 0
A0000005 490 3 4 10 1.10 0.90 3 4 5 7 36 15 45000 5 3 2 1
A0000006 780 0 0 2 0.30 0.15 0 0 0 1 180 4 18000 1 0 0 0
A0000007 610 1 1 6 0.72 0.60 1 2 2 3 72 9 28000 3 1 1 0
A0000008 540 2 2 9 0.95 0.80 2 3 3 4 48 13 40000 4 2 1 1
A0000009 760 0 0 3 0.42 0.22 0 1 1 2 144 5 16000 1 0 0 0
A0000010 670 1 1 5 0.60 0.48 1 1 2 3 90 7 22000 2 1 0 0
A0000011 690 0 1 4 0.55 0.38 1 1 1 2 108 6 19000 2 0 1 0
A0000012 520 3 5 11 1.20 0.95 3 5 5 6 30 16 48000 5 3 2 1
A0000013 740 0 0 3 0.38 0.18 0 0 1 1 132 5 17000 1 0 0 0
A0000014 600 2 3 7 0.80 0.70 2 2 3 4 54 11 32000 3 2 1 0
A0000015 810 0 0 2 0.28 0.12 0 0 0 1 200 3 15000 1 0 0 0
;
run;
