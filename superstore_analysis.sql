Create DATABASE SuperSrore;
USE SuperStore;
  CREATE TABLE Superstore_data (
    OrderID VARCHAR(50),
    OrderDate VARCHAR(50),      
    ShipDate VARCHAR(50),       
    ShipMode VARCHAR(50),
    CustomerID VARCHAR(50),
    CustomerName VARCHAR(255),
    Segment VARCHAR(50),
    Country VARCHAR(100),
    City VARCHAR(100),
    Region VARCHAR(50),
    ProductID VARCHAR(50),
    Category VARCHAR(50),
    SubCategory VARCHAR(50),
    ProductName VARCHAR(255),
    Sales DECIMAL(12,2),
    Quantity INT,
    Discount DECIMAL(5,2),
    Profit DECIMAL(12,2)
);

-- Verifying the Data Loaded:
-- Count Number of Rows
 SELECT COUNT(*) AS row_count FROM Superstore_data;
-- Check the first 10 rows 
SELECT * FROM Superstore_data LIMIT 10;
-- Check the last 10 rows
SELECT * FROM Superstore_data 
ORDER BY 'Row ID' DESC 
LIMIT 10;

SELECT 
    MIN(OrderDate) AS Earliest_Date,
    MAX(OrderDate) AS Latest_Date
FROM superstore_data;
DESCRIBE superstore_data;

SELECT 
    MIN(STR_TO_DATE(OrderDate, '%c/%e/%Y')) AS Earliest_Date,
    MAX(STR_TO_DATE(OrderDate, '%c/%e/%Y')) AS Latest_Date
FROM superstore_data;



ALTER TABLE superstore_data 
MODIFY COLUMN OrderDate DATE;

-- total sales, total profit, and number of orders for each year.
SELECT 
    YEAR(OrderDate) AS Year,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    COUNT(*) AS Order_Count
FROM superstore_data
GROUP BY YEAR(OrderDate)
ORDER BY Year;



-- Top 5 categories by sales
SELECT Category, ROUND(SUM(Sales), 2) AS Total_Sales
FROM superstore_data
GROUP BY Category
ORDER BY Total_Sales DESC
LIMIT 5;

-- Sales by region
SELECT Region, ROUND(SUM(Sales), 2) AS Total_Sales
FROM superstore_data
GROUP BY Region
ORDER BY Total_Sales DESC;

-- Monthly Breakdown
SELECT 
    YEAR(OrderDate) AS Year,
    MONTH(OrderDate) AS Month,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM superstore_data
GROUP BY YEAR(OrderDate), MONTH(OrderDate)
ORDER BY Year, Month;

-- Best/worst performing categories by year
SELECT 
    YEAR(OrderDate) AS Year,
    Category,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM superstore_data
GROUP BY YEAR(OrderDate), Category
ORDER BY Year, Total_Sales DESC;

-- Profit Margin By Year
SELECT 
    YEAR(OrderDate) AS Year,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND(SUM(Profit)/SUM(Sales)*100, 2) AS Profit_Margin_Percent
FROM superstore_data
GROUP BY YEAR(OrderDate)
ORDER BY Year;
CREATE DATABASE SuperStore;
USE SuperStore;
  CREATE TABLE Superstore_data (
    OrderID VARCHAR(50),
    OrderDate VARCHAR(50),      
    ShipDate VARCHAR(50),       
    ShipMode VARCHAR(50),
    CustomerID VARCHAR(50),
    CustomerName VARCHAR(255),
    Segment VARCHAR(50),
    Country VARCHAR(100),
    City VARCHAR(100),
    Region VARCHAR(50),
    ProductID VARCHAR(50),
    Category VARCHAR(50),
    SubCategory VARCHAR(50),
    ProductName VARCHAR(255),
    Sales DECIMAL(12,2),
    Quantity INT,
    Discount DECIMAL(5,2),
    Profit DECIMAL(12,2)
);

-- Verifying the Data Loaded:
-- Count Number of Rows
 SELECT COUNT(*) AS row_count FROM Superstore_data;
-- Check the first 10 rows 
SELECT * FROM Superstore_data LIMIT 10;
-- Check the last 10 rows
SELECT * FROM Superstore_data 
ORDER BY 'Row ID' DESC 
LIMIT 10;

SELECT 
    MIN(OrderDate) AS Earliest_Date,
    MAX(OrderDate) AS Latest_Date
FROM superstore_data;
DESCRIBE superstore_data;

SELECT 
    MIN(STR_TO_DATE(OrderDate, '%c/%e/%Y')) AS Earliest_Date,
    MAX(STR_TO_DATE(OrderDate, '%c/%e/%Y')) AS Latest_Date
FROM superstore_data;



ALTER TABLE superstore_data 
MODIFY COLUMN OrderDate DATE;

-- total sales, total profit, and number of orders for each year.
SELECT 
    YEAR(OrderDate) AS Year,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    COUNT(*) AS Order_Count
FROM superstore_data
GROUP BY YEAR(OrderDate)
ORDER BY Year;



-- Top 5 categories by sales
SELECT Category, ROUND(SUM(Sales), 2) AS Total_Sales
FROM superstore_data
GROUP BY Category
ORDER BY Total_Sales DESC
LIMIT 5;

-- Sales by region
SELECT Region, ROUND(SUM(Sales), 2) AS Total_Sales
FROM superstore_data
GROUP BY Region
ORDER BY Total_Sales DESC;

-- Monthly Breakdown
SELECT 
    YEAR(OrderDate) AS Year,
    MONTH(OrderDate) AS Month,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM superstore_data
GROUP BY YEAR(OrderDate), MONTH(OrderDate)
ORDER BY Year, Month;

-- Best/worst performing categories by year
SELECT 
    YEAR(OrderDate) AS Year,
    Category,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM superstore_data
GROUP BY YEAR(OrderDate), Category
ORDER BY Year, Total_Sales DESC;

-- Profit Margin By Year
SELECT 
    YEAR(OrderDate) AS Year,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND(SUM(Profit)/SUM(Sales)*100, 2) AS Profit_Margin_Percent
FROM superstore_data
GROUP BY YEAR(OrderDate)
ORDER BY Year;
-- Create tables
CREATE TABLE customers (
    CustomerID VARCHAR(50) PRIMARY KEY,
    CustomerName VARCHAR(100),
    Segment VARCHAR(50),
    Region VARCHAR(50),
    Country VARCHAR(50),
    City VARCHAR(50)
);

CREATE TABLE orders (
    OrderID VARCHAR(50) PRIMARY KEY,
    CustomerID VARCHAR(50),
    Region VARCHAR(50),  
    OrderDate VARCHAR(20),
    ShipMode VARCHAR(50),
    Sales DECIMAL(10, 2),
    Quantity INT,
    Discount FLOAT,
    Profit DECIMAL(10, 2),
    FOREIGN KEY (CustomerID) REFERENCES customers(CustomerID)
);

-- Insert order data into customers (Group by CustomersID ensures 1 row per Customer)
INSERT INTO customers (CustomerID, CustomerName, Segment, Region, Country, City)
SELECT 
    CustomerID, 
    MAX(CustomerName),
    MAX(Segment),
    MAX(Region),
    MAX(Country),
    MAX(City)
FROM superstore_data
GROUP BY CustomerID;

-- 3. Insert data into orders (Group by OrderID ensures 1 row per order)
INSERT INTO orders (OrderID, CustomerID, Region, OrderDate, ShipMode, Sales, Quantity, Discount, Profit)
SELECT 
    OrderID,
    MAX(CustomerID),
    MAX(Region),      
    MAX(OrderDate),
    MAX(ShipMode),
    SUM(Sales),
    SUM(Quantity),
    AVG(Discount),
    SUM(Profit)
FROM superstore_data
GROUP BY OrderID;

-- Verify
SELECT 
    'customers' as Table_Name, 
    COUNT(*) as Row_Count 
FROM customers
UNION ALL
SELECT 'orders', COUNT(*) FROM orders;


-- Join order data with customer data to analyze how different customer segments are performing across regions

SELECT 
    o.Region,          -- the Region from the orders table
    c.Segment,         -- the Segment from the customers table
    COUNT(DISTINCT o.OrderID) AS Total_Orders,
    SUM(o.Quantity) AS Total_Items_Sold,
    SUM(o.Sales) AS Total_Sales,
    SUM(o.Profit) AS Total_Profit,
    ROUND((SUM(o.Profit) / NULLIF(SUM(o.Sales), 0)) * 100, 2) AS Profit_Margin_Pct
FROM 
    orders o
JOIN 
    customers c ON o.CustomerID = c.CustomerID
GROUP BY 
    o.Region, 
    c.Segment
ORDER BY 
    o.Region ASC, 
    Total_Sales DESC;




-- Find the total sales per month over the past two years.
SELECT 
    DATE_FORMAT(OrderDate, '%Y-%m') AS Month,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM superstore_data
WHERE OrderDate >= '2016-01-01'
GROUP BY DATE_FORMAT(OrderDate, '%Y-%m')
ORDER BY Month;

-- Identify the season with the highest sales and profits
SELECT 
    CASE 
        WHEN MONTH(OrderDate) IN (12, 1, 2) THEN 'Winter'
        WHEN MONTH(OrderDate) IN (3, 4, 5) THEN 'Spring'
        WHEN MONTH(OrderDate) IN (6, 7, 8) THEN 'Summer'
        WHEN MONTH(OrderDate) IN (9, 10, 11) THEN 'Fall'
    END AS Season,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM superstore_data
GROUP BY Season
ORDER BY Total_Sales DESC;

-- Determine if there is a trend of higher sales during certain months (e.g., holiday periods)
SELECT 
    MONTH(OrderDate) AS Month,
    MONTHNAME(OrderDate) AS Month_Name,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM superstore_data
GROUP BY MONTH(OrderDate), MONTHNAME(OrderDate)
ORDER BY Total_Sales DESC;

Use SuperStore;
-- Create a query to find the relationship between product discount and sales (Do higher discounts result in higher sales?)
SELECT 
    ROUND(Discount * 100, 0) AS Discount_Percentage,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM superstore_data
GROUP BY ROUND(Discount * 100, 0)
ORDER BY Discount_Percentage;

-- Analyze sales performance for products with and without discounts
SELECT 
    CASE 
        WHEN Discount = 0 THEN 'No Discount'
        ELSE 'With Discount'
    END AS Discount_Status,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(AVG(Sales), 2) AS Avg_Sales_Per_Order,
    COUNT(*) AS Order_Count
FROM superstore_data
GROUP BY Discount_Status;

-- Calculate the mean, median, and standard deviation of sales for each region
SELECT 
    s.Region,
    s.Total_Orders,
    s.Mean_Sales,
    m.Median_Sales,
    s.StdDev_Sales,
    s.Min_Sales,
    s.Max_Sales
FROM (
    SELECT 
        Region,
        COUNT(*) AS Total_Orders,
        ROUND(AVG(Sales), 2) AS Mean_Sales,
        ROUND(STDDEV(Sales), 2) AS StdDev_Sales,
        ROUND(MIN(Sales), 2) AS Min_Sales,
        ROUND(MAX(Sales), 2) AS Max_Sales
    FROM orders
    GROUP BY Region
) s
JOIN (
    SELECT Region, AVG(Sales) AS Median_Sales
    FROM (
        SELECT 
            Region,
            Sales,
            ROW_NUMBER() OVER (PARTITION BY Region ORDER BY Sales) AS rn,
            COUNT(*) OVER (PARTITION BY Region) AS cnt
        FROM orders
    ) t
    WHERE rn IN (FLOOR((cnt + 1) / 2), CEIL((cnt + 1) / 2))
    GROUP BY Region
) m ON s.Region = m.Region
ORDER BY Mean_Sales DESC;



-- PROFIT DISTRIBUTION ACROSS REGIONS
-- SUMMARY STATS BY REGION
SELECT 
    region,
    COUNT(*) AS orders,
    SUM(profit) AS total_profit,
    AVG(profit) AS mean_profit,       
    MIN(profit) AS min_profit,
    MAX(profit) AS max_profit,
    STDDEV(profit) AS stddev
FROM orders
GROUP BY region
ORDER BY total_profit DESC;

-- Pearson correlation using manual formula in MySQL
-- Formula: r = [n*sum(xy) - sum(x)*sum(y)] / sqrt([n*sum(x²) - sum(x)²] * [n*sum(y²) - sum(y)²])

-- Sales vs Quantity
SELECT 
    ROUND(
        (COUNT(*) * SUM(Sales * Quantity) - SUM(Sales) * SUM(Quantity)) / 
        SQRT((COUNT(*) * SUM(Sales * Sales) - SUM(Sales) * SUM(Sales)) * 
             (COUNT(*) * SUM(Quantity * Quantity) - SUM(Quantity) * SUM(Quantity)))
    , 4) AS sales_quantity_corr
FROM superstore_data;

-- Sales vs Discount
SELECT 
    ROUND(
        (COUNT(*) * SUM(Sales * Discount) - SUM(Sales) * SUM(Discount)) / 
        SQRT((COUNT(*) * SUM(Sales * Sales) - SUM(Sales) * SUM(Sales)) * 
             (COUNT(*) * SUM(Discount * Discount) - SUM(Discount) * SUM(Discount)))
    , 4) AS sales_discount_corr
FROM superstore_data;

 -- Quantity vs Discount
SELECT 
    ROUND(
        (COUNT(*) * SUM(Quantity * Discount) - SUM(Quantity) * SUM(Discount)) / 
        SQRT((COUNT(*) * SUM(Quantity * Quantity) - SUM(Quantity) * SUM(Quantity)) * 
             (COUNT(*) * SUM(Discount * Discount) - SUM(Discount) * SUM(Discount)))
    , 4) AS quantity_discount_corr
FROM superstore_data;




-- USE SuperStore;
-- Sales vs Profit correlation
SELECT 
    ROUND(
        (COUNT(*) * SUM(Sales * Profit) - SUM(Sales) * SUM(Profit)) / 
        SQRT((COUNT(*) * SUM(Sales * Sales) - SUM(Sales) * SUM(Sales)) * 
             (COUNT(*) * SUM(Profit * Profit) - SUM(Profit) * SUM(Profit)))
    , 4) AS sales_profit_corr
FROM superstore_data;


-- Build a simple linear regression model to predict sales based on discount percentages and quantity sold
-- Simple linear regression for both predictors separately
SELECT 
    'Sales vs Quantity' AS model,
    ROUND((COUNT(*) * SUM(Sales * Quantity) - SUM(Sales) * SUM(Quantity)) / 
          (COUNT(*) * SUM(Quantity * Quantity) - SUM(Quantity) * SUM(Quantity)), 4) AS slope,
    ROUND(AVG(Sales) - 
          ((COUNT(*) * SUM(Sales * Quantity) - SUM(Sales) * SUM(Quantity)) / 
           (COUNT(*) * SUM(Quantity * Quantity) - SUM(Quantity) * SUM(Quantity))) * AVG(Quantity), 4) AS intercept,
    ROUND((COUNT(*) * SUM(Sales * Quantity) - SUM(Sales) * SUM(Quantity)) / 
          SQRT((COUNT(*) * SUM(Sales * Sales) - SUM(Sales) * SUM(Sales)) * 
               (COUNT(*) * SUM(Quantity * Quantity) - SUM(Quantity) * SUM(Quantity))), 4) AS r_correlation,
    ROUND(POWER((COUNT(*) * SUM(Sales * Quantity) - SUM(Sales) * SUM(Quantity)) / 
                SQRT((COUNT(*) * SUM(Sales * Sales) - SUM(Sales) * SUM(Sales)) * 
                     (COUNT(*) * SUM(Quantity * Quantity) - SUM(Quantity) * SUM(Quantity))), 2), 4) AS r_squared
FROM superstore_data

UNION ALL

SELECT 
    'Sales vs Discount',
    ROUND((COUNT(*) * SUM(Sales * Discount) - SUM(Sales) * SUM(Discount)) / 
          (COUNT(*) * SUM(Discount * Discount) - SUM(Discount) * SUM(Discount)), 4),
    ROUND(AVG(Sales) - 
          ((COUNT(*) * SUM(Sales * Discount) - SUM(Sales) * SUM(Discount)) / 
           (COUNT(*) * SUM(Discount * Discount) - SUM(Discount) * SUM(Discount))) * AVG(Discount), 4),
    ROUND((COUNT(*) * SUM(Sales * Discount) - SUM(Sales) * SUM(Discount)) / 
          SQRT((COUNT(*) * SUM(Sales * Sales) - SUM(Sales) * SUM(Sales)) * 
               (COUNT(*) * SUM(Discount * Discount) - SUM(Discount) * SUM(Discount))), 4),
    ROUND(POWER((COUNT(*) * SUM(Sales * Discount) - SUM(Sales) * SUM(Discount)) / 
                SQRT((COUNT(*) * SUM(Sales * Sales) - SUM(Sales) * SUM(Sales)) * 
                     (COUNT(*) * SUM(Discount * Discount) - SUM(Discount) * SUM(Discount))), 2), 4)
FROM superstore_data;

-- Overall KPIs: Total Sales, Total Profit, Profit Margin
SELECT 
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(SUM(Profit) / SUM(Sales) * 100, 2) AS profit_margin_percent,
    COUNT(DISTINCT OrderID) AS total_orders,
    COUNT(DISTINCT CustomerID) AS total_customers
FROM superstore_data;

-- Sales and Profit by Region
SELECT 
    Region,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(SUM(Profit) / SUM(Sales) * 100, 2) AS profit_margin_percent,
    COUNT(*) AS order_count
FROM superstore_data
GROUP BY Region
ORDER BY total_sales DESC;

-- Profit by Product Category
SELECT 
    Category,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(SUM(Profit) / SUM(Sales) * 100, 2) AS profit_margin_percent,
    COUNT(*) AS order_count
FROM superstore_data
GROUP BY Category
ORDER BY total_profit DESC;

USE SuperStore;

-- Sales and Profit by Customer Segment
SELECT 
    Segment,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(SUM(Profit) / SUM(Sales) * 100, 2) AS profit_margin_percent,
    COUNT(DISTINCT CustomerID) AS unique_customers,
    COUNT(*) AS order_count
FROM superstore_data
GROUP BY Segment
ORDER BY total_sales DESC;

-- Annual Sales and Profit Trends
SELECT 
    YEAR(OrderDate) AS Year,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND(SUM(Profit) / SUM(Sales) * 100, 2) AS Profit_Margin_Percent,
    COUNT(*) AS Order_Count
FROM superstore_data
GROUP BY YEAR(OrderDate)
ORDER BY Year;

-- Top-Performing Regions
SELECT 
    Region,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND(SUM(Profit) / SUM(Sales) * 100, 2) AS Profit_Margin_Percent,
    COUNT(*) AS Order_Count
FROM superstore_data
GROUP BY Region
ORDER BY Total_Sales DESC;

-- Test if there is a significant difference in sales between two regions 
-- WELCH'S T-TEST: East vs West (TWO-TAILED)
-- H₀: μ_east = μ_west
-- H₁: μ_east ≠ μ_west
-- α = 0.05, critical t = 1.96
WITH stats AS (
    SELECT
        AVG(CASE WHEN Region = 'West' THEN Sales END) AS mean_west,
        VAR_SAMP(CASE WHEN Region = 'West' THEN Sales END) AS var_west,
        COUNT(CASE WHEN Region = 'West' THEN 1 END) AS n_west,
        
        AVG(CASE WHEN Region = 'East' THEN Sales END) AS mean_east,
        VAR_SAMP(CASE WHEN Region = 'East' THEN Sales END) AS var_east,
        COUNT(CASE WHEN Region = 'East' THEN 1 END) AS n_east
    FROM superstore_data
)
SELECT
    ROUND(mean_east, 2) AS mean_east,
    ROUND(mean_west, 2) AS mean_west,
    ROUND(mean_east - mean_west, 2) AS mean_diff,
    ROUND(ABS(mean_east - mean_west) / SQRT((var_west/n_west) + (var_east/n_east)), 4) AS t_stat,
    
    CASE 
        WHEN ABS((mean_east - mean_west) / SQRT((var_west/n_west) + (var_east/n_east))) > 1.96 
        THEN 'YES - Significant difference (Reject H₀)'
        ELSE 'NO - Not significant (Fail to reject H₀)'
    END AS result

FROM stats;

USE SuperStore;
-- Test if discounted products yield significantly higher sales than non-discounted products.
WITH stats AS (
    SELECT
        AVG(CASE WHEN Discount = 0 THEN Sales END) AS mean_no,
        VAR_SAMP(CASE WHEN Discount = 0 THEN Sales END) AS var_no,
        COUNT(CASE WHEN Discount = 0 THEN 1 END) AS n_no,
        
        AVG(CASE WHEN Discount > 0 THEN Sales END) AS mean_yes,
        VAR_SAMP(CASE WHEN Discount > 0 THEN Sales END) AS var_yes,
        COUNT(CASE WHEN Discount > 0 THEN 1 END) AS n_yes
    FROM superstore_data
)
SELECT
    ROUND(mean_yes - mean_no, 2) AS mean_diff,
    ROUND((mean_yes - mean_no) / SQRT((var_no/n_no) + (var_yes/n_yes)), 4) AS t_stat,
    
    -- Simple conclusion: t > 1.645?
    CASE 
        WHEN (mean_yes - mean_no) / SQRT((var_no/n_no) + (var_yes/n_yes)) > 1.645 
        THEN 'YES - Significant'
        ELSE 'NO - Not significant'
    END AS result

FROM stats;

