--USE bank_analytics;
--GO

--EXEC sp_rename 'dbo.bank_analytics', 'bank_loan_data';
--GO

--SELECT TABLE_NAME
--FROM INFORMATION_SCHEMA.TABLES
--WHERE TABLE_TYPE = 'BASE TABLE';

--SELECT COUNT(*) AS Total_Records
--FROM dbo.bank_loan_data;

--select top 5 *
--from dbo.bank_loan_data;

--select 
--count(*) as Total_Rows
--FROM dbo.bank_loan_data;


--select
--    loan_id,
--    count(*) as duplicate_count
--from dbo.bank_loan_data
--group by loan_id
--having count(*) > 1;

--SELECT COUNT(*) AS Duplicate_Loan_IDs
--FROM (
--    SELECT loan_id
--    FROM dbo.bank_loan_data
--    GROUP BY loan_id
--    HAVING COUNT(*) > 1
--) AS duplicates;


--SELECT
--    COUNT(*) AS Total_Rows,

--    SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS Missing_Customer_ID,

--    SUM(CASE WHEN credit_score IS NULL THEN 1 ELSE 0 END) AS Missing_Credit_Score,

--    SUM(CASE WHEN annual_income_inr IS NULL THEN 1 ELSE 0 END) AS Missing_Annual_Income,

--    SUM(CASE WHEN branch IS NULL THEN 1 ELSE 0 END) AS Missing_Branch,

--    SUM(CASE WHEN loan_amount_inr IS NULL THEN 1 ELSE 0 END) AS Missing_Loan_Amount

--FROM dbo.bank_loan_data;

----Check duplicate customer IDs
--select
--    customer_id,
--    count(*) as Total_Loans
--from dbo.bank_loan_data
--GROUP BY customer_id
--HAVING COUNT(*) > 1
--ORDER BY Total_Loans DESC;

----Q5. Check invalid financial values
--SELECT
--    SUM(CASE WHEN annual_income_inr <= 0 THEN 1 ELSE 0 END) AS Invalid_Income,

--    SUM(CASE WHEN loan_amount_inr <= 0 THEN 1 ELSE 0 END) AS Invalid_Loan_Amount,

--    SUM(CASE WHEN emi_inr <= 0 THEN 1 ELSE 0 END) AS Invalid_EMI,

--    SUM(CASE WHEN outstanding_balance_inr < 0 THEN 1 ELSE 0 END) AS Invalid_Outstanding_Balance,

--    SUM(CASE WHEN interest_rate_pct <= 0 THEN 1 ELSE 0 END) AS Invalid_Interest_Rate

--FROM dbo.bank_loan_data;

----Q6. Check credit score validity
--SELECT
--    SUM(CASE
--        WHEN credit_score < 300 OR credit_score > 850
--        THEN 1 ELSE 0
--    END) AS Invalid_Credit_Scores,

--    MIN(credit_score) AS Minimum_Credit_Score,

--    MAX(credit_score) AS Maximum_Credit_Score,

--    AVG(CAST(credit_score AS FLOAT)) AS Average_Credit_Score

--FROM dbo.bank_loan_data;

--SELECT
--    loan_id,
--    customer_id,
--    loan_amount_inr,
--    credit_score
--FROM dbo.bank_loan_data;

--SELECT *
--FROM dbo.bank_loan_data
--WHERE credit_score < 600;

--SELECT
--    customer_id,
--    credit_score
--FROM dbo.bank_loan_data
--ORDER BY credit_score ASC;

--SELECT
--    COUNT(*) AS Total_Loans,
--    SUM(loan_amount_inr) AS Total_Loan_Amount,
--    AVG(loan_amount_inr) AS Average_Loan_Amount,
--    MIN(loan_amount_inr) AS Minimum_Loan,
--    MAX(loan_amount_inr) AS Maximum_Loan
--FROM dbo.bank_loan_data;

--SELECT
--    loan_product,
--    COUNT(*) AS Total_Loans,
--    SUM(loan_amount_inr) AS Total_Loan_Amount
--FROM dbo.bank_loan_data
--GROUP BY loan_product
--ORDER BY Total_Loans DESC;

--SELECT
--    customer_id,
--    credit_score,
--    CASE
--        WHEN credit_score >= 750 THEN 'Excellent'
--        WHEN credit_score >= 700 THEN 'Good'
--        WHEN credit_score >= 650 THEN 'Fair'
--        WHEN credit_score >= 600 THEN 'Poor'
--        WHEN credit_score < 600 THEN 'Very Poor'
--        ELSE 'Missing'
--    END AS Credit_Category
--FROM dbo.bank_loan_data;

--: Which loan products have more than 5,000 accounts?
--select
--   loan_product,
--   COUNT(*) AS Total_Loans
--from dbo.bank_loan_data
--GROUP BY loan_product
--HAVING COUNT(*) > 5000;

--WITH Loan_Summary AS
--(
--    SELECT
--        loan_product,
--        COUNT(*) AS Total_Loans,
--        AVG(loan_amount_inr) AS Average_Loan
--    FROM dbo.bank_loan_data
--    GROUP BY loan_product
--)
--SELECT *
--FROM Loan_Summary
--WHERE Total_Loans > 5000;

--SELECT
--    customer_id,
--    loan_amount_inr,
--    RANK() OVER (
--        ORDER BY loan_amount_inr DESC
--    ) AS Loan_Rank
--FROM dbo.bank_loan_data;

--SELECT
--    branch,
--    customer_id,
--    loan_amount_inr,
--    DENSE_RANK() OVER (
--        PARTITION BY branch
--        ORDER BY loan_amount_inr DESC
--    ) AS Branch_Rank
--FROM dbo.bank_loan_data;

--question: How are loans distributed across different loan products?
--select 
--  loan_product,
--  count(*) as Total_Loans,
--  AVG(loan_amount_inr) as Average_Loan_Amount,
--  SUM(loan_amount_inr) As Total_Loan_Amount
--from dbo.bank_loan_data
--Group BY loan_product
--ORDER BY Total_Loans DESC;

--question: What percentage of the total loan portfolio does each product contribute?
--SELECT
--    loan_product,

--    SUM(loan_amount_inr) AS Total_Loan_Amount,

--    CAST(
--        SUM(loan_amount_inr) * 100.0 /
--        SUM(SUM(loan_amount_inr)) OVER ()
--        AS DECIMAL(10,2)
--    ) AS Portfolio_Share_Percentage

--FROM dbo.bank_loan_data

--GROUP BY loan_product

--ORDER BY Portfolio_Share_Percentage DESC;

--The bank wants to know how many different loan products are available in its portfolio.
--select
--     distinct loan_product
-- from dbo.bank_loan_data;

--Question: Find all loans where the loan amount is greater than ₹5,00,000.
--SELECT TOP 10
--    loan_id,
--    loan_product,
--    loan_amount_inr
--FROM dbo.bank_loan_data
--ORDER BY loan_amount_inr DESC;

--Question: Find all loans where the loan amount is less than ₹1,00,000
--select top 10
--    loan_id,
--    loan_product,
--    loan_amount_inr
--from dbo.bank_loan_data
--where loan_amount_inr < 100000
--order by loan_amount_inr desc;

----Question: Find all loans where the credit score is greater than or equal to 750.
--select top 10
--          loan_id,
--          customer_id,
--          credit_score,
--          loan_product
--from dbo.bank_loan_data
--where credit_score >= 750
--order by credit_score desc;

--Question: Find all loans where the account_status is Default.
--select top 10
--      loan_id,
--      customer_id,
--      loan_amount_inr,
--      account_status
--from dbo.bank_loan_data 
--where account_status = 'Default'
--ORDER BY loan_amount_inr DESC;

--Question: Find loans where the loan product is either Home Loan or Business Loan.
--SELECT TOP 10
--    loan_id,
--    loan_product,
--    loan_amount_inr
--FROM dbo.bank_loan_data
--WHERE loan_product = 'Home Loan'
--   OR loan_product = 'Business Loan'
--ORDER BY loan_amount_inr DESC;

--Question: Find all loans where the account status is either Default or Overdue.
--select top 10
--   loan_id,
--   customer_id,
--   account_status,
--   loan_amount_inr
--from dbo.bank_loan_data
--where account_status = 'Default'
--    or account_status = 'Overdue'
--order by loan_date desc;

--Question: Find loans where the loan amount is between ₹1,00,000 and ₹5,00,000, including both limits.
--select top 10
--   loan_id,
--   loan_product,
--   loan_amount_inr
--from dbo.bank_loan_data
--WHERE loan_amount_inr BETWEEN 100000 AND 500000
--order by loan_amount_inr desc;

--Question: Find all loans where the credit score is between 600 and 750, including both limits.
--select top 10 
--    loan_id,
--    customer_id,
--    credit_score,
--    loan_product
--from dbo.bank_loan_data
--where credit_score BETWEEN 600 AND 750
--order by credit_score desc;

--Question: Find all loans where the loan product is NOT Personal Loan.
--select top 10
--      loan_id,
--      loan_product,
--      loan_amount_inr
--from dbo.bank_loan_data
--where loan_product <> 'Personal Loan'
--order by loan_amount_inr desc;

--Question: Find all loans where the branch is either Gurgaon or Delhi
--SELECT TOP 10
--    loan_id,
--    branch,
--    loan_product,
--    loan_amount_inr
--FROM dbo.bank_loan_data
--WHERE branch IN ('Gurgaon', 'Delhi')
--ORDER BY loan_amount_inr DESC;

--Question: Find all loans where the account_status is not Default, Overdue, or Closed.
--select
--   loan_id,
--   customer_id,
--   account_status,
--   loan_amount_inr
--from dbo.bank_loan_data
--WHERE column_name NOT IN ('Default', 'Overdue', 'Closed');

--SELECT
--    loan_id,
--    customer_id,
--    account_status,
--    loan_amount_inr
--FROM dbo.bank_loan_data
--WHERE account_status NOT IN ('Default', 'Overdue', 'Closed');

--Question: Find all loans where the customer's age is between 25 and 40.
--select top 10
--      loan_id,
--      customer_id,
--      customer_age,
--      loan_product
--from dbo.bank_loan_data
--where customer_age BETWEEN 25 AND 40
--order by customer_age desc;

--Question: Find all loans where the employment_type is either Salaried or Self-Employed.
--select top 10
--     loan_id,
--     customer_id,
--     employment_type,
--     annual_income_inr
--from dbo.bank_loan_data
--where employment_type IN ('Salaried' ,'Self-Employed')
--order by annual_income_inr desc;

--Question: Find all loans where the branch name starts with the letter G.
--SELECT TOP 10
--    loan_id,
--    branch,
--    loan_product,
--    loan_amount_inr
--FROM dbo.bank_loan_data
--WHERE branch LIKE 'G%'
--ORDER BY loan_amount_inr DESC;

--Question: Find all branches whose names end with the letter i.
--SELECT TOP 10
--    loan_id,
--    branch,
--    loan_product
--FROM dbo.bank_loan_data
--WHERE branch LIKE '%i'
--ORDER BY branch ASC;

--Question: Find all loans where the branch name contains the letter a anywhere in the name.
--SELECT TOP 10
--    loan_id,
--    branch,
--    loan_product
--FROM dbo.bank_loan_data
--WHERE branch LIKE '%a%'
--ORDER BY branch ASC;

--SELECT DISTINCT branch
--FROM dbo.bank_loan_data
--WHERE branch LIKE '%a%'
--ORDER BY branch ASC;

--Question: Find loans where the branch name contains the letters ur anywhere.
--SELECT TOP 10
--    loan_id,
--    branch,
--    loan_product
--FROM dbo.bank_loan_data
--WHERE branch LIKE '%ur%'
--ORDER BY branch ASC;

--Question: Find loans where the branch name starts with M or starts with N.
--SELECT TOP 10
--    loan_id,
--    branch,
--    loan_product,
--    loan_amount_inr
--FROM dbo.bank_loan_data
--WHERE branch LIKE 'M%'
--   OR branch LIKE 'N%'
--ORDER BY branch ASC;

--Question: Find loans where the branch name is either Delhi, Mumbai, or Jaipur
--SELECT TOP 10
--    loan_id,
--    branch,
--    loan_product,
--    loan_amount_inr
--FROM dbo.bank_loan_data
--WHERE branch IN ('Delhi', 'Mumbai', 'Jaipur')
--ORDER BY branch ASC;

--Question: Find loans where the branch is NOT Delhi
--SELECT TOP 10
--    loan_id,
--    branch,
--    loan_product,
--    loan_amount_inr
--FROM dbo.bank_loan_data
--WHERE branch <> 'Delhi'
--ORDER BY branch ASC;

--Question: Find all loans where:
--SELECT TOP 10
--    loan_id,
--    branch,
--    loan_product,
--    loan_amount_inr
--FROM dbo.bank_loan_data
--WHERE branch = 'Delhi'
--  AND loan_product = 'Home Loan'
--ORDER BY loan_amount_inr DESC;

--Question: Find the total number of loans in each branch
--SELECT
--    branch,
--    COUNT(*) AS total_loans
--FROM dbo.bank_loan_data
--GROUP BY branch
--ORDER BY total_loans DESC;

----Question: Find the total loan amount for each branch.
--SELECT
--    branch,
--    SUM(loan_amount_inr) AS total_loan_amount
--FROM dbo.bank_loan_data
--GROUP BY branch
--ORDER BY total_loan_amount DESC;

--Question: Find the average loan amount for each branch.
--SELECT
--    branch,
--    AVG(loan_amount_inr) AS average_loan_amount
--FROM dbo.bank_loan_data
--GROUP BY branch
--ORDER BY average_loan_amount DESC;

----Question: Find the maximum loan amount for each branch.
--select 
--   branch,
--   max(loan_amount_inr) as maximum_loan_amount
--from dbo.bank_loan_data
--group by branch
--order by maximum_loan_amount desc;

--Question: Find the minimum loan amount for each branch.
--SELECT
--    branch,
--    MIN(loan_amount_inr) AS minimum_loan_amount
--FROM dbo.bank_loan_data
--GROUP BY branch
--ORDER BY minimum_loan_amount ASC;

--Question: Find the total number of loans and total loan amount for each loan product.
--select
--   loan_product,
--   count(*) as total_loans,
--   sum(loan_amount_inr) as total_loan_amount
--from dbo.bank_loan_data
--group by loan_product
--order by total_loan_amount desc;

----Question: Find the average loan amount for each loan product.
--select
--   loan_product,
--   count(*) as total_loans,
--   avg(loan_amount_inr) as average_loan_amount
--from dbo.bank_loan_data
--group by loan_product
--order by average_loan_amount desc;

----Question: Find loan products having more than 8,000 loans.
--select
--   loan_product,
--   count(*) as total_loan
--from dbo.bank_loan_data
--group by loan_product
--having count(*) > 8000
--order by total_loan desc;

--Question: Find loan products where the average loan amount is greater than ₹1,000,000
--select
--   loan_product,
--   avg(loan_amount_inr) as average_loan_amount
--from dbo.bank_loan_data
--group by loan_product
--having avg(loan_amount_inr) > 1000000
--order by average_loan_amount desc;

--Question: Find branches having more than 5,000 loans AND an average loan amount greater than ₹1,000,000.
--select
--   branch,
--   count(*) as total_loans,
--   avg(loan_amount_inr) as avergae_loan_amount
--from dbo.bank_loan_data
--group by branch
--having count(*) > 5000
-- and AVG(loan_amount_inr) > 1000000
--order by total_loans desc;

----Question: Find the total number of loans for each account_status.
--SELECT
--    account_status,
--    COUNT(*) AS total_loans
--FROM dbo.bank_loan_data
--GROUP BY account_status
--ORDER BY total_loans DESC;

----Find the total outstanding balance for each account status, and show the highest balance first.
--SELECT
--    account_status,
--    SUM(outstanding_balance_inr) AS total_outstanding_balance
--FROM dbo.bank_loan_data
--GROUP BY account_status
--ORDER BY total_outstanding_balance DESC;

----Find the average credit_score for each account_status. Display the highest average credit score first.
--SELECT
--    account_status,
--    AVG(credit_score) AS average_credit_score
--FROM dbo.bank_loan_data
--GROUP BY account_status
--ORDER BY average_credit_score DESC;

----Find the total number of loans and average risk score for each account status.
--SELECT
--    account_status,
--    COUNT(*) AS total_loans,
--    AVG(risk_score) AS average_risk_score
--FROM dbo.bank_loan_data
--GROUP BY account_status
--ORDER BY average_risk_score DESC;

--Find the number of loans in each risk band.
--SELECT
--    risk_band,
--    COUNT(*) AS total_loans
--FROM dbo.bank_loan_data
--GROUP BY risk_band
--ORDER BY total_loans DESC;

----Find the total loan amount for each risk band, sorted from highest to lowest.
--select
--   risk_band,
--   sum(loan_amount_inr) as total_loan_amount
--from dbo.bank_loan_data
--group by risk_band
--order by total_loan_amount desc;


--Find the average loan amount for each risk band, sorted from highest to lowest.
--SELECT
--    risk_band,
--    AVG(loan_amount_inr) AS average_loan_amount
--FROM dbo.bank_loan_data
--GROUP BY risk_band
--ORDER BY average_loan_amount DESC;

----Find the total number of loans and total outstanding balance for each risk band.
--SELECT
--    risk_band,
--    COUNT(*) AS total_loans,
--    SUM(outstanding_balance_inr) AS total_outstanding_balance
--FROM dbo.bank_loan_data
--GROUP BY risk_band
--ORDER BY total_outstanding_balance DESC;

----Find the number of loans for each combination of branch and risk_band.
--SELECT
--    branch,
--    risk_band,
--    COUNT(*) AS total_loans
--FROM dbo.bank_loan_data
--GROUP BY
--    branch,
--    risk_band
--ORDER BY
--    branch,
--    total_loans DESC;

    --Find the total loan amount for each combination of branch and loan product.
--    SELECT
--    branch,
--    loan_product,
--    SUM(loan_amount_inr) AS total_loan_amount
--FROM dbo.bank_loan_data
--GROUP BY
--    branch,
--    loan_product
--ORDER BY
--    branch,
--    total_loan_amount DESC;

    --Find the number of loans for each combination of employment type and account status.
--    SELECT 
--    employment_type,
--    account_status,
--    COUNT(*) AS total_loans
--FROM dbo.bank_loan_data
--GROUP BY
--    employment_type,
--    account_status
--ORDER BY
--    employment_type,
--    total_loans DESC;

    --Q52 – Average Annual Income by Employment Type
--    SELECT
--    employment_type,
--    AVG(annual_income_inr) AS average_annual_income
--FROM dbo.bank_loan_data
--GROUP BY employment_type
--ORDER BY average_annual_income DESC;

----Find the total loan amount for each employment type.
--SELECT
--    employment_type,
--    SUM(loan_amount_inr) AS total_loan_amount
--FROM dbo.bank_loan_data
--GROUP BY employment_type
--ORDER BY total_loan_amount DESC;
--Find the average credit score for each employment type, sorted from highest to lowest.
--SELECT
--    employment_type,
--    AVG(credit_score) AS average_credit_score
--FROM dbo.bank_loan_data
--GROUP BY employment_type
--ORDER BY average_credit_score DESC;

--Find the number of loans for each loan product and account status combination.
--SELECT
--    loan_product,
--    account_status,
--    COUNT(*) AS total_loans
--FROM dbo.bank_loan_data
--GROUP BY
--    loan_product,
--    account_status
--ORDER BY
--    loan_product,
--    total_loans DESC;

    --Find the total outstanding balance for each combination of loan product and account status.
--    SELECT
--    loan_product,
--    account_status,
--    SUM(outstanding_balance_inr) AS total_outstanding_balance
--FROM dbo.bank_loan_data
--GROUP BY
--    loan_product,
--    account_status
--ORDER BY
--    loan_product,
--    total_outstanding_balance DESC;


--Find the average interest rate for each loan product, sorted from highest to lowest.
--SELECT
--    loan_product,
--    AVG(interest_rate_pct) AS average_interest_rate
--FROM dbo.bank_loan_data
--GROUP BY loan_product
--ORDER BY average_interest_rate DESC;

--Find the average EMI for each loan product, sorted from highest to lowest.
--SELECT
--    loan_product,
--    AVG(emi_inr) AS average_emi
--FROM dbo.bank_loan_data
--GROUP BY loan_product
--ORDER BY average_emi DESC;

--Find the average loan term (in months) for each loan product, sorted from highest to lowest.
--SELECT
--    loan_product,
--    AVG(loan_term_months) AS average_loan_term
--FROM dbo.bank_loan_data
--GROUP BY loan_product
--ORDER BY average_loan_term DESC;

--Q59 – Average Loan Term by Loan Product
--SELECT
--    loan_product,
--    AVG(loan_term_months) AS average_loan_term
--FROM dbo.bank_loan_data
--GROUP BY loan_product
--ORDER BY average_loan_term DESC;

--Find the average debt-to-income ratio (DTI) for each loan product, sorted from highest to lowest.
--SELECT
--    loan_product,
--    AVG(debt_to_income_ratio) AS average_dti
--FROM dbo.bank_loan_data
--GROUP BY loan_product
--ORDER BY average_dti DESC;

----Q61 – Total Loans and Average Days Past Due by Account Status
--SELECT
--    account_status,
--    COUNT(*) AS total_loans,
--    AVG(days_past_due) AS average_days_past_due
--FROM dbo.bank_loan_data
--GROUP BY account_status
--ORDER BY average_days_past_due DESC;

--Q62 – Defaulted Loans and Default Rate by Loan Product
--SELECT
--    loan_product,
--    COUNT(*) AS total_loans,
--    SUM(CAST(default_flag AS INT)) AS defaulted_loans,
--    SUM(CAST(default_flag AS INT)) * 100.0 / COUNT(*) AS default_rate_pct
--FROM dbo.bank_loan_data
--GROUP BY loan_product
--ORDER BY default_rate_pct DESC;

----Q63, we need the default rate by branch, not by loan product.
--USE bank_analytics;
--GO

--SELECT
--    branch,
--    COUNT(*) AS total_loans,
--    SUM(CAST(default_flag AS INT)) AS defaulted_loans,
--    SUM(CAST(default_flag AS INT)) * 100.0 / COUNT(*) AS default_rate_pct
--FROM dbo.bank_loan_data
--GROUP BY branch
--ORDER BY default_rate_pct DESC;

--Question: Find the top 3 loan products with the highest default rates.
-- SELECT TOP 3
--    loan_product,
--    COUNT(*) AS total_loans,
--    SUM(CAST(default_flag AS INT)) AS defaulted_loans,
--    SUM(CAST(default_flag AS INT)) * 100.0 / COUNT(*) AS default_rate_pct
--FROM dbo.bank_loan_data
--GROUP BY loan_product
--ORDER BY default_rate_pct DESC;

--Question: Find the top 5 branches with the highest total defaulted loan amounts.
--SELECT TOP 5
--    branch,
--    COUNT(*) AS total_defaulted_loans,
--    SUM(loan_amount_inr) AS total_defaulted_loan_amount
--FROM dbo.bank_loan_data
--WHERE default_flag = 1
--GROUP BY branch
--ORDER BY total_defaulted_loan_amount DESC;

--Question: Find the default rate for each credit score category:
--SELECT
--    CASE
--        WHEN credit_score < 600 THEN 'Below 600'
--        WHEN credit_score BETWEEN 600 AND 699 THEN '600-699'
--        WHEN credit_score BETWEEN 700 AND 749 THEN '700-749'
--        WHEN credit_score >= 750 THEN '750 and Above'
--        ELSE 'Unknown'
--    END AS credit_score_category,

--    COUNT(*) AS total_loans,

--    SUM(CAST(default_flag AS INT)) AS defaulted_loans,

--    SUM(CAST(default_flag AS INT)) * 100.0 / COUNT(*) AS default_rate_pct

--FROM dbo.bank_loan_data

--GROUP BY
--    CASE
--        WHEN credit_score < 600 THEN 'Below 600'
--        WHEN credit_score BETWEEN 600 AND 699 THEN '600-699'
--        WHEN credit_score BETWEEN 700 AND 749 THEN '700-749'
--        WHEN credit_score >= 750 THEN '750 and Above'
--        ELSE 'Unknown'
--    END

--ORDER BY default_rate_pct DESC;

--Question: Find the average loan amount, average annual income, and default rate for each employment type.
--SELECT
--    employment_type,
--    COUNT(*) AS total_loans,
--    AVG(loan_amount_inr) AS average_loan_amount,
--    AVG(annual_income_inr) AS average_annual_income,
--    SUM(CAST(default_flag AS INT)) AS defaulted_loans,
--    SUM(CAST(default_flag AS INT)) * 100.0 / COUNT(*) AS default_rate_pct
--FROM dbo.bank_loan_data
--GROUP BY employment_type
--ORDER BY default_rate_pct DESC;

--Question: Find the default rate for each loan amount category:
--SELECT
--    CASE
--        WHEN loan_amount_inr < 500000 THEN 'Below 5 Lakh'
--        WHEN loan_amount_inr BETWEEN 500000 AND 1500000 THEN '5-15 Lakh'
--        WHEN loan_amount_inr BETWEEN 1500001 AND 3000000 THEN '15-30 Lakh'
--        WHEN loan_amount_inr > 3000000 THEN 'Above 30 Lakh'
--        ELSE 'Unknown'
--    END AS loan_amount_category,

--    COUNT(*) AS total_loans,

--    SUM(CAST(default_flag AS INT)) AS defaulted_loans,

--    SUM(CAST(default_flag AS INT)) * 100.0 / COUNT(*) AS default_rate_pct

--FROM dbo.bank_loan_data

--GROUP BY
--    CASE
--        WHEN loan_amount_inr < 500000 THEN 'Below 5 Lakh'
--        WHEN loan_amount_inr BETWEEN 500000 AND 1500000 THEN '5-15 Lakh'
--        WHEN loan_amount_inr BETWEEN 1500001 AND 3000000 THEN '15-30 Lakh'
--        WHEN loan_amount_inr > 3000000 THEN 'Above 30 Lakh'
--        ELSE 'Unknown'
--    END

--ORDER BY default_rate_pct DESC;

--Question: Find the default rate for each age group:
--SELECT
--    CASE
--        WHEN customer_age < 25 THEN 'Below 25'
--        WHEN customer_age BETWEEN 25 AND 35 THEN '25-35'
--        WHEN customer_age BETWEEN 36 AND 45 THEN '36-45'
--        WHEN customer_age BETWEEN 46 AND 60 THEN '46-60'
--        WHEN customer_age > 60 THEN 'Above 60'
--        ELSE 'Unknown'
--    END AS age_group,

--    COUNT(*) AS total_loans,

--    SUM(CAST(default_flag AS INT)) AS defaulted_loans,

--    SUM(CAST(default_flag AS INT)) * 100.0 / COUNT(*) AS default_rate_pct

--FROM dbo.bank_loan_data

--GROUP BY
--    CASE
--        WHEN customer_age < 25 THEN 'Below 25'
--        WHEN customer_age BETWEEN 25 AND 35 THEN '25-35'
--        WHEN customer_age BETWEEN 36 AND 45 THEN '36-45'
--        WHEN customer_age BETWEEN 46 AND 60 THEN '46-60'
--        WHEN customer_age > 60 THEN 'Above 60'
--        ELSE 'Unknown'
--    END

--ORDER BY default_rate_pct DESC;

--Question: Find the default rate for each debt-to-income (DTI) category:
--SELECT
--    CASE
--        WHEN debt_to_income_ratio < 0.5 THEN 'Below 0.5'
--        WHEN debt_to_income_ratio BETWEEN 0.5 AND 1.0 THEN '0.5-1.0'
--        WHEN debt_to_income_ratio > 1.0
--             AND debt_to_income_ratio <= 1.5 THEN '1.0-1.5'
--        WHEN debt_to_income_ratio > 1.5 THEN 'Above 1.5'
--        ELSE 'Unknown'
--    END AS dti_category,

--    COUNT(*) AS total_loans,

--    SUM(CAST(default_flag AS INT)) AS defaulted_loans,

--    SUM(CAST(default_flag AS INT)) * 100.0 / COUNT(*) AS default_rate_pct

--FROM dbo.bank_loan_data

--GROUP BY
--    CASE
--        WHEN debt_to_income_ratio < 0.5 THEN 'Below 0.5'
--        WHEN debt_to_income_ratio BETWEEN 0.5 AND 1.0 THEN '0.5-1.0'
--        WHEN debt_to_income_ratio > 1.0
--             AND debt_to_income_ratio <= 1.5 THEN '1.0-1.5'
--        WHEN debt_to_income_ratio > 1.5 THEN 'Above 1.5'
--        ELSE 'Unknown'
--    END

--ORDER BY default_rate_pct DESC;

--Question: Find the default rate for each interest rate category:
--SELECT
--    CASE
--        WHEN interest_rate_pct < 8 THEN 'Below 8%'
--        WHEN interest_rate_pct >= 8 AND interest_rate_pct < 10 THEN '8-10%'
--        WHEN interest_rate_pct >= 10 AND interest_rate_pct < 12 THEN '10-12%'
--        WHEN interest_rate_pct >= 12 AND interest_rate_pct <= 15 THEN '12-15%'
--        WHEN interest_rate_pct > 15 THEN 'Above 15%'
--        ELSE 'Unknown'
--    END AS interest_rate_category,

--    COUNT(*) AS total_loans,

--    SUM(CAST(default_flag AS INT)) AS defaulted_loans,

--    SUM(CAST(default_flag AS INT)) * 100.0 / COUNT(*) AS default_rate_pct

--FROM dbo.bank_loan_data

--GROUP BY
--    CASE
--        WHEN interest_rate_pct < 8 THEN 'Below 8%'
--        WHEN interest_rate_pct >= 8 AND interest_rate_pct < 10 THEN '8-10%'
--        WHEN interest_rate_pct >= 10 AND interest_rate_pct < 12 THEN '10-12%'
--        WHEN interest_rate_pct >= 12 AND interest_rate_pct <= 15 THEN '12-15%'
--        WHEN interest_rate_pct > 15 THEN 'Above 15%'
--        ELSE 'Unknown'
--    END

--ORDER BY default_rate_pct DESC;

--Question: Find the default rate for each loan term category:
--SELECT
--    CASE
--        WHEN loan_term_months < 36 THEN 'Short Term'
--        WHEN loan_term_months BETWEEN 36 AND 60 THEN 'Medium Term'
--        WHEN loan_term_months BETWEEN 61 AND 120 THEN 'Long Term'
--        WHEN loan_term_months > 120 THEN 'Very Long Term'
--        ELSE 'Unknown'
--    END AS loan_term_category,

--    COUNT(*) AS total_loans,

--    SUM(CAST(default_flag AS INT)) AS defaulted_loans,

--    SUM(CAST(default_flag AS INT)) * 100.0 / COUNT(*) AS default_rate_pct

--FROM dbo.bank_loan_data

--GROUP BY
--    CASE
--        WHEN loan_term_months < 36 THEN 'Short Term'
--        WHEN loan_term_months BETWEEN 36 AND 60 THEN 'Medium Term'
--        WHEN loan_term_months BETWEEN 61 AND 120 THEN 'Long Term'
--        WHEN loan_term_months > 120 THEN 'Very Long Term'
--        ELSE 'Unknown'
--    END

--ORDER BY default_rate_pct DESC;

--Question: Find the top 5 branches with the highest average risk score, but include only branches having at least 1,000 loans.
--SELECT TOP 5
--    branch,
--    COUNT(*) AS total_loans,
--    AVG(risk_score) AS average_risk_score
--FROM dbo.bank_loan_data
--GROUP BY branch
--HAVING COUNT(*) >= 1000
--ORDER BY average_risk_score DESC;

--Question: Find loan products where the average risk score is above 0.35 and the total number of loans is greater than 5,000.
--SELECT
--    loan_product,
--    COUNT(*) AS total_loans,
--    AVG(risk_score) AS average_risk_score
--FROM dbo.bank_loan_data
--GROUP BY loan_product
--HAVING
--    AVG(risk_score) > 0.35
--    AND COUNT(*) > 5000
--ORDER BY average_risk_score DESC;

--Question: Find the percentage contribution of each loan product to the total outstanding balance.
--SELECT
--    loan_product,
--    SUM(outstanding_balance_inr) AS product_outstanding_balance,

--    SUM(outstanding_balance_inr) * 100.0 /
--    (SELECT SUM(outstanding_balance_inr)
--     FROM dbo.bank_loan_data) AS contribution_pct

--FROM dbo.bank_loan_data
--GROUP BY loan_product
--ORDER BY contribution_pct DESC;

--Question: Find customers whose loan amount is greater than the average loan amount of all loans.
--SELECT
--    loan_id,
--    customer_id,
--    loan_product,
--    loan_amount_inr
--FROM dbo.bank_loan_data
--WHERE loan_amount_inr >
--(
--    SELECT AVG(loan_amount_inr)
--    FROM dbo.bank_loan_data
--)
--ORDER BY loan_amount_inr DESC;

--Question 77: Find all loan products where the average loan amount is greater than the overall average loan amount across the entire bank dataset.
--SELECT
--    loan_product,
--    COUNT(*) AS total_loans,
--    AVG(loan_amount_inr) AS average_loan_amount
--FROM dbo.bank_loan_data
--GROUP BY loan_product
--HAVING AVG(loan_amount_inr) >
--(
--    SELECT AVG(loan_amount_inr)
--    FROM dbo.bank_loan_data
--)
--ORDER BY average_loan_amount DESC;

--SELECT
--    loan_id,
--    customer_id,
--    loan_product,
--    loan_amount_inr
--FROM dbo.bank_loan_data AS L1
--WHERE loan_amount_inr >
--(
--    SELECT AVG(L2.loan_amount_inr)
--    FROM dbo.bank_loan_data AS L2
--    WHERE L2.loan_product = L1.loan_product
--)
--ORDER BY loan_amount_inr DESC;

--Question: Find the loan(s) with the highest loan amount in each loan product.
--SELECT
--    L1.loan_id,
--    L1.customer_id,
--    L1.loan_product,
--    L1.loan_amount_inr
--FROM dbo.bank_loan_data AS L1
--WHERE L1.loan_amount_inr =
--(
--    SELECT MAX(L2.loan_amount_inr)
--    FROM dbo.bank_loan_data AS L2
--    WHERE L2.loan_product = L1.loan_product
--)
--ORDER BY L1.loan_product ASC;

--Find customers who have a loan record but whose account_status is not 'Default'.
--SELECT
--    customer_id,
--    loan_id,
--    account_status,
--    loan_amount_inr
--FROM dbo.bank_loan_data
--WHERE account_status <> 'Default'
--ORDER BY loan_amount_inr DESC;

--Cleaning Question 1 – Check data quality
--SELECT
--    COUNT(*) AS total_records,
--    COUNT(DISTINCT loan_id) AS unique_loan_ids,
--    COUNT(*) - COUNT(DISTINCT loan_id) AS duplicate_loan_ids
--FROM dbo.bank_loan_data;

--Cleaning Question 2 – Check missing values
--SELECT
--    COUNT(*) AS total_records,

--    SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS missing_customer_id,

--    SUM(CASE WHEN branch IS NULL THEN 1 ELSE 0 END) AS missing_branch,

--    SUM(CASE WHEN credit_score IS NULL THEN 1 ELSE 0 END) AS missing_credit_score,

--    SUM(CASE WHEN annual_income_inr IS NULL THEN 1 ELSE 0 END) AS missing_annual_income,

--    SUM(CASE WHEN loan_amount_inr IS NULL THEN 1 ELSE 0 END) AS missing_loan_amount,

--    SUM(CASE WHEN emi_inr IS NULL THEN 1 ELSE 0 END) AS missing_emi

--FROM dbo.bank_loan_data;

--Cleaning Question 3 – Check duplicate customers
--  SELECT
--    customer_id,
--    COUNT(*) AS total_loans
--FROM dbo.bank_loan_data
--GROUP BY customer_id
--HAVING COUNT(*) > 1
--ORDER BY total_loans DESC;

----Cleaning Question 4 – Check invalid financial values
--  SELECT
--    SUM(CASE WHEN annual_income_inr <= 0 THEN 1 ELSE 0 END) AS invalid_income,

--    SUM(CASE WHEN loan_amount_inr <= 0 THEN 1 ELSE 0 END) AS invalid_loan_amount,

--    SUM(CASE WHEN emi_inr <= 0 THEN 1 ELSE 0 END) AS invalid_emi,

--    SUM(CASE WHEN outstanding_balance_inr < 0 THEN 1 ELSE 0 END) AS invalid_outstanding_balance,

--    SUM(CASE WHEN interest_rate_pct <= 0 THEN 1 ELSE 0 END) AS invalid_interest_rate

--FROM dbo.bank_loan_data;


----Cleaning Question 5 – Check credit score validity
--SELECT
--    MIN(credit_score) AS minimum_credit_score,
--    MAX(credit_score) AS maximum_credit_score,
--    AVG(CAST(credit_score AS DECIMAL(10,2))) AS average_credit_score,

--    SUM(CASE WHEN credit_score < 300 THEN 1 ELSE 0 END) AS below_300,

--    SUM(CASE WHEN credit_score > 850 THEN 1 ELSE 0 END) AS above_850

--FROM dbo.bank_loan_data

----Cleaning Question 6 – Check categorical consistency
--SELECT 'account_status' AS column_name,
--       account_status AS category,
--       COUNT(*) AS total_records
--FROM dbo.bank_loan_data
--GROUP BY account_status

--UNION ALL

--SELECT 'loan_product',
--       loan_product,
--       COUNT(*)
--FROM dbo.bank_loan_data
--GROUP BY loan_product

--UNION ALL

--SELECT 'employment_type',
--       employment_type,
--       COUNT(*)
--FROM dbo.bank_loan_data
--GROUP BY employment_type

--UNION ALL

--SELECT 'branch',
--       COALESCE(branch, 'NULL'),
--       COUNT(*)
--FROM dbo.bank_loan_data
--GROUP BY branch

--ORDER BY column_name, category;

--Business task: Find category values that contain leading or trailing spaces.
--SELECT
--    SUM(CASE WHEN branch <> LTRIM(RTRIM(branch)) THEN 1 ELSE 0 END) AS branch_extra_spaces,

--    SUM(CASE WHEN loan_product <> LTRIM(RTRIM(loan_product)) THEN 1 ELSE 0 END) AS product_extra_spaces,

--    SUM(CASE WHEN employment_type <> LTRIM(RTRIM(employment_type)) THEN 1 ELSE 0 END) AS employment_extra_spaces,

--    SUM(CASE WHEN account_status <> LTRIM(RTRIM(account_status)) THEN 1 ELSE 0 END) AS status_extra_spaces

--FROM dbo.bank_loan_data;

----Cleaning Question 8 – Check loan date validity
--SELECT
--    MIN(loan_date) AS earliest_loan_date,
--    MAX(loan_date) AS latest_loan_date,

--    SUM(CASE
--        WHEN loan_date IS NULL THEN 1
--        ELSE 0
--    END) AS missing_loan_dates,

--    SUM(CASE
--        WHEN loan_date > GETDATE() THEN 1
--        ELSE 0
--    END) AS future_loan_dates

--FROM dbo.bank_loan_data;

----Business task: Identify customers whose age is below 18 or above 100.
--  SELECT
--    MIN(customer_age) AS minimum_age,
--    MAX(customer_age) AS maximum_age,
--    AVG(CAST(customer_age AS DECIMAL(10,2))) AS average_age,

--    SUM(CASE
--        WHEN customer_age < 18 THEN 1
--        ELSE 0
--    END) AS below_18,

--    SUM(CASE
--        WHEN customer_age > 100 THEN 1
--        ELSE 0
--    END) AS above_100,

--    SUM(CASE
--        WHEN customer_age IS NULL THEN 1
--        ELSE 0
--    END) AS missing_age

--FROM dbo.bank_loan_data;

--Business task: Check the minimum, maximum and average risk score, and identify values outside the expected 0–1 range.
--SELECT
--    MIN(risk_score) AS minimum_risk_score,
--    MAX(risk_score) AS maximum_risk_score,
--    AVG(risk_score) AS average_risk_score,

--    SUM(CASE
--        WHEN risk_score < 0 THEN 1
--        ELSE 0
--    END) AS below_zero,

--    SUM(CASE
--        WHEN risk_score > 1 THEN 1
--        ELSE 0
--    END) AS above_one,

--    SUM(CASE
--        WHEN risk_score IS NULL THEN 1
--        ELSE 0
--    END) AS missing_risk_score

--FROM dbo.bank_loan_data;

----Business task: Check whether the risk_band column contains consistent categories and missing values.
--select
--   risk_band,
--   count(*) as total_loans,
--   min(risk_score) as minimum_risk_score,
--   max(risk_score) as maximum_risk_score,
--   sum(case when risk_band is null then 1 else 0 end) as missing_values
--from dbo.bank_loan_data
--group by risk_band 
--order by total_loans DESC;

--Business task: Check whether default_flag contains only valid BIT values and whether its distribution matches account status.
--SELECT
--    account_status,
--    default_flag,
--    COUNT(*) AS total_loans
--FROM dbo.bank_loan_data
--GROUP BY
--    account_status,
--    default_flag
--ORDER BY
--    account_status,
--    default_flag;

    --Business task: Identify unusual repayment-delay values

--    SELECT
--    MIN(days_past_due) AS minimum_days_past_due,

--    MAX(days_past_due) AS maximum_days_past_due,

--    AVG(CAST(days_past_due AS DECIMAL(10,2))) AS average_days_past_due,

--    SUM(CASE
--        WHEN days_past_due IS NULL THEN 1
--        ELSE 0
--    END) AS missing_values,

--    SUM(CASE
--        WHEN days_past_due < 0 THEN 1
--        ELSE 0
--    END) AS negative_values

--FROM dbo.bank_loan_data;

------Business task: Identify loans where outstanding balance is greater than the original loan amount.
--SELECT
--    COUNT(*) AS total_loans,

--    SUM(CASE
--        WHEN outstanding_balance_inr > loan_amount_inr THEN 1
--        ELSE 0
--    END) AS balance_above_loan_amount,

--    SUM(CASE
--        WHEN outstanding_balance_inr = loan_amount_inr THEN 1
--        ELSE 0
--    END) AS balance_equal_to_loan_amount,

--    SUM(CASE
--        WHEN outstanding_balance_inr < loan_amount_inr THEN 1
--        ELSE 0
--    END) AS balance_below_loan_amount

--FROM dbo.bank_loan_data;

----Business task: Identify loans where outstanding balance is greater than the original loan amount.
--  SELECT
--    COUNT(*) AS total_loans,

--    SUM(CASE
--        WHEN emi_inr > loan_amount_inr THEN 1
--        ELSE 0
--    END) AS emi_above_loan_amount,

--    SUM(CASE
--        WHEN emi_inr = loan_amount_inr THEN 1
--        ELSE 0
--    END) AS emi_equal_to_loan_amount,

--    SUM(CASE
--        WHEN emi_inr < loan_amount_inr THEN 1
--        ELSE 0
--    END) AS emi_below_loan_amount

--FROM dbo.bank_loan_data;


----Business task: Check loan repayment terms and identify unusual values.
--  SELECT
--    MIN(loan_term_months) AS minimum_loan_term,
--    MAX(loan_term_months) AS maximum_loan_term,

--    AVG(CAST(loan_term_months AS DECIMAL(10,2))) AS average_loan_term,

--    SUM(CASE
--        WHEN loan_term_months < 6 THEN 1
--        ELSE 0
--    END) AS below_6_months,

--    SUM(CASE
--        WHEN loan_term_months > 360 THEN 1
--        ELSE 0
--    END) AS above_360_months,

--    SUM(CASE
--        WHEN loan_term_months IS NULL THEN 1
--        ELSE 0
--    END) AS missing_terms

--FROM dbo.bank_loan_data;

--Business task: Check whether DTI values are valid and identify unusually high ratios.
--SELECT
--    MIN(debt_to_income_ratio) AS minimum_dti,
--    MAX(debt_to_income_ratio) AS maximum_dti,
--    AVG(debt_to_income_ratio) AS average_dti,

--    SUM(CASE
--        WHEN debt_to_income_ratio < 0 THEN 1
--        ELSE 0
--    END) AS negative_dti,

--    SUM(CASE
--        WHEN debt_to_income_ratio > 2 THEN 1
--        ELSE 0
--    END) AS dti_above_2,

--    SUM(CASE
--        WHEN debt_to_income_ratio IS NULL THEN 1
--        ELSE 0
--    END) AS missing_dti

--FROM dbo.bank_loan_data;

----Business task: Check whether the total scheduled EMI amount is greater than the original loan amount.
-- SELECT
--    COUNT(*) AS total_loans,

--    SUM(CASE
--        WHEN emi_inr * loan_term_months > loan_amount_inr
--        THEN 1 ELSE 0
--    END) AS scheduled_payment_above_loan,

--    SUM(CASE
--        WHEN emi_inr * loan_term_months = loan_amount_inr
--        THEN 1 ELSE 0
--    END) AS scheduled_payment_equal_loan,

--    SUM(CASE
--        WHEN emi_inr * loan_term_months < loan_amount_inr
--        THEN 1 ELSE 0
--    END) AS scheduled_payment_below_loan

--FROM dbo.bank_loan_data;

--Business task: Compare the recorded EMI with an estimated EMI calculated from the loan amount, interest rate and loan term.
--WITH EMI_Check AS
--(
--    SELECT
--        loan_id,
--        emi_inr,
--        loan_amount_inr,
--        interest_rate_pct,
--        loan_term_months,

--        (
--            loan_amount_inr *
--            (interest_rate_pct / 1200.0) *
--            POWER(
--                1 + interest_rate_pct / 1200.0,
--                loan_term_months
--            )
--        )
--        /
--        (
--            POWER(
--                1 + interest_rate_pct / 1200.0,
--                loan_term_months
--            ) - 1
--        ) AS calculated_emi

--    FROM dbo.bank_loan_data
--    WHERE interest_rate_pct > 0
--      AND loan_term_months > 0
--)
--SELECT
--    COUNT(*) AS total_loans,

--    SUM(CASE
--        WHEN ABS(emi_inr - calculated_emi) > 1
--        THEN 1 ELSE 0
--    END) AS emi_mismatch,

--    AVG(ABS(emi_inr - calculated_emi)) AS average_emi_difference,

--    MAX(ABS(emi_inr - calculated_emi)) AS maximum_emi_difference

--FROM EMI_Check;


----Cleaning Question 20 – Check default flag against account status
--SELECT
--    COUNT(*) AS total_loans,

--    SUM(CASE
--        WHEN account_status IN ('Default', 'Delinquent', 'Restructured')
--             AND default_flag <> 1
--        THEN 1

--        WHEN account_status IN ('Closed', 'Current', 'Early Delinquency')
--             AND default_flag <> 0
--        THEN 1

--        ELSE 0
--    END) AS inconsistent_records

--FROM dbo.bank_loan_data;

--Check whether loan IDs and customer IDs contain blank or empty values.
--SELECT
--    SUM(CASE
--        WHEN loan_id IS NULL OR LTRIM(RTRIM(loan_id)) = ''
--        THEN 1 ELSE 0
--    END) AS blank_loan_ids,

--    SUM(CASE
--        WHEN customer_id IS NULL OR LTRIM(RTRIM(customer_id)) = ''
--        THEN 1 ELSE 0
--    END) AS blank_customer_ids
--FROM dbo.bank_loan_data;

----Check whether any loan has a negative outstanding balance.
-- SELECT
--    COUNT(*) AS total_loans,
--    SUM(CASE
--        WHEN outstanding_balance_inr < 0
--        THEN 1 ELSE 0
--    END) AS negative_balance_loans,
--    MIN(outstanding_balance_inr) AS minimum_balance
--FROM dbo.bank_loan_data;

--Check whether any loan has an invalid interest rate (zero or negative).
--SELECT
--    COUNT(*) AS total_loans,
--    SUM(CASE
--        WHEN interest_rate_pct <= 0
--        THEN 1 ELSE 0
--    END) AS invalid_interest_rates,
--    MIN(interest_rate_pct) AS minimum_interest_rate,
--    MAX(interest_rate_pct) AS maximum_interest_rate
--FROM dbo.bank_loan_data;

----Check whether any loan has an invalid EMI value (zero or negative).
--SELECT
--    COUNT(*) AS total_loans,
--    SUM(CASE
--        WHEN emi_inr <= 0 THEN 1
--        ELSE 0
--    END) AS invalid_emi_records,
--    MIN(emi_inr) AS minimum_emi,
--    MAX(emi_inr) AS maximum_emi
--FROM dbo.bank_loan_data;

----Check whether any loan has a negative number of days past due.
--SELECT
--    COUNT(*) AS total_loans,
--    SUM(CASE
--        WHEN days_past_due < 0 THEN 1
--        ELSE 0
--    END) AS negative_dpd_records,
--    MIN(days_past_due) AS minimum_dpd,
--    MAX(days_past_due) AS maximum_dpd
--FROM dbo.bank_loan_data;

--Check whether loan amounts are unusually high compared with the overall average.
--SELECT
--    COUNT(*) AS total_loans,
--    AVG(loan_amount_inr) AS average_loan_amount,
--    MAX(loan_amount_inr) AS maximum_loan_amount,
--    MIN(loan_amount_inr) AS minimum_loan_amount
--FROM dbo.bank_loan_data;

----Find loans whose amount is more than 3 times the overall average loan amount.
-- SELECT
--    loan_id,
--    customer_id,
--    loan_product,
--    loan_amount_inr
--FROM dbo.bank_loan_data
--WHERE loan_amount_inr > (
--    SELECT AVG(loan_amount_inr) * 3
--    FROM dbo.bank_loan_data
--)
--ORDER BY loan_amount_inr DESC;

--Let's check whether these unusually high loans are concentrated in particular branches.
-- SELECT
--    branch,
--    COUNT(*) AS high_value_loans,
--    ROUND(AVG(loan_amount_inr), 2) AS average_loan_amount,
--    SUM(loan_amount_inr) AS total_loan_value
--FROM dbo.bank_loan_data
--WHERE loan_amount_inr > (
--    SELECT AVG(loan_amount_inr) * 3
--    FROM dbo.bank_loan_data
--)
--GROUP BY branch
--ORDER BY high_value_loans DESC;

----Cleaning Question 29 — Find high-value loans with missing branch
--SELECT
--    loan_id,
--    customer_id,
--    loan_product,
--    loan_amount_inr,
--    branch
--FROM dbo.bank_loan_data
--WHERE branch IS NULL
--  AND loan_amount_inr > (
--      SELECT AVG(loan_amount_inr) * 3
--      FROM dbo.bank_loan_data
--  )
--ORDER BY loan_amount_inr DESC;

--Check how many missing values remain in important columns.
--SELECT
--    COUNT(*) AS total_rows,

--    SUM(CASE WHEN branch IS NULL THEN 1 ELSE 0 END)
--        AS missing_branch,

--    SUM(CASE WHEN credit_score IS NULL THEN 1 ELSE 0 END)
--        AS missing_credit_score,

--    SUM(CASE WHEN annual_income_inr IS NULL THEN 1 ELSE 0 END)
--        AS missing_annual_income,

--    SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END)
--        AS missing_customer_id

--FROM dbo.bank_loan_data;

----Question: What is the total number of loans, total loan amount, average loan amount, minimum loan amount, and maximum loan amount?
-- SELECT
--    COUNT(*) AS total_loans,
--    SUM(loan_amount_inr) AS total_loan_amount,
--    AVG(loan_amount_inr) AS average_loan_amount,
--    MIN(loan_amount_inr) AS minimum_loan_amount,
--    MAX(loan_amount_inr) AS maximum_loan_amount
--FROM dbo.bank_loan_data;

----Question: Which loan product has the highest number of loans and the highest total loan amount?
--  SELECT
--    loan_product,
--    COUNT(*) AS total_loans,
--    SUM(loan_amount_inr) AS total_loan_amount,
--    ROUND(AVG(loan_amount_inr), 2) AS average_loan_amount
--FROM dbo.bank_loan_data
--GROUP BY loan_product
--ORDER BY total_loan_amount DESC;

--Question: Which branch has the highest loan portfolio value?
--SELECT
--    branch,
--    COUNT(*) AS total_loans,
--    SUM(loan_amount_inr) AS total_loan_amount,
--    ROUND(AVG(loan_amount_inr), 2) AS average_loan_amount
--FROM dbo.bank_loan_data
--GROUP BY branch
--ORDER BY total_loan_amount DESC;

--SELECT
--    account_status,
--    COUNT(*) AS total_loans,
--    SUM(loan_amount_inr) AS total_loan_amount,
--    ROUND(AVG(loan_amount_inr), 2) AS average_loan_amount
--FROM dbo.bank_loan_data
--GROUP BY account_status
--ORDER BY total_loans DESC;

----Business question: Which loan product has the highest default rate?
--SELECT
--    loan_product,
--    COUNT(*) AS total_loans,
--    SUM(CAST(default_flag AS INT)) AS default_loans,
--    ROUND(
--        SUM(CAST(default_flag AS FLOAT)) * 100
--        / COUNT(*), 2
--    ) AS default_rate_pct
--FROM dbo.bank_loan_data
--GROUP BY loan_product
--ORDER BY default_rate_pct DESC;

--Business question: Which branch has the highest default rate?e?
--SELECT
--    employment_type,
--    COUNT(*) AS total_loans,
--    SUM(CAST(default_flag AS INT)) AS default_loans,
--    ROUND(
--        SUM(CAST(default_flag AS FLOAT)) * 100
--        / COUNT(*), 2
--    ) AS default_rate_pct
--FROM dbo.bank_loan_data
--GROUP BY employment_type
--ORDER BY default_rate_pct DESC;

--Business question: Does the default rate increase as the customer's risk band increases?
--SELECT
--    risk_band,
--    COUNT(*) AS total_loans,
--    SUM(CAST(default_flag AS INT)) AS default_loans,
--    ROUND(
--        SUM(CAST(default_flag AS FLOAT)) * 100
--        / COUNT(*), 2
--    ) AS default_rate_pct
--FROM dbo.bank_loan_data
--GROUP BY risk_band
--ORDER BY
--    CASE risk_band
--        WHEN 'Low' THEN 1
--        WHEN 'Medium' THEN 2
--        WHEN 'High' THEN 3
--        WHEN 'Very High' THEN 4
--    END;

    --Business question: Do customers with lower credit scores have higher default rates?
--    USE bank_analytics;
--GO

--WITH CreditGroups AS
--(
--    SELECT
--        CASE
--            WHEN credit_score < 550 THEN 'Below 550'
--            WHEN credit_score < 650 THEN '550-649'
--            WHEN credit_score < 750 THEN '650-749'
--            ELSE '750 and Above'
--        END AS credit_score_group,

--        default_flag
--    FROM dbo.bank_loan_data
--    WHERE credit_score IS NOT NULL
--)

--SELECT
--    credit_score_group,
--    COUNT(*) AS total_loans,

--    SUM(CAST(default_flag AS INT)) AS default_loans,

--    ROUND(
--        SUM(CAST(default_flag AS FLOAT)) * 100
--        / COUNT(*), 2
--    ) AS default_rate_pct

--FROM CreditGroups
--GROUP BY credit_score_group
--ORDER BY
--    CASE credit_score_group
--        WHEN 'Below 550' THEN 1
--        WHEN '550-649' THEN 2
--        WHEN '650-749' THEN 3
--        WHEN '750 and Above' THEN 4
--    END;

--    --Business question: Do defaulted loans have a higher average loan amount than non-defaulted loans?
--     SELECT
--    CASE
--        WHEN default_flag = 1 THEN 'Default'
--        ELSE 'Non-Default'
--    END AS loan_status,

--    COUNT(*) AS total_loans,

--    ROUND(AVG(loan_amount_inr), 2) AS average_loan_amount,

--    ROUND(AVG(outstanding_balance_inr), 2)
--        AS average_outstanding_balance,

--    SUM(loan_amount_inr) AS total_loan_amount

--FROM dbo.bank_loan_data
--GROUP BY default_flag
--ORDER BY default_flag DESC;

--Business question: Which loan duration has the highest default rate?
--WITH LoanTermGroups AS
--(
--    SELECT
--        CASE
--            WHEN loan_term_months <= 12 THEN 'Short Term'
--            WHEN loan_term_months <= 60 THEN 'Medium Term'
--            WHEN loan_term_months <= 120 THEN 'Long Term'
--            ELSE 'Very Long Term'
--        END AS loan_term_group,
--        loan_term_months,
--        default_flag
--    FROM dbo.bank_loan_data
--)
--SELECT
--    loan_term_group,
--    COUNT(*) AS total_loans,
--    SUM(CAST(default_flag AS INT)) AS default_loans,
--    ROUND(
--        SUM(CAST(default_flag AS FLOAT)) * 100
--        / COUNT(*), 2
--    ) AS default_rate_pct,
--    ROUND(AVG(CAST(loan_term_months AS FLOAT)), 2)
--        AS average_loan_term
--FROM LoanTermGroups
--GROUP BY loan_term_group
--ORDER BY
--    CASE loan_term_group
--        WHEN 'Short Term' THEN 1
--        WHEN 'Medium Term' THEN 2
--        WHEN 'Long Term' THEN 3
--        WHEN 'Very Long Term' THEN 4
--    END;

--    --Business question: Do customers with higher debt-to-income ratios have higher default rates?
--    WITH DTIGroups AS
--(
--    SELECT
--        CASE
--            WHEN debt_to_income_ratio < 0.30 THEN 'Low DTI'
--            WHEN debt_to_income_ratio <= 0.50 THEN 'Medium DTI'
--            WHEN debt_to_income_ratio <= 1.00 THEN 'High DTI'
--            ELSE 'Very High DTI'
--        END AS dti_group,
--        debt_to_income_ratio,
--        default_flag
--    FROM dbo.bank_loan_data
--)
--SELECT
--    dti_group,
--    COUNT(*) AS total_loans,
--    SUM(CAST(default_flag AS INT)) AS default_loans,
--    ROUND(
--        SUM(CAST(default_flag AS FLOAT)) * 100
--        / COUNT(*), 2
--    ) AS default_rate_pct,
--    ROUND(AVG(debt_to_income_ratio), 3) AS average_dti
--FROM DTIGroups
--GROUP BY dti_group
--ORDER BY
--    CASE dti_group
--        WHEN 'Low DTI' THEN 1
--        WHEN 'Medium DTI' THEN 2
--        WHEN 'High DTI' THEN 3
--        WHEN 'Very High DTI' THEN 4
--    END;

--Business question: Which customer age group has the highest default rate?
--WITH AgeGroups AS
--(
--    SELECT
--        CASE
--            WHEN customer_age <= 30 THEN 'Young'
--            WHEN customer_age <= 40 THEN 'Early Career'
--            WHEN customer_age <= 50 THEN 'Middle Age'
--            WHEN customer_age <= 60 THEN 'Senior'
--            ELSE 'Older'
--        END AS age_group,
--        customer_age,
--        default_flag
--    FROM dbo.bank_loan_data
--)
--SELECT
--    age_group,
--    COUNT(*) AS total_loans,
--    SUM(CAST(default_flag AS INT)) AS default_loans,
--    ROUND(
--        SUM(CAST(default_flag AS FLOAT)) * 100
--        / COUNT(*), 2
--    ) AS default_rate_pct,
--    ROUND(AVG(CAST(customer_age AS FLOAT)), 2) AS average_age
--FROM AgeGroups
--GROUP BY age_group
--ORDER BY
--    CASE age_group
--        WHEN 'Young' THEN 1
--        WHEN 'Early Career' THEN 2
--        WHEN 'Middle Age' THEN 3
--        WHEN 'Senior' THEN 4
--        WHEN 'Older' THEN 5
--    END;

--    Business question: Do loans with higher interest rates have higher default rates?

--WITH InterestGroups AS
--(
--    SELECT
--        CASE
--            WHEN interest_rate_pct < 10 THEN 'Low'
--            WHEN interest_rate_pct <= 15 THEN 'Medium'
--            WHEN interest_rate_pct <= 20 THEN 'High'
--            ELSE 'Very High'
--        END AS interest_group,
--        interest_rate_pct,
--        default_flag
--    FROM dbo.bank_loan_data
--)
--SELECT
--    interest_group,
--    COUNT(*) AS total_loans,
--    SUM(CAST(default_flag AS INT)) AS default_loans,
--    ROUND(
--        SUM(CAST(default_flag AS FLOAT)) * 100
--        / COUNT(*), 2
--    ) AS default_rate_pct,
--    ROUND(AVG(interest_rate_pct), 2) AS average_interest_rate
--FROM InterestGroups
--GROUP BY interest_group
--ORDER BY
--    CASE interest_group
--        WHEN 'Low' THEN 1
--        WHEN 'Medium' THEN 2
--        WHEN 'High' THEN 3
--        WHEN 'Very High' THEN 4
--    END;

--Business question: Do customers with higher EMI relative to their annual income have higher default rates?
--    WITH EMIBurden AS
--(
--    SELECT
--        CASE
--            WHEN (emi_inr * 12.0 / annual_income_inr) < 0.20
--                THEN 'Low EMI Burden'
--            WHEN (emi_inr * 12.0 / annual_income_inr) < 0.30
--                THEN 'Medium EMI Burden'
--            WHEN (emi_inr * 12.0 / annual_income_inr) < 0.40
--                THEN 'High EMI Burden'
--            ELSE 'Very High EMI Burden'
--        END AS emi_burden_group,
--        emi_inr * 12.0 / annual_income_inr AS emi_burden_ratio,
--        default_flag
--    FROM dbo.bank_loan_data
--    WHERE annual_income_inr > 0
--)
--SELECT
--    emi_burden_group,
--    COUNT(*) AS total_loans,
--    SUM(CAST(default_flag AS INT)) AS default_loans,
--    ROUND(
--        SUM(CAST(default_flag AS FLOAT)) * 100
--        / COUNT(*), 2
--    ) AS default_rate_pct,
--    ROUND(AVG(emi_burden_ratio) * 100, 2)
--        AS average_emi_burden_pct
--FROM EMIBurden
--GROUP BY emi_burden_group
--ORDER BY
--    CASE emi_burden_group
--        WHEN 'Low EMI Burden' THEN 1
--        WHEN 'Medium EMI Burden' THEN 2
--        WHEN 'High EMI Burden' THEN 3
--        WHEN 'Very High EMI Burden' THEN 4
--    END;


--    Business question: Which loan amount category has the highest default rate?
--WITH LoanAmountGroups AS
--(
--    SELECT
--        CASE
--            WHEN loan_amount_inr < 500000 THEN 'Small Loan'
--            WHEN loan_amount_inr < 1500000 THEN 'Medium Loan'
--            WHEN loan_amount_inr < 3000000 THEN 'Large Loan'
--            ELSE 'Very Large Loan'
--        END AS loan_amount_group,
--        loan_amount_inr,
--        default_flag
--    FROM dbo.bank_loan_data
--)
--SELECT
--    loan_amount_group,
--    COUNT(*) AS total_loans,
--    SUM(CAST(default_flag AS INT)) AS default_loans,
--    ROUND(
--        SUM(CAST(default_flag AS FLOAT)) * 100
--        / COUNT(*), 2
--    ) AS default_rate_pct,
--    ROUND(AVG(loan_amount_inr), 2) AS average_loan_amount
--FROM LoanAmountGroups
--GROUP BY loan_amount_group
--ORDER BY
--    CASE loan_amount_group
--        WHEN 'Small Loan' THEN 1
--        WHEN 'Medium Loan' THEN 2
--        WHEN 'Large Loan' THEN 3
--        WHEN 'Very Large Loan' THEN 4
--    END;

--    Business question: Which account status has the highest outstanding loan exposure?
--  SELECT
--    account_status,
--    COUNT(*) AS total_loans,
--    SUM(outstanding_balance_inr) AS total_outstanding_balance,
--    ROUND(AVG(outstanding_balance_inr), 2)
--        AS average_outstanding_balance,
--    MAX(outstanding_balance_inr) AS maximum_outstanding_balance
--FROM dbo.bank_loan_data
--GROUP BY account_status
--ORDER BY total_outstanding_balance DESC;

--Business question: Which branch has the highest outstanding balance from Default and Delinquent loans?
--SELECT
--    branch,
--    COUNT(*) AS risky_loans,

--    SUM(outstanding_balance_inr)
--        AS total_risky_outstanding,

--    ROUND(
--        AVG(outstanding_balance_inr), 2
--    ) AS average_outstanding_balance

--FROM dbo.bank_loan_data

--WHERE account_status IN ('Default', 'Delinquent')

--GROUP BY branch

--ORDER BY total_risky_outstanding DESC;

----Business question: Which branch has the highest outstanding balance from Default and Delinquent loans?
--SELECT
--    branch,
--    COUNT(*) AS risky_loans,
--    SUM(outstanding_balance_inr) AS total_risky_outstanding,
--    ROUND(AVG(outstanding_balance_inr), 2) AS average_outstanding_balance
--FROM dbo.bank_loan_data
--WHERE account_status IN ('Default', 'Delinquent')
--GROUP BY branch
--ORDER BY total_risky_outstanding DESC;

----Business question: Which combination of branch and loan product has the highest default rate?
--USE bank_analytics;
--GO

--SELECT
--    branch,
--    loan_product,
--    COUNT(*) AS total_loans,
--    SUM(CAST(default_flag AS INT)) AS default_loans,
--    ROUND(
--        SUM(CAST(default_flag AS FLOAT)) * 100.0 / COUNT(*),
--        2
--    ) AS default_rate_pct
--FROM dbo.bank_loan_data
--GROUP BY
--    branch,
--    loan_product
--ORDER BY
--    default_rate_pct DESC;

--Business question: How much outstanding balance is associated with each risk band, and how many loans are in each band?
-- USE bank_analytics;
--GO

--SELECT
--    risk_band,
--    COUNT(*) AS total_loans,

--    SUM(CAST(default_flag AS INT)) AS default_loans,

--    SUM(outstanding_balance_inr) AS total_outstanding_balance,

--    ROUND(AVG(outstanding_balance_inr), 2)
--        AS average_outstanding_balance,

--    ROUND(
--        SUM(CAST(default_flag AS FLOAT)) * 100.0 / COUNT(*),
--        2
--    ) AS default_rate_pct

--FROM dbo.bank_loan_data

--GROUP BY risk_band

--ORDER BY total_outstanding_balance DESC;

----Business question: Which employment category has the highest outstanding loan exposure and default rate?
--USE bank_analytics;
--GO

--SELECT
--    employment_type,
--    COUNT(*) AS total_loans,
--    SUM(CAST(default_flag AS INT)) AS default_loans,

--    SUM(outstanding_balance_inr) AS total_outstanding_balance,

--    ROUND(AVG(outstanding_balance_inr), 2)
--        AS average_outstanding_balance,

--    ROUND(
--        SUM(CAST(default_flag AS FLOAT)) * 100.0 / COUNT(*),
--        2
--    ) AS default_rate_pct

--FROM dbo.bank_loan_data
--GROUP BY employment_type
--ORDER BY total_outstanding_balance DESC;

--Business question: Which age group has the highest loan exposure and default rate?
--USE bank_analytics;
--GO

--SELECT
--    CASE
--        WHEN customer_age BETWEEN 21 AND 30 THEN '21-30'
--        WHEN customer_age BETWEEN 31 AND 40 THEN '31-40'
--        WHEN customer_age BETWEEN 41 AND 50 THEN '41-50'
--        WHEN customer_age BETWEEN 51 AND 60 THEN '51-60'
--        ELSE 'Above 60'
--    END AS age_group,

--    COUNT(*) AS total_loans,

--    SUM(CAST(default_flag AS INT)) AS default_loans,

--    SUM(outstanding_balance_inr) AS total_outstanding_balance,

--    ROUND(AVG(outstanding_balance_inr), 2)
--        AS average_outstanding_balance,

--    ROUND(
--        SUM(CAST(default_flag AS FLOAT)) * 100.0 / COUNT(*),
--        2
--    ) AS default_rate_pct

--FROM dbo.bank_loan_data
--GROUP BY
--    CASE
--        WHEN customer_age BETWEEN 21 AND 30 THEN '21-30'
--        WHEN customer_age BETWEEN 31 AND 40 THEN '31-40'
--        WHEN customer_age BETWEEN 41 AND 50 THEN '41-50'
--        WHEN customer_age BETWEEN 51 AND 60 THEN '51-60'
--        ELSE 'Above 60'
--    END
--ORDER BY total_outstanding_balance DESC;

--EDA Question 23 — Loan term and outstanding exposure

--USE bank_analytics;
--GO

--SELECT
--    CASE
--        WHEN loan_term_months <= 12 THEN 'Short Term'
--        WHEN loan_term_months <= 60 THEN 'Medium Term'
--        WHEN loan_term_months <= 120 THEN 'Long Term'
--        ELSE 'Very Long Term'
--    END AS loan_term_group,

--    COUNT(*) AS total_loans,

--    SUM(CAST(default_flag AS INT)) AS default_loans,

--    SUM(outstanding_balance_inr) AS total_outstanding_balance,

--    ROUND(AVG(outstanding_balance_inr), 2)
--        AS average_outstanding_balance,

--    ROUND(
--        SUM(CAST(default_flag AS FLOAT)) * 100.0 / COUNT(*),
--        2
--    ) AS default_rate_pct

--FROM dbo.bank_loan_data
--GROUP BY
--    CASE
--        WHEN loan_term_months <= 12 THEN 'Short Term'
--        WHEN loan_term_months <= 60 THEN 'Medium Term'
--        WHEN loan_term_months <= 120 THEN 'Long Term'
--        ELSE 'Very Long Term'
--    END
--ORDER BY total_outstanding_balance DESC;

--Business question: Which Debt-to-Income (DTI) group has the highest outstanding balance and default rate?
--USE bank_analytics;
--GO

--SELECT
--    CASE
--        WHEN debt_to_income_ratio < 0.30 THEN 'Low DTI'
--        WHEN debt_to_income_ratio <= 0.50 THEN 'Medium DTI'
--        WHEN debt_to_income_ratio <= 1.00 THEN 'High DTI'
--        ELSE 'Very High DTI'
--    END AS dti_group,

--    COUNT(*) AS total_loans,

--    SUM(CAST(default_flag AS INT)) AS default_loans,

--    SUM(outstanding_balance_inr) AS total_outstanding_balance,

--    ROUND(AVG(outstanding_balance_inr), 2)
--        AS average_outstanding_balance,

--    ROUND(
--        SUM(CAST(default_flag AS FLOAT)) * 100.0 / COUNT(*),
--        2
--    ) AS default_rate_pct

--FROM dbo.bank_loan_data
--GROUP BY
--    CASE
--        WHEN debt_to_income_ratio < 0.30 THEN 'Low DTI'
--        WHEN debt_to_income_ratio <= 0.50 THEN 'Medium DTI'
--        WHEN debt_to_income_ratio <= 1.00 THEN 'High DTI'
--        ELSE 'Very High DTI'
--    END
--ORDER BY total_outstanding_balance DESC;

--Business question: Which EMI burden group has the highest outstanding exposure and default rate?
--USE bank_analytics;
--GO

--WITH EMI_Groups AS
--(
--    SELECT
--        CASE
--            WHEN (emi_inr * 12.0 / NULLIF(annual_income_inr, 0)) < 0.20
--                THEN 'Low Burden'
--            WHEN (emi_inr * 12.0 / NULLIF(annual_income_inr, 0)) < 0.30
--                THEN 'Medium Burden'
--            WHEN (emi_inr * 12.0 / NULLIF(annual_income_inr, 0)) < 0.40
--                THEN 'High Burden'
--            ELSE 'Very High Burden'
--        END AS emi_burden_group,

--        default_flag,
--        outstanding_balance_inr,
--        emi_inr * 12.0 / NULLIF(annual_income_inr, 0) AS emi_burden_ratio

--    FROM dbo.bank_loan_data
--    WHERE annual_income_inr > 0
--)

--SELECT
--    emi_burden_group,
--    COUNT(*) AS total_loans,
--    SUM(CAST(default_flag AS INT)) AS default_loans,

--    SUM(outstanding_balance_inr) AS total_outstanding_balance,

--    ROUND(AVG(outstanding_balance_inr), 2)
--        AS average_outstanding_balance,

--    ROUND(AVG(emi_burden_ratio) * 100, 2)
--        AS average_emi_burden_pct,

--    ROUND(
--        SUM(CAST(default_flag AS FLOAT)) * 100.0 / COUNT(*),
--        2
--    ) AS default_rate_pct

--FROM EMI_Groups
--GROUP BY emi_burden_group
--ORDER BY total_outstanding_balance DESC;

--Business question: Which interest-rate group has the highest outstanding balance and default rate?
--USE bank_analytics;
--GO

--SELECT
--    CASE
--        WHEN interest_rate_pct < 10 THEN 'Low Interest'
--        WHEN interest_rate_pct <= 15 THEN 'Medium Interest'
--        WHEN interest_rate_pct <= 20 THEN 'High Interest'
--        ELSE 'Very High Interest'
--    END AS interest_group,

--    COUNT(*) AS total_loans,

--    SUM(CAST(default_flag AS INT)) AS default_loans,

--    SUM(outstanding_balance_inr) AS total_outstanding_balance,

--    ROUND(AVG(outstanding_balance_inr), 2)
--        AS average_outstanding_balance,

--    ROUND(AVG(interest_rate_pct), 2)
--        AS average_interest_rate,

--    ROUND(
--        SUM(CAST(default_flag AS FLOAT)) * 100.0 / COUNT(*),
--        2
--    ) AS default_rate_pct

--FROM dbo.bank_loan_data

--GROUP BY
--    CASE
--        WHEN interest_rate_pct < 10 THEN 'Low Interest'
--        WHEN interest_rate_pct <= 15 THEN 'Medium Interest'
--        WHEN interest_rate_pct <= 20 THEN 'High Interest'
--        ELSE 'Very High Interest'
--    END

--ORDER BY total_outstanding_balance DESC;

--Business question: Which loan product contributes the most outstanding balance, and which has the highest default rate?
--USE bank_analytics;
--GO

--SELECT
--    loan_product,

--    COUNT(*) AS total_loans,

--    SUM(CAST(default_flag AS INT)) AS default_loans,

--    SUM(outstanding_balance_inr) AS total_outstanding_balance,

--    ROUND(AVG(outstanding_balance_inr), 2)
--        AS average_outstanding_balance,

--    ROUND(
--        SUM(CAST(default_flag AS FLOAT)) * 100.0 / COUNT(*),
--        2
--    ) AS default_rate_pct

--FROM dbo.bank_loan_data

--GROUP BY loan_product

--ORDER BY total_outstanding_balance DESC;

--Business question: Compare every branch's total loan amount, outstanding balance and default rate.
--USE bank_analytics;
--GO

--SELECT
--    branch,

--    COUNT(*) AS total_loans,

--    SUM(loan_amount_inr) AS total_loan_amount,

--    SUM(outstanding_balance_inr) AS total_outstanding_balance,

--    SUM(CAST(default_flag AS INT)) AS default_loans,

--    ROUND(
--        SUM(CAST(default_flag AS FLOAT)) * 100.0 / COUNT(*),
--        2
--    ) AS default_rate_pct

--FROM dbo.bank_loan_data

--GROUP BY branch

--ORDER BY total_outstanding_balance DESC;

--Business recommendation: Gurugram deserves attention because of its large portfolio exposure, while Noida deserves attention because of its higher default rate.
-- USE bank_analytics;
--GO

--SELECT
--    YEAR(loan_date) AS loan_year,
--    MONTH(loan_date) AS loan_month,

--    COUNT(*) AS total_loans,

--    SUM(loan_amount_inr) AS total_loan_amount,

--    SUM(outstanding_balance_inr) AS total_outstanding_balance,

--    SUM(CAST(default_flag AS INT)) AS default_loans,

--    ROUND(
--        SUM(CAST(default_flag AS FLOAT)) * 100.0 / COUNT(*),
--        2
--    ) AS default_rate_pct

--FROM dbo.bank_loan_data

--GROUP BY
--    YEAR(loan_date),
--    MONTH(loan_date)

--ORDER BY
--    loan_year,
--    loan_month;

--    Business question: Which year had the highest loan amount, outstanding balance and default rate?
--USE bank_analytics;
--GO

--SELECT
--    YEAR(loan_date) AS loan_year,

--    COUNT(*) AS total_loans,

--    SUM(loan_amount_inr) AS total_loan_amount,

--    SUM(outstanding_balance_inr) AS total_outstanding_balance,

--    SUM(CAST(default_flag AS INT)) AS default_loans,

--    ROUND(
--        SUM(CAST(default_flag AS FLOAT)) * 100.0 / COUNT(*),
--        2
--    ) AS default_rate_pct,

--    ROUND(AVG(loan_amount_inr), 2) AS average_loan_amount

--FROM dbo.bank_loan_data

--GROUP BY YEAR(loan_date)

--ORDER BY loan_year;

--SELECT
--    COUNT(*) AS total_loans,
--    SUM(loan_amount_inr) AS total_loan_amount,
--    SUM(outstanding_balance_inr) AS total_outstanding_balance,
--    SUM(CAST(default_flag AS INT)) AS total_default_loans,

--    ROUND(
--        SUM(CAST(default_flag AS FLOAT)) * 100.0 / COUNT(*),
--        2
--    ) AS default_rate_pct,

--    ROUND(AVG(loan_amount_inr), 2) AS average_loan_amount

--FROM dbo.bank_loan_data;

--SELECT
--    COUNT(*) AS total_npl_loans,

--    SUM(outstanding_balance_inr) AS total_npl_outstanding,

--    SUM(CASE
--        WHEN account_status IN ('Default', 'Delinquent')
--        THEN outstanding_balance_inr
--        ELSE 0
--    END) AS npl_amount,

--    ROUND(
--        SUM(CASE
--            WHEN account_status IN ('Default', 'Delinquent')
--            THEN outstanding_balance_inr
--            ELSE 0
--        END) * 100.0
--        / NULLIF(SUM(outstanding_balance_inr), 0),
--        2
--    ) AS npl_ratio_pct

--FROM dbo.bank_loan_data
--WHERE account_status IN ('Default', 'Delinquent');

--SELECT
--    COUNT(CASE
--        WHEN account_status IN ('Default', 'Delinquent')
--        THEN 1
--    END) AS total_npl_loans,

--    SUM(CASE
--        WHEN account_status IN ('Default', 'Delinquent')
--        THEN outstanding_balance_inr
--        ELSE 0
--    END) AS npl_outstanding_amount,

--    SUM(outstanding_balance_inr) AS total_portfolio_outstanding,

--    ROUND(
--        SUM(CASE
--            WHEN account_status IN ('Default', 'Delinquent')
--            THEN outstanding_balance_inr
--            ELSE 0
--        END) * 100.0 /
--        NULLIF(SUM(outstanding_balance_inr), 0),
--        2
--    ) AS npl_ratio_pct

--FROM dbo.bank_loan_data;

--Business question: How many loans have overdue payments of more than 30 days, and what percentage of the total outstanding balance do they represent?
--SELECT
--    COUNT(CASE
--        WHEN days_past_due > 30 THEN 1
--    END) AS par30_loan_count,

--    SUM(CASE
--        WHEN days_past_due > 30
--        THEN outstanding_balance_inr
--        ELSE 0
--    END) AS par30_outstanding_amount,

--    SUM(outstanding_balance_inr) AS total_portfolio_outstanding,

--    ROUND(
--        SUM(CASE
--            WHEN days_past_due > 30
--            THEN outstanding_balance_inr
--            ELSE 0
--        END) * 100.0 /
--        NULLIF(SUM(outstanding_balance_inr), 0),
--        2
--    ) AS par30_ratio_pct

--FROM dbo.bank_loan_data;

----Business question: Which bank branches have the highest NPL ratio?
-- SELECT
--    branch,

--    COUNT(*) AS total_loans,

--    COUNT(CASE
--        WHEN account_status IN ('Default', 'Delinquent')
--        THEN 1
--    END) AS npl_loans,

--    SUM(CASE
--        WHEN account_status IN ('Default', 'Delinquent')
--        THEN outstanding_balance_inr
--        ELSE 0
--    END) AS npl_outstanding,

--    SUM(outstanding_balance_inr) AS total_outstanding,

--    ROUND(
--        SUM(CASE
--            WHEN account_status IN ('Default', 'Delinquent')
--            THEN outstanding_balance_inr
--            ELSE 0
--        END) * 100.0 /
--        NULLIF(SUM(outstanding_balance_inr), 0),
--        2
--    ) AS npl_ratio_pct

--FROM dbo.bank_loan_data
--GROUP BY branch
--ORDER BY npl_ratio_pct DESC;

--Business question: Which loan product contributes the most NPL outstanding amount?
--  SELECT
--    loan_product,

--    COUNT(*) AS total_loans,

--    COUNT(CASE
--        WHEN account_status IN ('Default', 'Delinquent')
--        THEN 1
--    END) AS npl_loans,

--    SUM(CASE
--        WHEN account_status IN ('Default', 'Delinquent')
--        THEN outstanding_balance_inr
--        ELSE 0
--    END) AS npl_outstanding,

--    ROUND(
--        SUM(CASE
--            WHEN account_status IN ('Default', 'Delinquent')
--            THEN outstanding_balance_inr
--            ELSE 0
--        END) * 100.0 /
--        NULLIF(SUM(outstanding_balance_inr), 0),
--        2
--    ) AS npl_ratio_pct

--FROM dbo.bank_loan_data
--GROUP BY loan_product
--ORDER BY npl_outstanding DESC;

--Business question: How much outstanding balance is concentrated in each risk band, and what percentage of the total portfolio does each band represent?
--  SELECT
--    risk_band,

--    COUNT(*) AS total_loans,

--    SUM(outstanding_balance_inr) AS total_outstanding,

--    ROUND(
--        SUM(outstanding_balance_inr) * 100.0 /
--        NULLIF(
--            (SELECT SUM(outstanding_balance_inr)
--             FROM dbo.bank_loan_data), 0
--        ),
--        2
--    ) AS portfolio_share_pct,

--    SUM(CAST(default_flag AS INT)) AS default_loans

--FROM dbo.bank_loan_data
--GROUP BY risk_band
--ORDER BY total_outstanding DESC;

--Business question: How much outstanding balance is overdue in each category?
--SELECT
--    CASE
--        WHEN days_past_due = 0 THEN 'Current'
--        WHEN days_past_due BETWEEN 1 AND 30 THEN 'PAR 1-30'
--        WHEN days_past_due BETWEEN 31 AND 60 THEN 'PAR 31-60'
--        WHEN days_past_due BETWEEN 61 AND 90 THEN 'PAR 61-90'
--        ELSE 'PAR 90+'
--    END AS overdue_category,

--    COUNT(*) AS total_loans,

--    SUM(outstanding_balance_inr) AS total_outstanding,

--    ROUND(
--        SUM(outstanding_balance_inr) * 100.0 /
--        NULLIF(
--            (SELECT SUM(outstanding_balance_inr)
--             FROM dbo.bank_loan_data), 0
--        ),
--        2
--    ) AS portfolio_share_pct

--FROM dbo.bank_loan_data
--GROUP BY
--    CASE
--        WHEN days_past_due = 0 THEN 'Current'
--        WHEN days_past_due BETWEEN 1 AND 30 THEN 'PAR 1-30'
--        WHEN days_past_due BETWEEN 31 AND 60 THEN 'PAR 31-60'
--        WHEN days_past_due BETWEEN 61 AND 90 THEN 'PAR 61-90'
--        ELSE 'PAR 90+'
--    END
--ORDER BY overdue_category;

--Business question: Which origination year has the highest default rate?
--SELECT
--    YEAR(loan_date) AS loan_year,

--    COUNT(*) AS total_loans,

--    SUM(CAST(default_flag AS INT)) AS default_loans,

--    ROUND(
--        SUM(CAST(default_flag AS FLOAT)) * 100.0 /
--        COUNT(*),
--        2
--    ) AS default_rate_pct,

--    SUM(outstanding_balance_inr) AS total_outstanding,

--    ROUND(AVG(loan_amount_inr), 2) AS average_loan_amount

--FROM dbo.bank_loan_data
--GROUP BY YEAR(loan_date)
--ORDER BY loan_year;


--Business question: How much outstanding balance is associated with loans having a debt-to-income ratio (DTI) greater than 1?
--  SELECT
--    COUNT(*) AS high_dti_loans,

--    SUM(outstanding_balance_inr) AS high_dti_outstanding,

--    ROUND(AVG(debt_to_income_ratio), 2) AS average_dti,

--    SUM(CAST(default_flag AS INT)) AS default_loans,

--    ROUND(
--        SUM(CAST(default_flag AS FLOAT)) * 100.0
--        / COUNT(*),
--        2
--    ) AS default_rate_pct,

--    ROUND(
--        SUM(outstanding_balance_inr) * 100.0 /
--        NULLIF(
--            (SELECT SUM(outstanding_balance_inr)
--             FROM dbo.bank_loan_data), 0
--        ),
--        2
--    ) AS portfolio_exposure_pct

--FROM dbo.bank_loan_data
--WHERE debt_to_income_ratio > 1;

--Business question: How many loans are in each account status, and what percentage of total outstanding balance does each status represent?
--  SELECT
--    account_status,

--    COUNT(*) AS total_loans,

--    SUM(outstanding_balance_inr) AS total_outstanding,

--    ROUND(
--        SUM(outstanding_balance_inr) * 100.0 /
--        NULLIF(
--            (SELECT SUM(outstanding_balance_inr)
--             FROM dbo.bank_loan_data), 0
--        ),
--        2
--    ) AS outstanding_share_pct,

--    SUM(CAST(default_flag AS INT)) AS default_loans

--FROM dbo.bank_loan_data
--GROUP BY account_status
--ORDER BY total_outstanding DESC;

----First task — Customer-level RFM data check
--SELECT
--    COUNT(DISTINCT customer_id) AS total_customers,
--    COUNT(DISTINCT loan_id) AS total_loans,
--    COUNT(*) AS total_records,

--    MIN(loan_date) AS first_loan_date,
--    MAX(loan_date) AS latest_loan_date,

--    COUNT(DISTINCT customer_id) * 1.0 /
--    COUNT(DISTINCT loan_id) AS customer_loan_ratio

--FROM dbo.bank_loan_data;


--Business question: How many days ago did each customer take their loan?
--SELECT top 10
--    customer_id,
--    loan_id,
--    loan_date,

--    DATEDIFF(
--        DAY,
--        loan_date,
--        '2025-12-31'
--    ) AS recency_days,

--    loan_amount_inr,
--    outstanding_balance_inr

--FROM dbo.bank_loan_data
--ORDER BY recency_days ASC;

--SELECT
--    CASE
--        WHEN DATEDIFF(DAY, loan_date, '2025-12-31') <= 365
--            THEN 'Recent'
--        WHEN DATEDIFF(DAY, loan_date, '2025-12-31') <= 730
--            THEN 'Medium'
--        ELSE 'Old'
--    END AS recency_segment,

--    COUNT(*) AS total_customers,

--    ROUND(
--        AVG(CAST(
--            DATEDIFF(DAY, loan_date, '2025-12-31')
--            AS FLOAT
--        )),
--        2
--    ) AS average_recency_days

--FROM dbo.bank_loan_data
--GROUP BY
--    CASE
--        WHEN DATEDIFF(DAY, loan_date, '2025-12-31') <= 365
--            THEN 'Recent'
--        WHEN DATEDIFF(DAY, loan_date, '2025-12-31') <= 730
--            THEN 'Medium'
--        ELSE 'Old'
--    END
--ORDER BY average_recency_days;

----Business question: Which customer segment has the highest loan value?
--   SELECT
--    CASE
--        WHEN loan_amount_inr < 500000
--            THEN 'Low Value'
--        WHEN loan_amount_inr < 1500000
--            THEN 'Medium Value'
--        WHEN loan_amount_inr < 3000000
--            THEN 'High Value'
--        ELSE 'Very High Value'
--    END AS monetary_segment,

--    COUNT(DISTINCT customer_id) AS total_customers,

--    SUM(loan_amount_inr) AS total_loan_amount,

--    ROUND(AVG(loan_amount_inr), 2) AS average_loan_amount,

--    SUM(outstanding_balance_inr) AS total_outstanding,

--    ROUND(AVG(outstanding_balance_inr), 2) AS average_outstanding

--FROM dbo.bank_loan_data

--GROUP BY
--    CASE
--        WHEN loan_amount_inr < 500000
--            THEN 'Low Value'
--        WHEN loan_amount_inr < 1500000
--            THEN 'Medium Value'
--        WHEN loan_amount_inr < 3000000
--            THEN 'High Value'
--        ELSE 'Very High Value'
--    END

--ORDER BY average_loan_amount;

----Business question: How many loans does each customer have?
--SELECT
--    loan_frequency,
--    COUNT(*) AS total_customers
--FROM
--(
--    SELECT
--        customer_id,
--        COUNT(loan_id) AS loan_frequency
--    FROM dbo.bank_loan_data
--    GROUP BY customer_id
--) AS customer_frequency
--GROUP BY loan_frequency
--ORDER BY loan_frequency;

--Now let's create a customer-level RFM dataset.
--SELECT top 10
--    customer_id,

--    loan_id,

--    loan_date,

--    DATEDIFF(
--        DAY,
--        loan_date,
--        '2025-12-31'
--    ) AS recency_days,

--    1 AS frequency,

--    loan_amount_inr AS monetary_value,

--    outstanding_balance_inr,

--    CASE
--        WHEN DATEDIFF(DAY, loan_date, '2025-12-31') <= 365
--            THEN 'Recent'
--        WHEN DATEDIFF(DAY, loan_date, '2025-12-31') <= 730
--            THEN 'Medium'
--        ELSE 'Old'
--    END AS recency_segment,

--    CASE
--        WHEN loan_amount_inr < 500000 THEN 'Low Value'
--        WHEN loan_amount_inr < 1500000 THEN 'Medium Value'
--        WHEN loan_amount_inr < 3000000 THEN 'High Value'
--        ELSE 'Very High Value'
--    END AS monetary_segment

--FROM dbo.bank_loan_data;

--SELECT TOP 10
--    customer_id,

--    DATEDIFF(DAY, loan_date, '2025-12-31') AS recency_days,

--    CASE
--        WHEN DATEDIFF(DAY, loan_date, '2025-12-31') <= 365 THEN 4
--        WHEN DATEDIFF(DAY, loan_date, '2025-12-31') <= 730 THEN 3
--        WHEN DATEDIFF(DAY, loan_date, '2025-12-31') <= 1095 THEN 2
--        ELSE 1
--    END AS recency_score,

--    1 AS frequency_score,

--    loan_amount_inr,

--    CASE
--        WHEN loan_amount_inr < 500000 THEN 1
--        WHEN loan_amount_inr < 1500000 THEN 2
--        WHEN loan_amount_inr < 3000000 THEN 3
--        ELSE 4
--    END AS monetary_score

--FROM dbo.bank_loan_data
--ORDER BY customer_id;

--WITH RFM AS
--(
--    SELECT top 10
--        customer_id,

--        CASE
--            WHEN DATEDIFF(DAY, loan_date, '2025-12-31') <= 365 THEN 4
--            WHEN DATEDIFF(DAY, loan_date, '2025-12-31') <= 730 THEN 3
--            WHEN DATEDIFF(DAY, loan_date, '2025-12-31') <= 1095 THEN 2
--            ELSE 1
--        END AS recency_score,

--        CASE
--            WHEN loan_amount_inr < 500000 THEN 1
--            WHEN loan_amount_inr < 1500000 THEN 2
--            WHEN loan_amount_inr < 3000000 THEN 3
--            ELSE 4
--        END AS monetary_score

--    FROM dbo.bank_loan_data
--)

--SELECT
--    customer_id,
--    recency_score,
--    monetary_score,

--    CASE
--        WHEN recency_score = 4 AND monetary_score = 4
--            THEN 'Recent High Value'

--        WHEN recency_score = 4 AND monetary_score = 3
--            THEN 'Recent Valuable'

--        WHEN recency_score = 3 AND monetary_score = 4
--            THEN 'Medium Recency High Value'

--        WHEN recency_score = 1 AND monetary_score = 1
--            THEN 'Old Low Value'

--        WHEN recency_score = 1 AND monetary_score = 4
--            THEN 'Old High Value'

--        ELSE 'Regular Customer'
--    END AS customer_segment

--FROM RFM
--ORDER BY customer_id;

--Business question: How many customers belong to each segment, and how much loan amount and outstanding balance does each segment represent?
--  WITH RFM AS
--(
--    SELECT
--        customer_id,

--        CASE
--            WHEN DATEDIFF(DAY, loan_date, '2025-12-31') <= 365 THEN 4
--            WHEN DATEDIFF(DAY, loan_date, '2025-12-31') <= 730 THEN 3
--            WHEN DATEDIFF(DAY, loan_date, '2025-12-31') <= 1095 THEN 2
--            ELSE 1
--        END AS recency_score,

--        CASE
--            WHEN loan_amount_inr < 500000 THEN 1
--            WHEN loan_amount_inr < 1500000 THEN 2
--            WHEN loan_amount_inr < 3000000 THEN 3
--            ELSE 4
--        END AS monetary_score,

--        loan_amount_inr,
--        outstanding_balance_inr

--    FROM dbo.bank_loan_data
--),
--Segments AS
--(
--    SELECT *,
--        CASE
--            WHEN recency_score = 4 AND monetary_score = 4
--                THEN 'Recent High Value'
--            WHEN recency_score = 4 AND monetary_score = 3
--                THEN 'Recent Valuable'
--            WHEN recency_score = 3 AND monetary_score = 4
--                THEN 'Medium Recency High Value'
--            WHEN recency_score = 1 AND monetary_score = 1
--                THEN 'Old Low Value'
--            WHEN recency_score = 1 AND monetary_score = 4
--                THEN 'Old High Value'
--            ELSE 'Regular Customer'
--        END AS customer_segment
--    FROM RFM
--)
--SELECT
--    customer_segment,
--    COUNT(*) AS total_customers,
--    SUM(loan_amount_inr) AS total_loan_amount,
--    AVG(loan_amount_inr) AS average_loan_amount,
--    SUM(outstanding_balance_inr) AS total_outstanding
--FROM Segments
--GROUP BY customer_segment
--ORDER BY total_customers DESC;


--  WITH RFM AS
--(
--    SELECT
--        customer_id,

--        CASE
--            WHEN DATEDIFF(DAY, loan_date, '2025-12-31') <= 365 THEN 4
--            WHEN DATEDIFF(DAY, loan_date, '2025-12-31') <= 730 THEN 3
--            WHEN DATEDIFF(DAY, loan_date, '2025-12-31') <= 1095 THEN 2
--            ELSE 1
--        END AS recency_score,

--        CASE
--            WHEN loan_amount_inr < 500000 THEN 1
--            WHEN loan_amount_inr < 1500000 THEN 2
--            WHEN loan_amount_inr < 3000000 THEN 3
--            ELSE 4
--        END AS monetary_score,

--        outstanding_balance_inr

--    FROM dbo.bank_loan_data
--),
--Segments AS
--(
--    SELECT
--        customer_id,
--        outstanding_balance_inr,

--        CASE
--            WHEN recency_score = 4 AND monetary_score = 4
--                THEN 'Recent High Value'
--            WHEN recency_score = 4 AND monetary_score = 3
--                THEN 'Recent Valuable'
--            WHEN recency_score = 3 AND monetary_score = 4
--                THEN 'Medium Recency High Value'
--            WHEN recency_score = 1 AND monetary_score = 1
--                THEN 'Old Low Value'
--            WHEN recency_score = 1 AND monetary_score = 4
--                THEN 'Old High Value'
--            ELSE 'Regular Customer'
--        END AS customer_segment

--    FROM RFM
--),
--SegmentSummary AS
--(
--    SELECT
--        customer_segment,
--        COUNT(*) AS total_customers,
--        SUM(outstanding_balance_inr) AS total_outstanding
--    FROM Segments
--    GROUP BY customer_segment
--)
--SELECT
--    customer_segment,
--    total_customers,
--    total_outstanding,

--    ROUND(
--        total_outstanding * 100.0 /
--        NULLIF(SUM(total_outstanding) OVER (), 0),
--        2
--    ) AS outstanding_percentage

--FROM SegmentSummary
--ORDER BY total_outstanding DESC;

--Question 1 – Loan Product Performance
-- USE bank_analytics;
--GO

--SELECT
--    loan_product,
--    COUNT(*) AS total_loans,
--    SUM(loan_amount_inr) AS total_loan_amount,
--    AVG(loan_amount_inr) AS average_loan_amount
--FROM dbo.bank_loan_data
--GROUP BY loan_product
--ORDER BY total_loan_amount DESC;

--Question 2
--Loan Product Default Rate Analysis

--SELECT
--    loan_product,

--    COUNT(*) AS total_loans,

--    SUM(CAST(default_flag AS INT)) AS default_loans,

--    ROUND(
--        SUM(CAST(default_flag AS FLOAT)) * 100.0
--        / COUNT(*),
--        2
--    ) AS default_rate_percentage

--FROM dbo.bank_loan_data

--GROUP BY loan_product

--ORDER BY default_rate_percentage DESC;

--Business question: Which bank branch has the highest loan disbursement and how many customers does each branch serve?
--  SELECT
--    branch,
--    COUNT(DISTINCT customer_id) AS total_customers,
--    SUM(loan_amount_inr) AS total_loan_amount,
--    AVG(loan_amount_inr) AS average_loan_amount
--FROM dbo.bank_loan_data
--GROUP BY branch
--ORDER BY total_loan_amount DESC;

--Business question: Which employment category has the highest loan exposure and default rate?
-- SELECT
--    employment_type,

--    COUNT(DISTINCT customer_id) AS total_customers,

--    SUM(loan_amount_inr) AS total_loan_amount,

--    SUM(CAST(default_flag AS INT)) AS default_loans,

--    ROUND(
--        SUM(CAST(default_flag AS FLOAT)) * 100.0
--        / COUNT(*),
--        2
--    ) AS default_rate_percentage

--FROM dbo.bank_loan_data

--GROUP BY employment_type

--ORDER BY default_rate_percentage DESC;

--Business question: How does credit score affect loan defaults?
--  SELECT
--    CASE
--        WHEN credit_score < 600 THEN 'Poor'
--        WHEN credit_score < 700 THEN 'Fair'
--        WHEN credit_score < 750 THEN 'Good'
--        ELSE 'Excellent'
--    END AS credit_score_category,

--    COUNT(DISTINCT customer_id) AS total_customers,

--    SUM(CAST(default_flag AS INT)) AS default_loans,

--    ROUND(
--        SUM(CAST(default_flag AS FLOAT)) * 100.0
--        / COUNT(*),
--        2
--    ) AS default_rate_percentage

--FROM dbo.bank_loan_data

--GROUP BY
--    CASE
--        WHEN credit_score < 600 THEN 'Poor'
--        WHEN credit_score < 700 THEN 'Fair'
--        WHEN credit_score < 750 THEN 'Good'
--        ELSE 'Excellent'
--    END

--ORDER BY default_rate_percentage DESC;

--Business question: Which loan amount category has the highest default rate?
--   SELECT
--    CASE
--        WHEN loan_amount_inr < 500000 THEN 'Small'
--        WHEN loan_amount_inr < 1500000 THEN 'Medium'
--        WHEN loan_amount_inr < 3000000 THEN 'Large'
--        ELSE 'Very Large'
--    END AS loan_amount_category,

--    COUNT(*) AS total_loans,

--    SUM(CAST(default_flag AS INT)) AS default_loans,

--    ROUND(
--        SUM(CAST(default_flag AS FLOAT)) * 100.0
--        / COUNT(*),
--        2
--    ) AS default_rate_percentage

--FROM dbo.bank_loan_data

--GROUP BY
--    CASE
--        WHEN loan_amount_inr < 500000 THEN 'Small'
--        WHEN loan_amount_inr < 1500000 THEN 'Medium'
--        WHEN loan_amount_inr < 3000000 THEN 'Large'
--        ELSE 'Very Large'
--    END

--ORDER BY default_rate_percentage DESC;

--SELECT
--    CASE
--        WHEN interest_rate_pct < 8 THEN 'Low Interest'
--        WHEN interest_rate_pct < 12 THEN 'Medium Interest'
--        WHEN interest_rate_pct < 16 THEN 'High Interest'
--        ELSE 'Very High Interest'
--    END AS interest_category,

--    COUNT(*) AS total_loans,

--    SUM(CAST(default_flag AS INT)) AS default_loans,

--    ROUND(
--        SUM(CAST(default_flag AS FLOAT)) * 100.0
--        / COUNT(*),
--        2
--    ) AS default_rate_percentage,

--    ROUND(AVG(interest_rate_pct), 2) AS average_interest_rate

--FROM dbo.bank_loan_data

--GROUP BY
--    CASE
--        WHEN interest_rate_pct < 8 THEN 'Low Interest'
--        WHEN interest_rate_pct < 12 THEN 'Medium Interest'
--        WHEN interest_rate_pct < 16 THEN 'High Interest'
--        ELSE 'Very High Interest'
--    END

--ORDER BY default_rate_percentage DESC;

--Business question: Which DTI category has the highest default rate?
--  SELECT
--    CASE
--        WHEN debt_to_income_ratio < 0.30 THEN 'Low DTI'
--        WHEN debt_to_income_ratio < 0.50 THEN 'Moderate DTI'
--        WHEN debt_to_income_ratio < 0.70 THEN 'High DTI'
--        ELSE 'Very High DTI'
--    END AS dti_category,

--    COUNT(*) AS total_loans,

--    SUM(CAST(default_flag AS INT)) AS default_loans,

--    ROUND(
--        SUM(CAST(default_flag AS FLOAT)) * 100.0
--        / COUNT(*),
--        2
--    ) AS default_rate_percentage,

--    ROUND(AVG(debt_to_income_ratio), 2) AS average_dti

--FROM dbo.bank_loan_data

--GROUP BY
--    CASE
--        WHEN debt_to_income_ratio < 0.30 THEN 'Low DTI'
--        WHEN debt_to_income_ratio < 0.50 THEN 'Moderate DTI'
--        WHEN debt_to_income_ratio < 0.70 THEN 'High DTI'
--        ELSE 'Very High DTI'
--    END

--ORDER BY default_rate_percentage DESC;

--Business question: Which loan tenure category has the highest default rate?
--   SELECT
--    CASE
--        WHEN loan_term_months <= 12 THEN 'Short Term'
--        WHEN loan_term_months <= 36 THEN 'Medium Term'
--        WHEN loan_term_months <= 60 THEN 'Long Term'
--        ELSE 'Very Long Term'
--    END AS loan_term_category,

--    COUNT(*) AS total_loans,

--    SUM(CAST(default_flag AS INT)) AS default_loans,

--    ROUND(
--        SUM(CAST(default_flag AS FLOAT)) * 100.0
--        / COUNT(*),
--        2
--    ) AS default_rate_percentage,

--    ROUND(AVG(loan_amount_inr), 2) AS average_loan_amount

--FROM dbo.bank_loan_data

--GROUP BY
--    CASE
--        WHEN loan_term_months <= 12 THEN 'Short Term'
--        WHEN loan_term_months <= 36 THEN 'Medium Term'
--        WHEN loan_term_months <= 60 THEN 'Long Term'
--        ELSE 'Very Long Term'
--    END

--ORDER BY default_rate_percentage DESC;

--Business question: Which customer age group has the highest default rate?
--  SELECT
--    CASE
--        WHEN customer_age < 25 THEN 'Young'
--        WHEN customer_age <= 35 THEN 'Early Career'
--        WHEN customer_age <= 45 THEN 'Middle Age'
--        WHEN customer_age <= 60 THEN 'Mature'
--        ELSE 'Senior'
--    END AS age_category,

--    COUNT(DISTINCT customer_id) AS total_customers,

--    SUM(CAST(default_flag AS INT)) AS default_loans,

--    ROUND(
--        SUM(CAST(default_flag AS FLOAT)) * 100.0
--        / COUNT(*),
--        2
--    ) AS default_rate_percentage,

--    ROUND(AVG(loan_amount_inr), 2) AS average_loan_amount

--FROM dbo.bank_loan_data

--GROUP BY
--    CASE
--        WHEN customer_age < 25 THEN 'Young'
--        WHEN customer_age <= 35 THEN 'Early Career'
--        WHEN customer_age <= 45 THEN 'Middle Age'
--        WHEN customer_age <= 60 THEN 'Mature'
--        ELSE 'Senior'
--    END

--ORDER BY default_rate_percentage DESC;

--Question 11: Branch-wise Default and Outstanding Analysis
--  SELECT
--    branch,

--    COUNT(*) AS total_loans,

--    SUM(CAST(default_flag AS INT)) AS default_loans,

--    ROUND(
--        SUM(CAST(default_flag AS FLOAT)) * 100.0
--        / COUNT(*),
--        2
--    ) AS default_rate_percentage,

--    SUM(
--        CASE
--            WHEN default_flag = 1
--            THEN outstanding_balance_inr
--            ELSE 0
--        END
--    ) AS default_outstanding

--FROM dbo.bank_loan_data

--GROUP BY branch

--ORDER BY default_rate_percentage DESC;

--Question 12 – Monthly Loan Disbursement Trend
--  SELECT 
--    YEAR(loan_date) AS loan_year,
--    MONTH(loan_date) AS loan_month,
--    COUNT(*) AS total_loans,
--    SUM(loan_amount_inr) AS total_loan_amount,
--    AVG(loan_amount_inr) AS average_loan_amount
--FROM dbo.bank_loan_data
--GROUP BY
--    YEAR(loan_date),
--    MONTH(loan_date)
--ORDER BY
--    loan_year,
--    loan_month;

--    Business question: Which loan products are most popular in each branch?
--    SELECT
--    branch,
--    loan_product,
--    COUNT(*) AS total_loans,
--    SUM(loan_amount_inr) AS total_loan_amount,
--    AVG(loan_amount_inr) AS average_loan_amount
--FROM dbo.bank_loan_data
--GROUP BY
--    branch,
--    loan_product
--ORDER BY
--    branch,
--    total_loans DESC;

--    Business question: Which combinations of employment type and credit score have the highest default rates?
--  SELECT
--    employment_type,
--    CASE
--        WHEN credit_score < 580 THEN 'Poor'
--        WHEN credit_score < 670 THEN 'Fair'
--        WHEN credit_score < 740 THEN 'Good'
--        ELSE 'Excellent'
--    END AS credit_score_category,
--    COUNT(*) AS total_loans,
--    SUM(CAST(default_flag AS INT)) AS default_loans,
--    ROUND(
--        SUM(CAST(default_flag AS FLOAT)) * 100.0 / COUNT(*),
--        2
--    ) AS default_rate_percentage,
--    ROUND(AVG(annual_income_inr), 2) AS average_annual_income
--FROM dbo.bank_loan_data
--GROUP BY
--    employment_type,
--    CASE
--        WHEN credit_score < 580 THEN 'Poor'
--        WHEN credit_score < 670 THEN 'Fair'
--        WHEN credit_score < 740 THEN 'Good'
--        ELSE 'Excellent'
--    END
--ORDER BY
--    default_rate_percentage DESC;

--    Business question: Which loan products have the highest outstanding balance compared with their original loan amounts?
--  SELECT
--    loan_product,
--    COUNT(*) AS total_loans,

--    SUM(loan_amount_inr) AS total_loan_amount,

--    SUM(outstanding_balance_inr) AS total_outstanding,

--    ROUND(
--        SUM(outstanding_balance_inr) * 100.0
--        / NULLIF(SUM(loan_amount_inr), 0),
--        2
--    ) AS outstanding_percentage

--FROM dbo.bank_loan_data

--GROUP BY loan_product

--ORDER BY outstanding_percentage DESC;

--Business question: Are customers taking loans that are large compared with their annual income?
-- SELECT
--    employment_type,

--    COUNT(*) AS total_customers,

--    ROUND(AVG(annual_income_inr), 2)
--        AS average_annual_income,

--    ROUND(AVG(loan_amount_inr), 2)
--        AS average_loan_amount,

--    ROUND(
--        AVG(
--            loan_amount_inr * 1.0
--            / NULLIF(annual_income_inr, 0)
--        ),
--        2
--    ) AS average_loan_to_income_ratio,

--    SUM(CAST(default_flag AS INT))
--        AS default_loans,

--    ROUND(
--        SUM(CAST(default_flag AS FLOAT)) * 100.0
--        / COUNT(*),
--        2
--    ) AS default_rate_percentage

--FROM dbo.bank_loan_data

--GROUP BY employment_type

--ORDER BY average_loan_to_income_ratio DESC;

--Business question: Which risk band contributes the most default loans and default outstanding balance?
-- SELECT
--    risk_band,

--    COUNT(*) AS total_loans,

--    SUM(CAST(default_flag AS INT)) AS default_loans,

--    ROUND(
--        SUM(CAST(default_flag AS FLOAT)) * 100.0
--        / COUNT(*),
--        2
--    ) AS default_rate_percentage,

--    SUM(
--        CASE
--            WHEN default_flag = 1
--            THEN outstanding_balance_inr
--            ELSE 0
--        END
--    ) AS default_outstanding_balance

--FROM dbo.bank_loan_data

--GROUP BY risk_band

--ORDER BY default_rate_percentage DESC;

--Business question: Is the bank's default rate increasing or decreasing over the years?
--SELECT
--    YEAR(loan_date) AS loan_year,

--    COUNT(*) AS total_loans,

--    SUM(CAST(default_flag AS INT)) AS default_loans,

--    ROUND(
--        SUM(CAST(default_flag AS FLOAT)) * 100.0
--        / COUNT(*),
--        2
--    ) AS default_rate_percentage,

--    SUM(outstanding_balance_inr) AS total_outstanding_balance

--FROM dbo.bank_loan_data

--GROUP BY YEAR(loan_date)

--ORDER BY loan_year;

--question: Do customers with higher EMI burdens have higher default rates?
--SELECT
--    CASE
--        WHEN emi_inr * 12.0 / NULLIF(annual_income_inr, 0) <= 0.20
--            THEN 'Low EMI Burden'

--        WHEN emi_inr * 12.0 / NULLIF(annual_income_inr, 0) <= 0.40
--            THEN 'Moderate EMI Burden'

--        WHEN emi_inr * 12.0 / NULLIF(annual_income_inr, 0) <= 0.60
--            THEN 'High EMI Burden'

--        ELSE 'Very High EMI Burden'
--    END AS emi_burden_category,

--    COUNT(*) AS total_loans,

--    SUM(CAST(default_flag AS INT)) AS default_loans,

--    ROUND(
--        SUM(CAST(default_flag AS FLOAT)) * 100.0 / COUNT(*),
--        2
--    ) AS default_rate_percentage,

--    ROUND(AVG(annual_income_inr), 2) AS average_annual_income,

--    ROUND(
--        AVG(emi_inr * 12.0 / NULLIF(annual_income_inr, 0)),
--        2
--    ) AS average_emi_income_ratio

--FROM dbo.bank_loan_data

--GROUP BY
--    CASE
--        WHEN emi_inr * 12.0 / NULLIF(annual_income_inr, 0) <= 0.20
--            THEN 'Low EMI Burden'
--        WHEN emi_inr * 12.0 / NULLIF(annual_income_inr, 0) <= 0.40
--            THEN 'Moderate EMI Burden'
--        WHEN emi_inr * 12.0 / NULLIF(annual_income_inr, 0) <= 0.60
--            THEN 'High EMI Burden'
--        ELSE 'Very High EMI Burden'
--    END

--ORDER BY average_emi_income_ratio DESC;

--question: Which loan products and risk bands contribute the most to the bank's default outstanding balance?
-- WITH DefaultAnalysis AS
--(
--    SELECT
--        loan_product,
--        risk_band,

--        COUNT(*) AS total_loans,

--        SUM(CAST(default_flag AS INT)) AS default_loans,

--        ROUND(
--            SUM(CAST(default_flag AS FLOAT)) * 100.0
--            / COUNT(*),
--            2
--        ) AS default_rate_percentage,

--        SUM(
--            CASE
--                WHEN default_flag = 1
--                THEN outstanding_balance_inr
--                ELSE 0
--            END
--        ) AS default_outstanding

--    FROM dbo.bank_loan_data

--    GROUP BY
--        loan_product,
--        risk_band
--)

--SELECT
--    loan_product,
--    risk_band,
--    total_loans,
--    default_loans,
--    default_rate_percentage,
--    default_outstanding,

--    ROUND(
--        default_outstanding * 100.0 /
--        NULLIF(SUM(default_outstanding) OVER (), 0),
--        2
--    ) AS share_of_total_default_outstanding

--FROM DefaultAnalysis

--ORDER BY default_outstanding DESC;

--Find the top 3 highest-value loans in every branch.
-- USE bank_analytics;
--GO

--WITH LoanRanking AS
--(
--    SELECT
--        branch,
--        loan_id,
--        loan_product,
--        loan_amount_inr,
--        ROW_NUMBER() OVER
--        (
--            PARTITION BY branch
--            ORDER BY loan_amount_inr DESC
--        ) AS loan_rank
--    FROM dbo.bank_loan_data
--)
--SELECT
--    branch,
--    loan_id,
--    loan_product,
--    loan_amount_inr,
--    loan_rank
--FROM LoanRanking
--WHERE loan_rank <= 3
--ORDER BY branch, loan_rank;

--Find the top 3 loan amounts in each loan product, including ties.
--USE bank_analytics;
--GO

--WITH ProductRanking AS
--(
--    SELECT
--        loan_product,
--        loan_id,
--        branch,
--        loan_amount_inr,

--        RANK() OVER
--        (
--            PARTITION BY loan_product
--            ORDER BY loan_amount_inr DESC
--        ) AS loan_rank

--    FROM dbo.bank_loan_data
--)
--SELECT
--    loan_product,
--    loan_id,
--    branch,
--    loan_amount_inr,
--    loan_rank
--FROM ProductRanking
--WHERE loan_rank <= 3
--ORDER BY loan_product, loan_rank;

--Business problem: Find the top 3 distinct loan amount ranks for each branch.
--  USE bank_analytics;
--GO

--WITH BranchRanking AS
--(
--    SELECT
--        branch,
--        loan_id,
--        loan_product,
--        loan_amount_inr,

--        DENSE_RANK() OVER
--        (
--            PARTITION BY branch
--            ORDER BY loan_amount_inr DESC
--        ) AS loan_rank

--    FROM dbo.bank_loan_data
--)
--SELECT
--    branch,
--    loan_id,
--    loan_product,
--    loan_amount_inr,
--    loan_rank
--FROM BranchRanking
--WHERE loan_rank <= 3
--ORDER BY branch, loan_rank;


--Business problem: Compare each branch's yearly loan disbursement with the previous year.
--  USE bank_analytics;
--GO

--WITH YearlyDisbursement AS
--(
--    SELECT
--        branch,
--        YEAR(loan_date) AS loan_year,
--        SUM(loan_amount_inr) AS total_disbursement
--    FROM dbo.bank_loan_data
--    GROUP BY
--        branch,
--        YEAR(loan_date)
--),
--PreviousYear AS
--(
--    SELECT
--        branch,
--        loan_year,
--        total_disbursement,

--        LAG(total_disbursement) OVER
--        (
--            PARTITION BY branch
--            ORDER BY loan_year
--        ) AS previous_year_disbursement

--    FROM YearlyDisbursement
--)
--SELECT
--    branch,
--    loan_year,
--    total_disbursement,
--    previous_year_disbursement,

--    ROUND(
--        (total_disbursement - previous_year_disbursement)
--        * 100.0 / NULLIF(previous_year_disbursement, 0),
--        2
--    ) AS growth_percentage

--FROM PreviousYear
--ORDER BY branch, loan_year;

--Business problem: Compare each year's loan disbursement with the next year's disbursement for every branch.
--USE bank_analytics;
--GO

--WITH YearlyDisbursement AS
--(
--    SELECT
--        branch,
--        YEAR(loan_date) AS loan_year,
--        SUM(loan_amount_inr) AS total_disbursement
--    FROM dbo.bank_loan_data
--    GROUP BY
--        branch,
--        YEAR(loan_date)
--),
--NextYear AS
--(
--    SELECT
--        branch,
--        loan_year,
--        total_disbursement,

--        LEAD(total_disbursement) OVER
--        (
--            PARTITION BY branch
--            ORDER BY loan_year
--        ) AS next_year_disbursement

--    FROM YearlyDisbursement
--)
--SELECT
--    branch,
--    loan_year,
--    total_disbursement,
--    next_year_disbursement,

--    ROUND(
--        (next_year_disbursement - total_disbursement)
--        * 100.0 / NULLIF(total_disbursement, 0),
--        2
--    ) AS next_year_growth_percentage

--FROM NextYear
--ORDER BY branch, loan_year;

--Business problem: Calculate cumulative loan disbursement for every branch, year by year.

--Would you like the complete query?
--USE bank_analytics;
--GO

--WITH YearlyDisbursement AS
--(
--    SELECT
--        branch,
--        YEAR(loan_date) AS loan_year,
--        SUM(loan_amount_inr) AS total_disbursement
--    FROM dbo.bank_loan_data
--    GROUP BY
--        branch,
--        YEAR(loan_date)
--)
--SELECT
--    branch,
--    loan_year,
--    total_disbursement,

--    SUM(total_disbursement) OVER
--    (
--        PARTITION BY branch
--        ORDER BY loan_year
--        ROWS BETWEEN UNBOUNDED PRECEDING
--        AND CURRENT ROW
--    ) AS cumulative_disbursement

--FROM YearlyDisbursement
--ORDER BY branch, loan_year;

--Business problem: Calculate the 3-year moving average of loan disbursement for every branch.
--USE bank_analytics;
--GO

--WITH YearlyDisbursement AS
--(
--    SELECT
--        branch,
--        YEAR(loan_date) AS loan_year,
--        SUM(loan_amount_inr) AS total_disbursement
--    FROM dbo.bank_loan_data
--    GROUP BY
--        branch,
--        YEAR(loan_date)
--)
--SELECT
--    branch,
--    loan_year,
--    total_disbursement,

--    ROUND(
--        AVG(total_disbursement) OVER
--        (
--            PARTITION BY branch
--            ORDER BY loan_year
--            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
--        ),
--        2
--    ) AS moving_average_3_year

--FROM YearlyDisbursement
--ORDER BY branch, loan_year;

--SELECT
--    COUNT(*) AS missing_branch_records
--FROM dbo.bank_loan_data
--WHERE branch IS NULL;

--SELECT
--    loan_id,
--    customer_id,
--    branch,
--    loan_product,
--    loan_amount_inr
--FROM dbo.bank_loan_data
--WHERE branch IS NULL;

--SELECT
--    COALESCE(branch, 'Unknown Branch') AS branch,
--    YEAR(loan_date) AS loan_year,
--    SUM(loan_amount_inr) AS total_disbursement
--FROM dbo.bank_loan_data
--GROUP BY
--    COALESCE(branch, 'Unknown Branch'),
--    YEAR(loan_date)
--ORDER BY branch, loan_year;

--Business problem: Divide all customers into 4 groups based on their loan amount.
--  USE bank_analytics;
--GO

--WITH CustomerSegmentation AS
--(
--    SELECT top 10
--        customer_id,
--        loan_id,
--        branch,
--        loan_product,
--        loan_amount_inr,

--        NTILE(4) OVER
--        (
--            ORDER BY loan_amount_inr ASC
--        ) AS loan_quartile

--    FROM dbo.bank_loan_data
--)
--SELECT
--    customer_id,
--    loan_id,
--    branch,
--    loan_product,
--    loan_amount_inr,
--    loan_quartile,

--    CASE
--        WHEN loan_quartile = 1 THEN 'Low Value'
--        WHEN loan_quartile = 2 THEN 'Medium-Low Value'
--        WHEN loan_quartile = 3 THEN 'Medium-High Value'
--        WHEN loan_quartile = 4 THEN 'High Value'
--    END AS customer_segment

--FROM CustomerSegmentation
--ORDER BY loan_quartile, loan_amount_inr;

--WITH CustomerSegmentation AS
--(
--    SELECT top 10
--        customer_id,
--        loan_amount_inr,
--        NTILE(4) OVER
--        (
--            ORDER BY loan_amount_inr ASC
--        ) AS loan_quartile
--    FROM dbo.bank_loan_data
--)
--SELECT
--    loan_quartile,
--    COUNT(*) AS total_customers,
--    MIN(loan_amount_inr) AS minimum_loan,
--    MAX(loan_amount_inr) AS maximum_loan,
--    ROUND(AVG(loan_amount_inr), 2) AS average_loan
--FROM CustomerSegmentation
--GROUP BY loan_quartile
--ORDER BY loan_quartile;

-- SELECT
--    COUNT(*) AS total_records,
--    COUNT(DISTINCT customer_id) AS unique_customers,
--    MIN(loan_amount_inr) AS minimum_loan,
--    MAX(loan_amount_inr) AS maximum_loan
--FROM dbo.bank_loan_data;

--USE bank_analytics;
--GO

--WITH CustomerSegmentation AS
--(
--    SELECT
--        customer_id,
--        loan_amount_inr,
--        NTILE(4) OVER
--        (
--            ORDER BY loan_amount_inr ASC
--        ) AS loan_quartile
--    FROM dbo.bank_loan_data
--)
--SELECT
--    loan_quartile,
--    COUNT(*) AS total_customers,
--    MIN(loan_amount_inr) AS minimum_loan,
--    MAX(loan_amount_inr) AS maximum_loan,
--    ROUND(AVG(loan_amount_inr), 2) AS average_loan
--FROM CustomerSegmentation
--GROUP BY loan_quartile
--ORDER BY loan_quartile;

--Business problem: Calculate the percentile position of each customer's loan amount using PERCENT_RANK().
-- USE bank_analytics;
--GO

--WITH LoanPercentile AS
--(
--    SELECT
--        customer_id,
--        loan_id,
--        branch,
--        loan_product,
--        loan_amount_inr,

--        PERCENT_RANK() OVER
--        (
--            ORDER BY loan_amount_inr ASC
--        ) AS loan_percentile

--    FROM dbo.bank_loan_data
--)
--SELECT
--    customer_id,
--    loan_id,
--    branch,
--    loan_product,
--    loan_amount_inr,

--    ROUND(loan_percentile * 100, 2) AS percentile_rank,

--    CASE
--        WHEN loan_percentile >= 0.90 THEN 'Top 10% Loan'
--        WHEN loan_percentile >= 0.75 THEN 'Top 25% Loan'
--        WHEN loan_percentile >= 0.50 THEN 'Above Median'
--        ELSE 'Below Median'
--    END AS loan_segment

--FROM LoanPercentile
--ORDER BY loan_percentile DESC;

--WITH LoanPercentile AS
--(
--    SELECT
--        loan_amount_inr,
--        PERCENT_RANK() OVER
--        (
--            ORDER BY loan_amount_inr ASC
--        ) AS loan_percentile
--    FROM dbo.bank_loan_data
--)
--SELECT
--    CASE
--        WHEN loan_percentile >= 0.90 THEN 'Top 10% Loan'
--        WHEN loan_percentile >= 0.75 THEN 'Top 25% Loan'
--        WHEN loan_percentile >= 0.50 THEN 'Above Median'
--        ELSE 'Below Median'
--    END AS loan_segment,

--    COUNT(*) AS total_customers,
--    ROUND(AVG(loan_amount_inr), 2) AS average_loan,
--    MIN(loan_amount_inr) AS minimum_loan,
--    MAX(loan_amount_inr) AS maximum_loan

--FROM LoanPercentile
--GROUP BY
--    CASE
--        WHEN loan_percentile >= 0.90 THEN 'Top 10% Loan'
--        WHEN loan_percentile >= 0.75 THEN 'Top 25% Loan'
--        WHEN loan_percentile >= 0.50 THEN 'Above Median'
--        ELSE 'Below Median'
--    END
--ORDER BY minimum_loan;

----Calculate the cumulative distribution of loan amounts across all customers.
--  USE bank_analytics;
--GO

--WITH LoanDistribution AS
--(
--    SELECT top 10
--        customer_id,
--        loan_id,
--        loan_amount_inr,

--        CUME_DIST() OVER (
--            ORDER BY loan_amount_inr ASC
--        ) AS cumulative_distribution

--    FROM dbo.bank_loan_data
--)

--SELECT
--    customer_id,
--    loan_id,
--    loan_amount_inr,

--    ROUND(cumulative_distribution * 100, 2)
--        AS cumulative_distribution_pct,

--    CASE
--        WHEN cumulative_distribution > 0.90
--            THEN 'Top 10%'

--        WHEN cumulative_distribution > 0.75
--            THEN 'Top 25%'

--        WHEN cumulative_distribution > 0.50
--            THEN 'Middle 50%'

--        ELSE 'Bottom 50%'
--    END AS loan_segment

--FROM LoanDistribution
--ORDER BY loan_amount_inr ASC;

--WITH LoanDistribution AS
--(
--    SELECT
--        CUME_DIST() OVER (
--            ORDER BY loan_amount_inr ASC
--        ) AS cumulative_distribution
--    FROM dbo.bank_loan_data
--)
--SELECT
--    CASE
--        WHEN cumulative_distribution > 0.90 THEN 'Top 10%'
--        WHEN cumulative_distribution > 0.75 THEN 'Top 25%'
--        WHEN cumulative_distribution > 0.50 THEN 'Middle 50%'
--        ELSE 'Bottom 50%'
--    END AS loan_segment,
--    COUNT(*) AS customer_count
--FROM LoanDistribution
--GROUP BY
--    CASE
--        WHEN cumulative_distribution > 0.90 THEN 'Top 10%'
--        WHEN cumulative_distribution > 0.75 THEN 'Top 25%'
--        WHEN cumulative_distribution > 0.50 THEN 'Middle 50%'
--        ELSE 'Bottom 50%'
--    END;


--    --Using the CUME_DIST() window function, calculate the cumulative distribution of loan amounts across all 50,000 customers.
--    USE bank_analytics;
--GO

--WITH LoanDistribution AS
--(
--    SELECT top 10
--        customer_id,
--        loan_id,
--        loan_amount_inr,

--        CUME_DIST() OVER (
--            ORDER BY loan_amount_inr ASC
--        ) AS cumulative_distribution

--    FROM dbo.bank_loan_data
--)

--SELECT
--    customer_id,
--    loan_id,
--    loan_amount_inr,

--    ROUND(
--        cumulative_distribution * 100, 2
--    ) AS cumulative_distribution_pct,

--    CASE
--        WHEN cumulative_distribution > 0.90
--            THEN 'Top 10%'

--        WHEN cumulative_distribution > 0.75
--            THEN 'Top 25%'

--        WHEN cumulative_distribution > 0.50
--            THEN 'Middle 50%'

--        ELSE 'Bottom 50%'
--    END AS loan_segment

--FROM LoanDistribution
--ORDER BY loan_amount_inr ASC;

--Find the highest loan amount for each loan product and display that highest amount alongside every loan belonging to that product.
USE bank_analytics;
GO

SELECT top 10
    customer_id,
    loan_id,
    loan_product,
    loan_amount_inr,

    FIRST_VALUE(loan_amount_inr) OVER (
        PARTITION BY loan_product
        ORDER BY loan_amount_inr DESC
    ) AS highest_loan_in_product

FROM dbo.bank_loan_data
ORDER BY
    loan_product,
    loan_amount_inr DESC;