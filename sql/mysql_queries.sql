-- Q1: How many Customers are leaving?
-- Churn Rate(Percentage of Total number of excited customer divided by Total Number of customers)
select sum(Exited) as No_of_exited_cust,
       count(*) as Total_Customers,
       COUNT(*) - SUM(Exited) AS Retained_Customers,
	   round(sum(Exited) * 100.0 / count(*), 2) as churn_Rate
from account_info;


-- Q2: Which Customer group are more likely to leave?
-- Ans1: Churn rate by Gender
SELECT
    c.Gender,
    COUNT(*) AS Total_Customers,
    SUM(a.Exited) AS Churned_Customers,
    ROUND(
        SUM(a.Exited) * 100.0 / COUNT(*), 2) AS Churn_Rate
FROM Customer_Info c
JOIN Account_Info a
    ON c.CustomerID = a.CustomerId
GROUP BY c.Gender;

-- Ans2: Churn rate by Geography
SELECT
    c.Geography,
    sum(a.Exited) as Churned_Cust,
    Round(sum(a.Exited) * 100.0 / count(*), 2) as Churn_Rate
FROM Customer_Info c
INNER JOIN Account_Info a
ON c.CustomerID = a.CustomerId
GROUP BY c.Geography
ORDER BY Churn_Rate DESC;
    
-- Q3. Does Customer Age Influence Churn? What to Find? Show Table that showing relationship between Age and Churn
select 
    case
      when c.Age between 18 and 25 then 'Young'
      when c.Age between 26 and 35 then 'Adults'
      when c.Age between 36 and 45 then 'Mid-Adults'
      when c.Age between 46 and 55 then 'Mature-Adults'
      when c.Age between 56 and 65 then 'Seniors'
      when c.Age > 65 then 'Elderly'
      end as Age_Group,
    count(*) as Total_Cust,
    round(sum(a.Exited) / count(*) * 100, 2) as Churn_Rate
from Customer_Info c
inner join Account_Info a
on c.CustomerID = a.CustomerId
group by Age_Group
order by MIN(c.Age) desc;

-- Q4: Does account balance influence churn?
-- Ans1: Show Churn Rate by account balance group. 
select 
    case
      when Balance = 0 then 'Zero Balance'
      when Balance <= 50000 then 'Low Balance'
      when Balance <= 100000 then 'Above Low'
      when Balance <= 150000 then 'Average Balance'
      when Balance <= 200000 then 'High Balance'
      when Balance > 200000 then 'Very High Balance'
      else 'Unknown'
      end as Balance_Category,
    count(*) as Total_Cust,
    sum(Exited) as Churned_Cust,
    round(sum(Exited) / count(*) * 100, 2) as Churn_Rate
from Account_Info
group by Balance_Category
order by Min(Balance);


-- Q5: Are inactive customers are more likely to leave?
-- Ans: Show Churn Rate by Active/Inactive Member
select 
    case when IsActiveMember = 1 then 'Active'
    else 'Inactive'
    end as IsActive,
    round(sum(Exited) * 100 / count(*), 2) as Churn_Rate
from Account_Info
group by IsActiveMember
order by Churn_Rate desc;


-- Q6: Does the number of banking products influence customer retention?
-- Ans1: Show Retention Rate by No. of Products(Short and Precise Ver).
select 
   NumOfProducts,
   round((count(*) - sum(Exited)) * 100.0 / count(*), 2) as Retention_Rate
from Account_Info
group by NumOfProducts
order by NumOfProducts desc;

-- Q7: What is the total number of customers?
-- Ans: Total Customers
select count(*) as Total_Customers from Customer_Info;

-- Q8. How many customers have exited?
-- Ans: Churned Customers
select sum(Exited) as Churned_Cust from Account_Info;

-- Q9. What percentage of customers are retained?
-- Ans: Retention Rate
select 
    count(*) - sum(Exited) as Retention,
    round((count(*) - sum(Exited)) / count(*) * 100.0, 2) as Retention_Rate 
from account_info;

-- Q10. How does the number of exited customers compare with retained customers?
-- Ans. Exited vs Retained Customers
select 
    count(*) as Total_Customers,
    sum(Exited) as Exited_Cust,
    count(*) - sum(Exited) as Retain_Cust
from Account_Info;

-- Q11. Do customers with credit cards have different churn rates?  
select 
    case
      when HasCrCard = 1 then 'Credit Card'
      else 'No Credit Card'
      end as CrCard,
    count(*) as Total_Cust,
    round(sum(Exited) / count(*) * 100.0, 2) as Churn_Rate,
    sum(Exited) as Churned_Cust
from Account_Info 
group by CrCard
order by Churn_Rate;

-- Q12. Does the number of banking products influence churn?
select
    NumOfProducts,
    sum(Exited) as Churned_Cust,
    round(sum(Exited) / count(*) * 100, 2) as Churn_Rate
from Account_Info
group by NumOfProducts
order by Churn_Rate desc;

-- Q13. Does account tenure have any relationship with churn?
select 
    c.Tenure,
    count(*) as Total_Cust,
    sum(a.Exited) as Churned_Cust,
    round(sum(Exited) / count(*) * 100, 2) as Churn_Rate
from Customer_Info c
inner join Account_Info a
on c.CustomerID = a.CustomerId
group by c.Tenure
order by c.Tenure;


-- Q14. What is the average balance of exited and retained customers?
select
    case
      when Exited = 1 then 'Churned'
      else 'Retained'
      end as IsChurned,
    round(Avg(Balance), 2) as Avg_Balance
from Account_Info
group by Exited
order by Avg_Balance desc;

-- 15. Does credit score have a relationship with churn?
select 
    case
      when c.CreditScore <= 550 then 'Poor'
      when c.CreditScore between 551 and 650 then 'Fair'
      when c.CreditScore between 651 and 750 then 'Good'
      when c.CreditScore >= 751 then 'Excellent'
      else 'Unknown'
      end as Credit_Score,
      count(*) as Total_Cust,
      sum(a.Exited) as Churned_Cust,
      round(sum(a.Exited) / count(*) * 100, 2) as Churned_Rate
from Customer_Info c
inner join Account_Info a
on c.CustomerID = a.CustomerId
group by Credit_Score
order by min(c.CreditScore);      

-- Q16. Does estimated salary differ between exited and retained customers?
select 
    case 
      when c.EstimatedSalary <= 10000 then 'Very Poor'
      when c.EstimatedSalary <= 50000 then 'Poor'
      when c.EstimatedSalary <= 100000 then 'Middle Class'
      when c.EstimatedSalary <= 150000 then 'Upper Middle Class'
      when c.EstimatedSalary <= 200000 then 'Rich'
      else 'Ultra Rich'
      end as Sal_Category,
    count(*) as Total_Cust,
    sum(a.Exited) as Churned_Cust,
    round(sum(a.Exited) / count(*) * 100.0, 2) as Churn_Rate,
    count(*) - sum(a.Exited) as Retained_Cust,
    round((count(*) - sum(a.Exited)) / count(*) * 100.0, 2) as Retention_Rate
from Customer_Info c
inner join Account_Info a
on c.CustomerID = a.CustomerId
group by Sal_Category
order by min(c.EstimatedSalary) desc;

-- Q17. Which customer groups have relatively high balances and high churn?
-- Ans1(Gender and Average Balance Vs Churn Rate)
select
    c.Gender,
    round(avg(a.Balance), 2) as Avg_Bal,
    sum(a.Exited) as Churned_Cust,
    round(sum(a.Exited) / count(*) * 100.0, 2) as Churn_Rate
from Customer_Info c
inner join Account_Info a
on c.CustomerID = a.CustomerId
group by Gender;

-- Ans2(Geography and Average Balance Vs Churn Rate)
select
    c.Geography,
    sum(a.Exited) as Churned_Cust,
    round(avg(a.Balance), 2) as Avg_Bal,
    round(sum(a.Exited) / count(*) * 100.0, 2) as Churn_Rate
from Customer_Info c
inner join Account_Info a
on c.CustomerID = a.CustomerId
group by Geography;


-- Q18. Average balance of churned vs retained customers?
SELECT
    CASE
        WHEN Exited = 1 THEN 'Churned'
        ELSE 'Retained'
    END AS Customer_Status,
    COUNT(*) AS Total_Customers,
    ROUND(AVG(Balance), 2) AS Average_Balance
FROM Account_Info
GROUP BY Exited;