SELECT COUNT(*) FROM sales_data;

--adding new column profit_percentage

ALTER TABLE sales_data
ADD COLUMN "Profit_Percentage" NUMERIC(10,2);

UPDATE sales_data
    SET "Profit_Percentage" = ROUND((("Profit") * 100.0 / NULLIF("Sales", 0)), 2
);


--Which Region Generates the Highest Revenue?

SELECT "Region",
    SUM("Sales") AS Total_Sales,
    SUM("Profit") AS Total_Profit
FROM sales_data
GROUP BY "Region"
ORDER BY Total_Sales DESC;

--Which Products Are the Most Profitable?

SELECT "Product",
    SUM("Sales") AS Total_Sales,
    SUM("Profit") AS Total_Profit,
    ROUND(AVG("Profit_Percentage"),2) AS Avg_Profit_Margin
FROM sales_data
GROUP BY "Product"
ORDER BY Total_Profit DESC;

--Who Are the Top 5 Customers by Sales?

SELECT "Customer",
    COUNT(*) AS Total_Orders,
    SUM("Sales") AS Total_Sales,
    SUM("Profit") AS Total_Profit
FROM sales_data
GROUP BY "Customer"
ORDER BY Total_Sales DESC
LIMIT 5;

--What Is the Monthly Sales and Profit Trend?

SELECT "Year", "Month",
    SUM("Sales") AS Total_Sales,
    SUM("Profit") AS Total_Profit
FROM sales_data
GROUP BY "Year", "Month"
ORDER BY "Year", "Month";

--Which Region Has the Highest Profit Margin?

SELECT "Region",
    CONCAT(ROUND(SUM("Profit") * 100.0 / SUM("Sales"), 2), '%') AS Profit_Margin
FROM sales_data
GROUP BY "Region"
ORDER BY Profit_Margin DESC;

--Rank Customers Based on Total Sales

SELECT "Customer",
    SUM("Sales") AS Total_Sales,
    RANK() OVER (ORDER BY SUM("Sales") DESC) AS Customer_Rank
FROM sales_data
GROUP BY "Customer";