CREATE DATABASE retail_financial_analysis;

USE retail_financial_analysis;

SHOW DATABASES;

SELECT*
FROM sales_transactions_cleaned
LIMIT 10;

SELECT
	Transaction_Date,
    Product_ID,
    Quantity_Sold,
    Net_Sales_Amount
FROM sales_transactions_cleaned
LIMIT 10;

SELECT
	Sales_Channel,
    Net_Sales_Amount
FROM sales_transactions_cleaned
LIMIT 10;

SELECT*
FROM sales_transactions_cleaned
WHERE Sales_Channel ='Online';

SELECT*
FROM sales_transactions_cleaned
WHERE Sales_Channel ='In-Store';

SELECT*
FROM sales_transactions_cleaned
WHERE Payment_Method ='Cash';

SELECT
	Transaction_ID,
    Transaction_Date,
    Sales_Channel,
    Net_Sales_Amount
FROM sales_transactions_cleaned
WHERE Net_Sales_Amount >100000;

SELECT
	Transaction_ID,
    Transaction_Date,
    Sales_Channel,
    Net_Sales_Amount
FROM sales_transactions_cleaned
WHERE Net_Sales_Amount <50000;

SELECT
	Transaction_ID,
    Sales_Channel,
    Net_Sales_Amount
FROM sales_transactions_cleaned
WHERE Net_Sales_Amount >=75000;

SELECT
	COUNT(*) AS Number_of_Transactions
FROM sales_transactions_cleaned
WHERE Net_Sales_Amount >=75000;

SELECT
	COUNT(*) AS Number_of_Transactions
FROM sales_transactions_cleaned
WHERE Net_Sales_Amount < 50000;

SELECT
	COUNT(*) AS Number_of_transactions
FROM sales_transactions_cleaned
WHERE Net_Sales_Amount = 50000;

SELECT
	COUNT(*) AS Number_of_transactions
FROM sales_transactions_cleaned
WHERE Net_Sales_Amount <> 50000;

SELECT *
FROM sales_transactions_cleaned
WHERE Transaction_Status ='Completed'
AND Net_Sales_Amount >=100000;

SELECT 
	COUNT(*) AS Number_of_Transactions
FROM sales_transactions_cleaned
WHERE Transaction_Status ='Completed'
AND Net_Sales_Amount >=100000;

SELECT
	COUNT(*) AS Number_of_Transactions
FROM sales_transactions_cleaned
WHERE Transaction_Status ='Completed'
OR Net_Sales_Amount >=100000;

SELECT
	COUNT(*) AS Number_of_Transactions
FROM sales_transactions_cleaned
WHERE Net_Sales_Amount BETWEEN 50000 AND 100000;

SELECT
	COUNT(*) AS Number_of_Transactions
FROM sales_transactions_cleaned
WHERE Sales_Channel IN ('In-Store','Online','MarketPlace');

SELECT
	COUNT(*) AS Unkown_Channel_Transactions
FROM sales_transactions_cleaned
WHERE Sales_Channel ='Unknown';

SELECT
	Transaction_Status,
    COUNT(*) AS Number_of_Transactions
FROM sales_transactions_cleaned
GROUP BY Transaction_Status;

SELECT
	Payment_Method,
    COUNT(*) AS Number_of_Transactions
FROM sales_transactions_cleaned
GROUP BY Payment_Method;

SELECT
	Transaction_ID,
    Transaction_Date,
    Sales_Channel,
    Net_Sales_Amount
FROM sales_transactions_cleaned
ORDER BY Net_Sales_Amount DESC
LIMIT 5;

SELECT
	Transaction_ID,
    Transaction_Date,
    Sales_Channel,
    Net_Sales_Amount
FROM sales_transactions_cleaned
ORDER BY Net_Sales_Amount ASC
LIMIT 5;

SELECT
	SUM(Net_Sales_Amount) AS Total_Net_Sales
FROM sales_transactions_cleaned;

SELECT
	AVG(Net_Sales_Amount) AS Average_Net_Sales
FROM sales_transactions_cleaned;

SELECT
	Sales_Channel,
    SUM(Net_Sales_Amount) AS Total_Revenue
FROM sales_transactions_cleaned
GROUP BY Sales_Channel
ORDER BY Total_Revenue DESC;

SELECT
	MONTH(Transaction_Date) AS Sales_Month,
    SUM(Net_Sales_Amount) AS Total_Revenue
FROM sales_transactions_cleaned
GROUP BY MONTH(Transaction_Date)
ORDER BY Sales_Month;

SELECT
	SUM(Cost_of_Goods_Sold) AS Total_COGS
FROM sales_transactions_cleaned;

SELECT
	SUM(Gross_Profit) AS Total_Gross_Profit
FROM sales_transactions_cleaned;

SELECT
	SUM(Return_Amount) AS Total_Return_Amount
FROM sales_transactions_cleaned;

SELECT
	SUM(Net_Sales_Amount)
    - SUM(Cost_of_Goods_Sold)
    - SUM(Return_Amount)
    + SUM(COGS_Returned) AS
Adjusted_Gross_Profit
FROM sales_transactions_cleaned;

SELECT
	SUM(Net_Sales_Amount)
    - SUM(Cost_of_Goods_Sold)
    - SUM(Return_Amount)
    + SUM(COGS_Returned) AS
Adjusted_Gross_Profit
FROM sales_transactions_cleaned
GROUP BY Sales_Channel
ORDER BY Adjusted_Gross_Profit DESC;

DESCRIBE sales_transactions_cleaned;

SELECT Transaction_Date
FROM sales_transactions_cleaned
LIMIT 5;

SELECT
    MONTH(STR_TO_DATE(Transaction_Date, '%d/%m/%Y')) AS Sales_Month,
    MONTHNAME(STR_TO_DATE(Transaction_Date, '%d/%m/%Y')) AS Month_Name,
    SUM(Net_Sales_Amount) AS Total_Revenue
FROM Sales_Transactions_Cleaned
GROUP BY
    MONTH(STR_TO_DATE(Transaction_Date, '%d/%m/%Y')),
    MONTHNAME(STR_TO_DATE(Transaction_Date, '%d/%m/%Y'))
ORDER BY Sales_Month;

SELECT
		Product_ID,
        SUM(Net_Sales_Amount) AS Total_Revenue
	FROM sales_transactions_cleaned
    GROUP BY Product_ID
    ORDER BY Total_Revenue DESC
    LIMIT 10;
    
SELECT
	Product_ID,
    SUM(Net_Sales_Amount)
    - SUM(Cost_of_Goods_Sold)
    - SUM(Return_Amount)
    + SUM(COGS_Returned) AS
Adjusted_Gross_Profit
FROM sales_transactions_cleaned
GROUP BY Product_ID
ORDER BY Adjusted_Gross_Profit DESC
LIMIT 10;

SELECT
	Store_ID,
    SUM(Net_Sales_Amount) AS Total_Revenue
FROM sales_transactions_cleaned
GROUP BY Store_ID
ORDER BY Total_Revenue DESC;

SELECT
	Store_ID,
    SUM(Net_Sales_Amount)
    - SUM(Cost_of_Goods_Sold)
    - SUM(Return_Amount)
    + SUM(COGS_Returned) AS
Adjusted_Gross_Profit
FROM sales_transactions_cleaned
GROUP BY Store_ID
ORDER BY Adjusted_Gross_Profit DESC;

SELECT
	SUM(Actual_Expense) AS Total_Operating_Expenses
FROM operating_expenses_cleaned;

SELECT
	Expense_Category,
    SUM(Actual_Expense) AS Total_Actual_Expense
FROM operating_expenses_cleaned
GROUP BY Expense_Category
ORDER BY Total_Actual_Expense DESC;

SELECT
	Payment_Status,
    COUNT(*) AS Number_of_Expenses
FROM operating_expenses_cleaned
GROUP BY Payment_Status;

SELECT
    SUM(Actual_Expense) AS Total_Overdue_Expenses
FROM operating_expenses_cleaned
WHERE Payment_Status = 'Overdue';

SELECT
    SUM(Budgeted_Revenue) AS Total_Budgeted_Revenue
FROM monthly_budgets_cleaned;

SELECT
    SUM(Budgeted_Cost_of_Goods_Sold) AS Total_Budgeted_COGS
FROM monthly_budgets_cleaned;

SELECT
	Store_ID,
    SUM(Budgeted_Operating_Profit) AS 
Total_Budgeted_Operating_Profit
FROM monthly_budgets_cleaned
GROUP BY Store_ID
ORDER BY Total_Budgeted_Operating_Profit
DESC;
