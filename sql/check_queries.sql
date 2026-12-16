describe Customer_Info;

select count(*) from customer_info;
select count(*) from account_info;
select * from customer_info;
select * from account_info;

-- To Find Duplicates
SELECT CustomerID, COUNT(*)
FROM Customer_Info
GROUP BY CustomerID
HAVING COUNT(*) > 1;

-- Checking Missing Values
SELECT
    SUM(Age IS NULL) AS Missing_Age,
    SUM(CreditScore IS NULL) AS Missing_CreditScore,
    SUM(Geography IS NULL) AS Missing_Geography,
    SUM(EstimatedSalary IS NULL) AS Missing_Salary
FROM Customer_Info;

select sum(age is null) as Missing_Age from customer_info;

-- Checking Invalid Binary Values
SELECT DISTINCT HasCrCard, IsActiveMember, Exited
FROM Account_Info;

-- Check whether both tables have matching customer records
SELECT COUNT(*) AS Unmatched_Customers
FROM Customer_Info c
LEFT JOIN Account_Info a
    ON c.CustomerID = a.CustomerId
WHERE a.CustomerId IS NULL;

-- Check whether both tables contain the same number of customers:
SELECT
    (SELECT COUNT(*) FROM Customer_Info) AS Customer_Count,
    (SELECT COUNT(*) FROM Account_Info) AS Account_Count;