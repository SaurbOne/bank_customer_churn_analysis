# DAX formulas(applied):
1. To calculate total number of customers.
Total_Customers = COUNTROWS(Account_Info)

2. To calculate total numbers of churned customers.
Churned_Cust = CALCULATE(COUNTROWS(Account_Info), Account_Info[Exited] = 1)

3. To calculate churned rate.
ChurnRate = DIVIDE([Churned_Cust], [Total_Customers],0)

4. To calculate retained customers.
Retention = CALCULATE(COUNTROWS(Account_Info), Account_Info[Exited]=0)

5. To calculate retention rate.
Retention_Rate = DIVIDE([Retention], COUNTROWS(Account_Info),0)

6. To calculate average balance.
Average_Bal = AVERAGE(Account_Info[Balance])

7. To calculate active and inactive members.
Active = CALCULATE(COUNT(Account_Info[IsActiveMember]), Account_Info[IsActiveMember] = 1)
InActive = CALCULATE(COUNT(Account_Info[IsActiveMember]), Account_Info[IsActiveMember] = 0)

8. To calculate total number of credit card holders.
Credit_Card_Holder = CALCULATE(COUNT(Account_Info[HasCrCard]), Account_Info[HasCrCard] = 1)