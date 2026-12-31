# DAX formulas(applied):
1. To calculate total number of customers.
<pre> Total_Customers = COUNTROWS(Account_Info) </pre>

2. To calculate total numbers of churned customers.
<pre> Churned_Cust = CALCULATE(COUNTROWS(Account_Info), Account_Info[Exited] = 1) </pre>

3. To calculate churned rate.
<pre> ChurnRate = DIVIDE([Churned_Cust], [Total_Customers],0) </pre>

4. To calculate retained customers.
<pre> Retention = CALCULATE(COUNTROWS(Account_Info), Account_Info[Exited]=0) </pre>

5. To calculate retention rate.
<pre> Retention_Rate = DIVIDE([Retention], COUNTROWS(Account_Info),0) </pre>

6. To calculate average balance.
<pre> Average_Bal = AVERAGE(Account_Info[Balance]) </pre>

7. To calculate active and inactive members.
<pre> Active = CALCULATE(COUNT(Account_Info[IsActiveMember]), Account_Info[IsActiveMember] = 1) 
InActive = CALCULATE(COUNT(Account_Info[IsActiveMember]), Account_Info[IsActiveMember] = 0) </pre>

8. To calculate total number of credit card holders.
<pre> Credit_Card_Holder = CALCULATE(COUNT(Account_Info[HasCrCard]), Account_Info[HasCrCard] = 1) </pre>
