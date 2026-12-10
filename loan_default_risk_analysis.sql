-------- loan default risk analysis -----


-------- WHAT IS THE OVERALL DEFAULT RATE? ---

Select
 count(*) as total_loan_application ,
 sum(defaulted) as total_default ,
round(sum(defaulted)/count(*)*100 ,2) as default_percent
 from loan_applications;

---- HOW DOES IT BREAK DOWN BY CREDIT SCORE RANGE (EG 520-599,600-649,650-699,700-749,750+)-----
SELECT  
	CASE
                WHEN B.credit_score between 520 AND 599 THEN "520-599"
                WHEN B.credit_score BETWEEN 600 AND 649 THEN  "600-649"
	  WHEN B.credit_score BETWEEN 650  AND 699 THEN  "650-699"
	  WHEN B.credit_score BETWEEN 700 AND 750 THEN  "700-750"
	  ELSE "750+"
	  END AS CREDIT_SCORE_RANGE,
      SUM(L.defaulted) AS TOTAL_DEFAULTED_LOAN,
      COUNT(*) AS TOTAL_LOAN,
      ROUND(SUM(L.defaulted)/COUNT(*) *100,2) AS  DEFAULT_percent
      FROM borrower_profiles AS B JOIN loan_applications AS L 
      ON B.borrower_id=L.borrower_id
      group by CREDIT_SCORE_RANGE
      ORDER BY DEFAULT_percent DESC; 

----- IS THERE A RELATIONSHIP BETWEEN A BORROWER'S DEBT TO INCOME (dTI) RATIO AND THE LIKELIHOOD OF DEFAULTING -----

SELECT 
case when  dti_ratio between 1 and 19  then "1-19"
     when dti_ratio between 20 and 39 then "20-39"
     when dti_ratio between 40 and 59 then "40-59"
     when dti_ratio between 60 and 79 then "60-79"
     else "80-100" end as dti_ratio_range, 
count(*) as total_loan_application ,
 sum(defaulted) as total_default ,
round(sum(defaulted)/count(*)*100 ,2) as default_percent  
from loan_applications
group by dti_ratio_range
order by dti_ratio_range  ;

 




----- WHICH LOAN PURPOSES HAVE THE HIGHEST DEFAULT RATES -----
SELECT 
loan_purpose,
sum(defaulted) as total_default ,
round(sum(defaulted)/count(*)*100 ,2) as default_percent  
from loan_applications
group by loan_purpose
order by default_percent desc
limit 1 ;
 

----- 	DOES THE AVERAGE LOAN AMOUNT DIFFER SIGNIFICANTLY BETWEEN DEFAULTED AND NON DEFAULTED LOANS ---
SELECT 
defaulted,
round(avg(loan_amount),2) as avg_loan_amnt ,
min(loan_amount)as min_loan_amount ,
max(loan_amount)as max_loan_amount 
from loan_applications
group by defaulted;
 



----- 	HOW DO EMPLOYEMENT STATUS AFFECT DEFAULT RISK
SELECT
 b.employment_status,
 count(*) as total_loan,
 sum(l.defaulted) as total_default,
 round(sum(l.defaulted)/count(*)*100,0) as default_percent
 from loan_applications as l join borrower_profiles as b 
 on b.borrower_id=l.borrower_id
 group by employment_status
 order by default_percent desc;

 

-------    HOW DO YEARS OF EMPLOYEMENT AFFECT DEFAULT RISK 
SELECT  
     CASE WHEN b.years_employed <2 THEN "<2"
          WHEN b.years_employed BETWEEN 2 AND 5 THEN "2-5"
          WHEN b.years_employed BETWEEN 6 AND 10 THEN "6-10"
          ELSE "10+" END AS years_employed_bucket,
 count(*) as total_loan,
 sum(l.defaulted) as total_default,
 round(sum(l.defaulted)/count(*)*100,0) as default_percent
 from loan_applications as l join borrower_profiles as b 
 on b.borrower_id=l.borrower_id
 group by years_employed_bucket
 order by case
 when years_employed_bucket= "<2" then 1
 when years_employed_bucket= "2-5" then 2
 when years_employed_bucket= "6-10" then 3
 else 4 end ;
 

