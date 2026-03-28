
select * from customer_data ;
SELECT * FROM customer_data LIMIT 10;

-- Total Revenue
SELECT SUM(purchase_amount_) AS total_revenue
FROM customer_data;
-- Average Purchase per Customer
SELECT AVG(purchase_amount_) AS avg_purchase
FROM customer_data;
-- Top Categories by Sales
SELECT category, SUM(purchase_amount_) AS total_sales
FROM customer_data
GROUP BY category
ORDER BY total_sales DESC;

-- Sales by Gender
SELECT gender, SUM(purchase_amount_) AS total_sales
FROM customer_data
GROUP BY gender;


-- Sales by Location
SELECT location, SUM(purchase_amount_) AS total_sales
FROM customer_data
GROUP BY location
ORDER BY total_sales DESC;

-- Subscription Impact
SELECT subscription_status, 
       COUNT(*) AS total_customers,
       AVG(purchase_amount_) AS avg_spending
FROM customer_data
GROUP BY subscription_status;

-- Payment Method Analysis
SELECT payment_method, COUNT(*) AS usage_count
FROM customer_data
GROUP BY payment_method
ORDER BY usage_count DESC;



-- CREATE VIEWS

CREATE VIEW sales_summary AS
SELECT 
    category,
    SUM(purchase_amount_) AS total_sales,
    AVG(purchase_amount_) AS avg_sales,
    COUNT(*) AS total_orders
FROM customer_data
GROUP BY category;



CREATE VIEW customer_insights AS
SELECT 
    gender,
    age,
    subscription_status,
    COUNT(*) AS total_customers,
    AVG(purchase_amount_) AS avg_spending
FROM customer_data
GROUP BY gender, age, subscription_status;

CREATE VIEW location_performance AS
SELECT 
    location,
    SUM(purchase_amount_) AS total_sales,
    COUNT(*) AS total_orders
FROM customer_data
GROUP BY location;

CREATE VIEW customer_behavior AS
SELECT 
    customer_id,
    previous_purchases,
    frequency_of_purchases,
    purchase_amount_,
    CASE 
        WHEN purchase_amount_ > 80 THEN 'High Spender'
        WHEN purchase_amount_ BETWEEN 40 AND 80 THEN 'Medium Spender'
        ELSE 'Low Spender'
    END AS spending_category
FROM customer_data;



