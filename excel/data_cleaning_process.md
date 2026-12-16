# Data Cleaning Process
**Project:** Bank Customer Churn Analysis  
**Tools Used:** Microsoft Excel, MySQL

## 1. Duplicate Value Removal
- Identified and removed 2 duplicate records from the `Customer_Info` sheet and 2 duplicate records from the `Account_Info` sheet.
- Ensured that duplicate records were removed without affecting valid customer information.

## 2. Standardization of Categorical Values
- Identified inconsistent geographical category names in the `Geography` column.
- Standardized inconsistent entries such as `FRA` and `French` to `France`.
- Ensured consistent naming conventions across categorical values.

## 3. Handling Inconsistent and Missing Values
- Identified cells containing the `?` character, which represented missing or invalid values.
- Used Excel's Find and Replace feature and the SUBSTITUTE function to remove these unwanted characters.
- Converted the affected entries into blank cells for further handling.

## 4. Removal of Redundant Columns
- Removed the `Tenure` column from the `Account_Info` sheet because the same information was already available in the `Customer_Info` sheet.
- Eliminated redundant data to maintain a cleaner and more organized database structure.

## 5. Standardization of Binary Values
- Standardized inconsistent Yes/No values in the `HasCrCard` and `IsActiveMember` columns.
- Converted categorical values into binary representations:
  - `1` = Yes
  - `0` = No
- This ensured consistent data representation and compatibility with MySQL and Power BI.

## 6. Currency Value Standardization
- Removed the Euro (€) currency symbol from the `EstimatedSalary` and `Balance` columns.
- Ensured that both columns contained clean numeric values rather than currency-formatted text.
- Prepared the columns for accurate numerical calculations and database import.

## 7. Handling Blank Values for MySQL Import
- Replaced blank cells in both datasets with the MySQL NULL representation (`\N`).
- Prepared the CSV files for importing into MySQL using the `LOAD DATA INFILE` statement.
- Ensured that missing values could be interpreted as NULL instead of being treated as empty text.

## 8. Final Data Validation
- Reviewed both datasets after cleaning to ensure consistency.
- Verified column names, data types and formatting.
- Checked that the two datasets maintained a consistent customer ID relationship.
- Exported the cleaned datasets as CSV files for importing into MySQL.

## Outcome
Successfully cleaned and standardized both datasets, removed duplicate records, handled inconsistent and missing values, and prepared the data for further analysis using MySQL and Power BI.