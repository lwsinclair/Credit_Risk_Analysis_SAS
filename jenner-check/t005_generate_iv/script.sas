/* Prepare binned variables for IV calculation */
data ivprep; set tu_bad;

if dti<=0.6 then dti=0.6;
else if dti<=0.8 then dti=0.8;
else if dti<=1.0 then dti=1.0;
else dti=2;

tot_trade_open = floor(min(tot_trade_open,4000)/500)*500;
tot_trade_limit = floor(min(tot_trade_open,12000)/3000)*3000;
trade_util = floor(min(trade_util,1.25)/0.25)*0.25;
age_oldest_trade = floor(min(age_oldest_trade,20)/5)*5;
run;

/* Get population totals */
proc means data=ivprep noprint;
    var bad;
    output out=totals sum=tot_bad n=tot_both;
run;

data _null_;
    set totals;
    call symput('tot_bad', compress(tot_bad));
    call symput('tot_good', compress(tot_both - tot_bad));
run;

%put tot_bad=&tot_bad tot_good=&tot_good;

/* Compute WOE and IV for dti */
proc means data=ivprep noprint;
    class dti;
    var bad;
    output out=woe_dti sum=sum_bad n=cnt;
run;

data iv_dti;
    set woe_dti;
    where _TYPE_=1;
    sum_good = cnt - sum_bad;
    dist_bad = sum_bad / &tot_bad;
    dist_good = sum_good / &tot_good;
    if dist_bad>0 and dist_good>0 then do;
        woe = log(dist_bad / dist_good) * 100;
        pre_iv = (dist_bad - dist_good) * (woe/100);
    end;
    tablevar = "dti";
run;

proc means data=iv_dti noprint;
    var pre_iv;
    output out=iv_dti_sum sum=iv;
run;

data iv_dti_sum2;
    set iv_dti_sum;
    tablevar = "dti";
    keep tablevar iv;
run;

proc print data=iv_dti;
    title "WOE Table for DTI Variable";
    var dti cnt sum_bad sum_good dist_bad dist_good woe pre_iv;
run;

proc print data=iv_dti_sum2;
    title "Information Value for DTI";
run;
