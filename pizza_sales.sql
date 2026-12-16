
USE pizza_sales;
CREATE TABLE pizza_sales (
    pizza_id INT,
    order_id INT,
    pizza_name VARCHAR(100),
    pizza_category VARCHAR(50),
    pizza_size VARCHAR(20),
    quantity INT,
    order_date DATE,
    order_time TIME,
    unit_price DECIMAL(10,2),
    total_price DECIMAL(10,2)
);
DESCRIBE pizza_sales;
ALTER TABLE pizza_sales CHANGE COLUMN pizza_name pizza_name_id VARCHAR(100);
SELECT COUNT(*) FROM pizza_sales;
SELECT * FROM pizza_sales LIMIT 10;
SELECT SUM(total_price)AS Total_Revenue FROM pizza_sales;
SELECT COUNT(DISTINCT order_id)AS Total_Orders FROM pizza_sales;
SELECT ROUND(SUM(total_price) / COUNT(DISTINCT order_id), 2) AS Average_Order_Value
FROM pizza_sales;
SELECT pizza_name_id, MAX(unit_price) AS Highest_Price
FROM pizza_sales
GROUP BY pizza_name_id
ORDER BY Highest_Price DESC
LIMIT 1;
SELECT pizza_size, SUM(quantity) AS Total_Quantity
FROM pizza_sales
GROUP BY pizza_size
ORDER BY Total_Quantity DESC;
USE pizza_sales;
SELECT
    pizza_name_id,
    SUM(quantity) AS Total_Sold
FROM pizza_sales
GROUP BY pizza_name_id
ORDER BY Total_Sold DESC
LIMIT 5;
SELECT
    HOUR(order_time) AS Order_Hour,
    COUNT(DISTINCT order_id) AS Total_Orders
FROM pizza_sales
GROUP BY Order_Hour
ORDER BY Total_Orders DESC;
SELECT
    pizza_category,
    SUM(total_price) AS Total_Revenue
FROM pizza_sales
GROUP BY pizza_category
ORDER BY Total_Revenue DESC;
SELECT
    pizza_category,
    ROUND(
        SUM(total_price) * 100 /
        (SELECT SUM(total_price) FROM pizza_sales), 2
    ) AS Revenue_Percentage
FROM pizza_sales
GROUP BY pizza_category
ORDER BY Revenue_Percentage DESC;
SELECT
    order_date,
    SUM(total_price) AS Daily_Revenue,
    SUM(SUM(total_price)) OVER (
        ORDER BY order_date
    ) AS Cumulative_Revenue
FROM pizza_sales
GROUP BY order_date
ORDER BY order_date;
SELECT
    pizza_category,
    SUM(total_price) AS Total_Revenue,
    RANK() OVER (
        ORDER BY SUM(total_price) DESC
    ) AS Revenue_Rank
FROM pizza_sales
GROUP BY pizza_category;
SELECT
    pizza_category,
    SUM(quantity) AS Total_Quantity_Sold
FROM pizza_sales
GROUP BY pizza_category
ORDER BY Total_Quantity_Sold DESC;
SELECT
    pizza_name_id,
    SUM(total_price) AS Total_Revenue
FROM pizza_sales
GROUP BY pizza_name_id
ORDER BY Total_Revenue DESC
LIMIT 5;