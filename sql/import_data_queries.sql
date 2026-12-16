create database Bankdb;
use Bankdb;


-- Create Table1 
create table  Customer_Info(
      CustomerID INT PRIMARY KEY auto_increment,
      Surname VARCHAR(50),
      CreditScore INT,
      Geography VARCHAR(100),
      Gender enum('Male', 'Female', 'Other') not null,
      Age INT,
      Tenure INT,
      EstimatedSalary DECIMAL(10,2)
      );

describe Customer_Info;

-- Create Table2
create table Account_Info(
	   CustomerId INT PRIMARY KEY, FOREIGN KEY (CustomerId) REFERENCES Customer_Info(CustomerId) ON DELETE CASCADE,
       Balance DECIMAL(10,2),
       NumOfProducts INT,
       HasCrCard TINYINT,
       IsActiveMember TINYINT,
       Exited TINYINT
	   );
       
describe Account_Info;

-- To find the location of the secure_file_prev
select @@secure_file_priv;

-- To import the csv data in the table I have created, I must use secure_file_priv of MySQL(Worked!)
-- Blank value in the Age and EstimatedSalary column are replaced with '\N'(capital N) in CSV file
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Cust_Info_SlashN.csv'
INTO TABLE Customer_Info
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY '\\'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;


-- Improted Second File Acc_Info.csv
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Acc_Info.csv'
INTO TABLE Account_Info
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY '\\'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;

SELECT COUNT(*) FROM Customer_Info;
SELECT COUNT(*) FROM Account_Info;

