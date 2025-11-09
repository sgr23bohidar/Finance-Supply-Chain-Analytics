CREATE DATABASE SupplyChainFinanceManagement

USE SupplyChainFinanceManagement

CREATE TABLE dim_customer (
    customer_code INT PRIMARY KEY,
    customer VARCHAR(150),
    platform VARCHAR(45),
    channel VARCHAR(45),
    market VARCHAR(45),
    sub_zone VARCHAR(45),
    region VARCHAR(45)
);

CREATE TABLE dim_product (
    product_code VARCHAR(45) PRIMARY KEY,
    division VARCHAR(45),
    segment VARCHAR(45),
    category VARCHAR(45),
    product VARCHAR(200),
    variant VARCHAR(45)
);

CREATE TABLE fact_sales_monthly (
    date DATE,
    product_code VARCHAR(45),
    customer_code INT,
    sold_quantity INT,
    fact_dim_customer_customer_code INT,
    fact_post_invoice_deductions_customer_code INT,
    fact_post_invoice_deductions_product_code VARCHAR(45),
    fact_post_invoice_deductions_date DATE,
    fact_pre_invoice_deductions_customer_code INT,
    fact_pre_invoice_deductions_fiscal_year INT,
    FOREIGN KEY (product_code) REFERENCES dim_product(product_code),
    FOREIGN KEY (customer_code) REFERENCES dim_customer(customer_code),
    FOREIGN KEY (fact_dim_customer_customer_code) REFERENCES dim_customer(customer_code),
    FOREIGN KEY (fact_post_invoice_deductions_customer_code, fact_post_invoice_deductions_product_code, fact_post_invoice_deductions_date)
        REFERENCES fact_post_invoice_deductions(customer_code, product_code, date),
    FOREIGN KEY (fact_pre_invoice_deductions_customer_code, fact_pre_invoice_deductions_fiscal_year)
        REFERENCES fact_pre_invoice_deductions(customer_code, fiscal_year)
);

CREATE TABLE fact_pre_invoice_deductions (
    customer_code INT,
    fiscal_year INT,
    pre_invoice_discount_pct DECIMAL(5,4),
    PRIMARY KEY (customer_code, fiscal_year),
    FOREIGN KEY (customer_code) REFERENCES dim_customer(customer_code)
);



CREATE TABLE fact_post_invoice_deductions (
    customer_code INT,
    product_code VARCHAR(45),
    date DATE,
    discounts_pct DECIMAL(5,4),
    other_deductions_pct DECIMAL(5,4),
    PRIMARY KEY (customer_code, product_code, date),
    FOREIGN KEY (customer_code) REFERENCES dim_customer(customer_code),
    FOREIGN KEY (product_code) REFERENCES dim_product(product_code)
);



CREATE TABLE fact_forecast_monthly (
    date DATE,
    fiscal_year INT,
    product_code VARCHAR(45),
    customer_code INT,
    forecast_quantity INT,
    dim_customer_customer_code INT,
    dim_product_product_code VARCHAR(45),
    FOREIGN KEY (product_code) REFERENCES dim_product(product_code),
    FOREIGN KEY (customer_code) REFERENCES dim_customer(customer_code),
    FOREIGN KEY (dim_customer_customer_code) REFERENCES dim_customer(customer_code),
    FOREIGN KEY (dim_product_product_code) REFERENCES dim_product(product_code)
);


CREATE TABLE fact_manufacturing_cost (
    product_code VARCHAR(45),
    cost_year INT,
    manufacturing_cost DECIMAL(15,4),
    dim_product_product_code VARCHAR(45),
    FOREIGN KEY (product_code) REFERENCES dim_product(product_code),
    FOREIGN KEY (dim_product_product_code) REFERENCES dim_product(product_code)
);

CREATE TABLE fact_freight_cost (
    market VARCHAR(45),
    fiscal_year INT,
    freight_pct DECIMAL(5,4),
    other_cost_pct DECIMAL(5,4)
);

CREATE TABLE fact_gross_price (
    product_code VARCHAR(45),
    fiscal_year INT,
    gross_price DECIMAL(15,4),
    dim_product_product_code VARCHAR(45),
    FOREIGN KEY (product_code) REFERENCES dim_product(product_code),
    FOREIGN KEY (dim_product_product_code) REFERENCES dim_product(product_code)
);

-----------------------INSERT DATA INTO THE TABLE--------------------------------

INSERT INTO dim_customer (customer_code, customer, platform, channel, market, sub_zone, region)
VALUES
(70020104, 'Atliq e Store', 'E-Commerce', 'Direct', 'Austria', 'NE', 'EU'),
(70021096, 'Atliq e Store', 'E-Commerce', 'Direct', 'United Kingdom', 'NE', 'EU'),
(70022084, 'Atliq Exclusive', 'Brick & Mortar', 'Direct', 'USA', 'NA', 'NA'),
(70022085, 'Atliq e Store', 'E-Commerce', 'Direct', 'USA', 'NA', 'NA'),
(70023031, 'Atliq Exclusive', 'Brick & Mortar', 'Direct', 'Canada', 'NA', 'NA'),
(70023032, 'Atliq e Store', 'E-Commerce', 'Direct', 'Canada', 'NA', 'NA'),
(70022060, 'Atliq e Store', 'E-Commerce', 'Direct', 'Mexico', 'LATAM', 'LATAM'),
(70022078, 'Atliq e Store', 'E-Commerce', 'Direct', 'Brazil', 'LATAM', 'LATAM'),
(80001019, 'Neptune', 'Brick & Mortar', 'Distributor', 'China', 'ROA', 'APAC'),
(80006154, 'Synthetic', 'Brick & Mortar', 'Distributor', 'Philiphines', 'ROA', 'APAC'),
(80006155, 'Novus', 'Brick & Mortar', 'Distributor', 'Philiphines', 'ROA', 'APAC');

SELECT * FROM dim_customer

INSERT INTO dim_customer (customer_code, customer, platform, channel, market, sub_zone, region)
VALUES
(70002017, 'Missing Cust', 'E-Commerce', 'Direct', 'Unknown', 'Unknown', 'Unknown'),
(70002018, 'Missing Cust', 'E-Commerce', 'Direct', 'Unknown', 'Unknown', 'Unknown'),
(70003181, 'Missing Cust', 'E-Commerce', 'Direct', 'Unknown', 'Unknown', 'Unknown')

INSERT INTO dim_customer (customer_code, customer, platform, channel, market, sub_zone, region)
VALUES
(70003182, 'Customer D', 'B2C', 'Offline', 'UK', 'South', 'Europe'),
(70006157, 'Customer E', 'B2B', 'Online', 'India', 'West', 'Asia'),
(70006158, 'Customer F', 'B2C', 'Offline', 'India', 'North', 'Asia'),
(70007198, 'Customer G', 'B2B', 'Online', 'Germany', 'East', 'Europe'),
(70007199, 'Customer H', 'B2C', 'Offline', 'Germany', 'West', 'Europe'),
(70008169, 'Customer I', 'B2B', 'Online', 'France', 'South', 'Europe'),
(70008170, 'Customer J', 'B2C', 'Offline', 'France', 'North', 'Europe'),
(70011193, 'Customer K', 'B2B', 'Online', 'Brazil', 'South', 'South America');

INSERT INTO dim_customer (
    customer_code, customer, platform, channel, market, sub_zone, region
)
VALUES (
    70001234, 'Test Customer', 'Online', 'Retail', 'India', 'North', 'APAC'
);

INSERT INTO fact_freight_cost (market, fiscal_year, freight_pct, other_cost_pct)
VALUES
('Germany', 2020, 0.0226, 0.0060),
('Germany', 2021, 0.0226, 0.0060),
('Germany', 2022, 0.0226, 0.0060),
('India', 2018, 0.0244, 0.0026),
('India', 2019, 0.0219, 0.0057),
('India', 2020, 0.0309, 0.0029),
('India', 2021, 0.0309, 0.0029),
('India', 2022, 0.0309, 0.0029),
('Indonesia', 2018, 0.0190, 0.0042),
('Indonesia', 2019, 0.0187, 0.0052),
('Indonesia', 2020, 0.0195, 0.0023);


INSERT INTO fact_forecast_monthly (
    date, fiscal_year, product_code, customer_code, forecast_quantity
)
VALUES
('2017-09-01', 2018, 'A0118150101', 70002017, 18),
('2017-09-01', 2018, 'A0118150101', 70002018, 11),
('2017-09-01', 2018, 'A0118150101', 70003181, 9),
('2017-09-01', 2018, 'A0118150101', 70003182, 6),
('2017-09-01', 2018, 'A0118150101', 70006157, 5),
('2017-09-01', 2018, 'A0118150101', 70006158, 6),
('2017-09-01', 2018, 'A0118150101', 70007198, 4),
('2017-09-01', 2018, 'A0118150101', 70007199, 7),
('2017-09-01', 2018, 'A0118150101', 70008169, 7),
('2017-09-01', 2018, 'A0118150101', 70008170, 8),
('2017-09-01', 2018, 'A0118150101', 70011193, 5);

SELECT * FROM fact_forecast_monthly

INSERT INTO fact_gross_price (product_code, fiscal_year, gross_price)
VALUES
('A0118150101', 2018, 15.3952),
('A0118150101', 2019, 14.4392),
('A0118150101', 2020, 16.2323),
('A0118150101', 2021, 19.0573),
('A0118150102', 2018, 19.5875),
('A0118150102', 2019, 18.5595),
('A0118150102', 2020, 19.8577),
('A0118150102', 2021, 21.4565),
('A0118150103', 2018, 19.3630),
('A0118150103', 2019, 19.3442),
('A0118150103', 2020, 22.1317);

INSERT INTO fact_manufacturing_cost (product_code, cost_year, manufacturing_cost)
VALUES
('A0118150101', 2018, 4.6190),
('A0118150101', 2019, 4.2033),
('A0118150101', 2020, 5.0207),
('A0118150101', 2021, 5.5172),
('A0118150102', 2018, 5.6036),
('A0118150102', 2019, 5.3235),
('A0118150102', 2020, 5.7180),
('A0118150102', 2021, 6.2835),
('A0118150103', 2018, 5.9469),
('A0118150103', 2019, 5.5306),
('A0118150103', 2020, 6.3264);

INSERT INTO fact_post_invoice_deductions (
    customer_code, product_code, date, discounts_pct, other_deductions_pct
)
VALUES
(70002017, 'A0118150101', '2017-09-01', 0.2660, 0.0719),
(70002017, 'A0118150101', '2017-10-01', 0.3090, 0.0976),
(70002017, 'A0118150101', '2017-11-01', 0.3313, 0.0752),
(70002017, 'A0118150101', '2018-01-01', 0.2958, 0.0720),
(70002017, 'A0118150101', '2018-02-01', 0.3208, 0.0793),
(70002017, 'A0118150101', '2018-03-01', 0.2635, 0.1007),
(70002017, 'A0118150101', '2018-05-01', 0.2231, 0.0820),
(70002017, 'A0118150101', '2018-06-01', 0.3020, 0.0791),
(70002017, 'A0118150101', '2018-09-01', 0.3123, 0.0929),
(70002017, 'A0118150101', '2018-10-01', 0.1363, 0.1542);



INSERT INTO dim_product (
    product_code, division, segment, category, product, variant
)
VALUES
('A1919150403', 'P & A', 'Peripherals', 'MotherBoard', 'AQ MB Lito', 'Plus 2'),
('A1920150404', 'P & A', 'Peripherals', 'MotherBoard', 'AQ MB Lito', 'Premium'),
('A2020150501', 'P & A', 'Peripherals', 'MotherBoard', 'AQ MB Lito 2', 'Standard'),
('A2020150502', 'P & A', 'Peripherals', 'MotherBoard', 'AQ MB Lito 2', 'Plus 1'),
('A2021150503', 'P & A', 'Peripherals', 'MotherBoard', 'AQ MB Lito 2', 'Plus 2'),
('A2021150504', 'P & A', 'Peripherals', 'MotherBoard', 'AQ MB Lito 2', 'Premium'),
('A2118150101', 'P & A', 'Accessories', 'Mouse', 'AQ Master wired x1 Ms', 'Standard 1'),
('A2118150102', 'P & A', 'Accessories', 'Mouse', 'AQ Master wired x1 Ms', 'Standard 2'),
('A2118150103', 'P & A', 'Accessories', 'Mouse', 'AQ Master wired x1 Ms', 'Plus 1'),
('A2118150104', 'P & A', 'Accessories', 'Mouse', 'AQ Master wired x1 Ms', 'Plus 2'),
('A2118150105', 'P & A', 'Accessories', 'Mouse', 'AQ Master wired x1 Ms', 'Premium 1');

SELECT * FROM dim_product

INSERT INTO dim_product (product_code, division, segment, category, product, variant)
VALUES
('A0118150101', 'P & A', 'Accessories', 'Mouse', 'Sample Product', 'Standard'),
('A0118150102', 'P & A', 'Accessories', 'Mouse', 'Sample Product', 'Plus'),
('A0118150103', 'P & A', 'Accessories', 'Mouse', 'Sample Product', 'Premium');

INSERT INTO fact_pre_invoice_deductions (
    customer_code, fiscal_year, pre_invoice_discount_pct
)
VALUES
(70002017, 2018, 0.0824),
(70002017, 2019, 0.0777),
(70002017, 2020, 0.0735),
(70002017, 2021, 0.0703),
(70002017, 2022, 0.1057),
(70002018, 2018, 0.2956),
(70002018, 2019, 0.2577),
(70002018, 2020, 0.2255),
(70002018, 2021, 0.2061),
(70002018, 2022, 0.2931),
(70003181, 2018, 0.0536);

INSERT INTO fact_sales_monthly (
    date, product_code, customer_code, sold_quantity
)
VALUES
('2017-09-01', 'A0118150101', 70002017, 51),
('2017-09-01', 'A0118150101', 70002018, 77),
('2017-09-01', 'A0118150101', 70003181, 17),
('2017-09-01', 'A0118150101', 70003182, 6),
('2017-09-01', 'A0118150101', 70006157, 5),
('2017-09-01', 'A0118150101', 70006158, 7),
('2017-09-01', 'A0118150101', 70007198, 29),
('2017-09-01', 'A0118150101', 70007199, 34),
('2017-09-01', 'A0118150101', 70008169, 22),
('2017-09-01', 'A0118150101', 70008170, 5),
('2017-09-01', 'A0118150101', 70011193, 10);


---TASK-3---

--Q1) Assume calendar_date is '2023-07-15'. Apply the function to this date and explain what value it will return as the fiscal year.

SELECT 
    '2023-07-15' AS calendar_date,
    CASE 
        WHEN MONTH('2023-07-15') >= 4 THEN YEAR('2023-07-15')
        ELSE YEAR('2023-07-15') - 1
    END AS fiscal_year;


--Q2) Analyzing Gross Sales: Monthly Product Transactions Report Write a Query for making report on monthly product transactions, including details such as date, product code, product name, variant, sold quantity, gross price, and gross price total. The query should involves joining several tables and filtering results based on customer code and fiscal year.

SELECT 
    FSM.date,
	FSM.customer_code,
    FSM.product_code,
    DP.product AS product_name,
    DP.variant,
    FSM.sold_quantity,
    GP.gross_price,
    FSM.sold_quantity * gp.gross_price AS gross_price_total
FROM fact_sales_monthly AS FSM
JOIN dim_product AS DP
    ON FSM.product_code = DP.product_code
JOIN fact_gross_price AS GP
    ON FSM.product_code = GP.product_code 
WHERE FSM.customer_code = '70002017'  
  AND GP.fiscal_year = '2018'         
ORDER BY FSM.date, FSM.product_code;


SELECT * FROM fact_sales_monthly
SELECT * FROM fact_gross_price
SELECT * FROM dim_product

--TASK-4--

--Sales Trend Analysis:

--Query the fact_monthly_sales table to identify the monthly sales trend for each product. How do the sales volumes fluctuate over time?

SELECT 
    FORMAT(date, 'yyyy-MM') AS month,
    product_code,
    SUM(sold_quantity) AS total_sold_quantity
FROM fact_sales_monthly
GROUP BY FORMAT(date, 'yyyy-MM'), product_code
ORDER BY product_code, month;

--Product Performance Comparison:

--Compare the performance of products in terms of sales quantity and revenue generated. Which products are the top performers, and which ones need improvement?

SELECT 
FS.product_code,
DP.product,
DP.variant,
SUM(FS.sold_quantity) AS Toatl_Quantity_Sold,
AVG(FG.gross_price) AS Avg_Gross_Price,
SUM(Fs.sold_quantity * FG.gross_price) AS Total_Revenue
FROM fact_sales_monthly AS FS
JOIN dim_product AS DP
ON
FS.product_code = DP.product_code
JOIN fact_gross_price AS FG
ON
FG.product_code = FS.product_code
--AND YEAR(FS.date) = FG.fiscal_year
GROUP BY FS.product_code,DP.product,DP.variant
ORDER BY Total_Revenue DESC

--Market Expansion Opportunities:

--Analyze the fact_forecast_monthly table to identify potential market expansion opportunities. Which markets show the highest forecasted demand growth?

WITH MonthlyGrowth AS (
    SELECT 
        customer_code,
        FORMAT(date, 'yyyy-MM') AS month,
        SUM(forecast_quantity) AS monthly_forecast
    FROM fact_forecast_monthly
    GROUP BY customer_code, FORMAT(date, 'yyyy-MM')
),
CustomerGrowthTrend AS (
    SELECT 
        customer_code,
        MIN(monthly_forecast) AS min_forecast,
        MAX(monthly_forecast) AS max_forecast,
        MAX(monthly_forecast) - MIN(monthly_forecast) AS net_growth
    FROM MonthlyGrowth
    GROUP BY customer_code
)
SELECT 
    customer_code,
    min_forecast,
    max_forecast,
    net_growth
FROM CustomerGrowthTrend
ORDER BY net_growth DESC;

--Cost Analysis:
--Calculate the total manufacturing cost for each product and compare it with the gross price to determine profitability. Which products have the highest profit margins?

WITH GrossPrice AS (
    SELECT 
        product_code,
        AVG(gross_price) AS avg_gross_price
    FROM fact_gross_price
    GROUP BY product_code
),
ManufacturingCost AS (
    SELECT 
        product_code,
        AVG(manufacturing_cost) AS avg_cost_per_unit
    FROM fact_manufacturing_cost
    GROUP BY product_code
)
SELECT 
    gp.product_code,
    dp.variant,
    gp.avg_gross_price,
    mc.avg_cost_per_unit,
    (gp.avg_gross_price - mc.avg_cost_per_unit) AS unit_profit,
    ROUND(
        ((gp.avg_gross_price - mc.avg_cost_per_unit) / NULLIF(gp.avg_gross_price, 0)) * 100, 2
    ) AS profit_margin_pct
FROM GrossPrice gp
JOIN ManufacturingCost mc ON gp.product_code = mc.product_code
JOIN dim_product dp ON gp.product_code = dp.product_code
ORDER BY profit_margin_pct DESC;

--Discount Impact Analysis:

--Assess the impact of pre-invoice discounts on sales revenue.How do varying discount levels affect overall revenue and customer retention?
--Revenue Impact by Discount Level
WITH SalesWithDiscounts AS (
    SELECT
        fs.customer_code,
        fs.product_code,
        YEAR(fs.date) AS fiscal_year,
        fs.sold_quantity,
        gp.gross_price,
        pid.pre_invoice_discount_pct,
        -- Calculating gross and net revenue
        (fs.sold_quantity * gp.gross_price) AS gross_revenue,
        (fs.sold_quantity * gp.gross_price * (1 - pid.pre_invoice_discount_pct)) AS net_revenue
    FROM fact_sales_monthly fs
    JOIN fact_gross_price gp 
        ON fs.product_code = gp.product_code 
		--AND YEAR(fs.date) = gp.fiscal_year
    JOIN fact_pre_invoice_deductions pid 
        ON fs.customer_code = pid.customer_code 
		--AND YEAR(fs.date) = pid.fiscal_year
)

SELECT 
    pre_invoice_discount_pct,
    COUNT(*) AS total_transactions,
    SUM(sold_quantity) AS total_units_sold,
    SUM(gross_revenue) AS total_gross_revenue,
    SUM(net_revenue) AS total_net_revenue,
    SUM(gross_revenue - net_revenue) AS total_discount_impact,
    ROUND(AVG(gross_revenue - net_revenue), 2) AS avg_discount_per_txn
FROM SalesWithDiscounts
GROUP BY pre_invoice_discount_pct
ORDER BY pre_invoice_discount_pct;

--Customer Retention vs Discount

WITH CustomerActivity AS (
    SELECT DISTINCT
        fs.customer_code,
        YEAR(fs.date) AS fiscal_year,
        MONTH(fs.date) AS sale_month
    FROM fact_sales_monthly fs
),

DiscountTier AS (
    SELECT 
        customer_code,
        fiscal_year,
        pre_invoice_discount_pct
    FROM fact_pre_invoice_deductions
),

ActivityWithDiscount AS (
    SELECT 
        ca.customer_code,
        dt.pre_invoice_discount_pct,
        COUNT(DISTINCT CONCAT(ca.fiscal_year, '-', ca.sale_month)) AS months_active
    FROM CustomerActivity ca
    JOIN DiscountTier dt 
        ON ca.customer_code = dt.customer_code 
		--AND ca.fiscal_year = dt.fiscal_year
    GROUP BY ca.customer_code, dt.pre_invoice_discount_pct
)

SELECT 
    pre_invoice_discount_pct,
    COUNT(customer_code) AS customers,
    AVG(months_active) AS avg_active_months
FROM ActivityWithDiscount
GROUP BY pre_invoice_discount_pct
ORDER BY pre_invoice_discount_pct;

---Market-specific Freight Costs:
--Determine the average freight costs for different markets over the years. Are there any noticeable trends or outliers in freight expenses?

SELECT
    market,
    fiscal_year,
    AVG(freight_pct) AS avg_freight_pct,
    AVG(other_cost_pct) AS avg_other_cost_pct
FROM fact_freight_cost
GROUP BY market, fiscal_year
ORDER BY market, fiscal_year;

--Seasonal Sales Patterns:
--Explore the fact_monthly_sales table to identify seasonal sales patterns. How do sales volumes vary throughout the year, and are there any recurring trends?

SELECT 
    DATENAME(MONTH, date) AS month_name,
    MONTH(date) AS month_number,
    SUM(sold_quantity) AS total_sales_volume
FROM fact_sales_monthly
GROUP BY DATENAME(MONTH, date), MONTH(date)
ORDER BY month_number;

--Customer Loyalty Analysis:
--Analyze customer purchase frequency and retention rates over time. Which customers exhibit the highest levels of loyalty, and how can their behavior be leveraged for targeted marketing campaigns?

 --1. Customer Purchase Frequency Over Time

SELECT 
    customer_code,
    COUNT(DISTINCT FORMAT([date], 'yyyy-MM')) AS months_purchased,
    MIN([date]) AS first_purchase,
    MAX([date]) AS last_purchase
FROM fact_sales_monthly
GROUP BY customer_code
ORDER BY months_purchased DESC;

-- 2. Retention Rate Calculation (Returning Customers by Month)

WITH FirstMonth AS (
    SELECT 
        customer_code,
        MIN(DATEFROMPARTS(YEAR(date), MONTH(date), 1)) AS first_month
    FROM fact_sales_monthly
    GROUP BY customer_code
),
MonthlyPurchases AS (
    SELECT 
        customer_code,
        DATEFROMPARTS(YEAR(date), MONTH(date), 1) AS purchase_month
    FROM fact_sales_monthly
    GROUP BY customer_code, DATEFROMPARTS(YEAR(date), MONTH(date), 1)
),
RetentionCalc AS (
    SELECT 
        m.customer_code,
        COUNT(*) AS active_months,
        DATEDIFF(MONTH, f.first_month, MAX(m.purchase_month)) + 1 AS possible_months
    FROM MonthlyPurchases m
    JOIN FirstMonth f ON m.customer_code = f.customer_code
    GROUP BY m.customer_code, f.first_month
)
SELECT 
    customer_code,
    active_months,
    possible_months,
    CAST(active_months * 1.0 / possible_months AS DECIMAL(5,2)) AS retention_rate
FROM RetentionCalc
ORDER BY retention_rate DESC;

--Forecast Accuracy Evaluation:
--Evaluate the accuracy of sales forecasts by comparing forecasted quantities with actual sales data. Are there any significant discrepancies, and how can forecast models be improved?

WITH ForecastData AS (
    SELECT 
        customer_code,
        product_code,
        DATEFROMPARTS(YEAR([date]), MONTH([date]), 1) AS forecast_month,
        forecast_quantity
    FROM fact_forecast_monthly
),
SalesData AS (
    SELECT 
        customer_code,
        product_code,
        DATEFROMPARTS(YEAR([date]), MONTH([date]), 1) AS sales_month,
        SUM(sold_quantity) AS actual_quantity
    FROM fact_sales_monthly
    GROUP BY customer_code, product_code, DATEFROMPARTS(YEAR([date]), MONTH([date]), 1)
),
ForecastVsActual AS (
    SELECT 
        f.customer_code,
        f.product_code,
        f.forecast_month,
        f.forecast_quantity,
        s.actual_quantity,
        (f.forecast_quantity - s.actual_quantity) AS error,
        CASE 
            WHEN f.forecast_quantity = 0 THEN NULL
            ELSE ROUND(ABS(f.forecast_quantity - s.actual_quantity) * 1.0 / f.forecast_quantity, 4)
        END AS absolute_percentage_error
    FROM ForecastData f
    LEFT JOIN SalesData s
        ON f.customer_code = s.customer_code
        AND f.product_code = s.product_code
        AND f.forecast_month = s.sales_month
)
SELECT 
    * 
FROM ForecastVsActual
ORDER BY absolute_percentage_error DESC;

--Channel Performance Assessment:
--Compare sales performance across different sales channels (e.g.,E-Commerce vs. Brick & Mortar). Which channels are most effective in driving sales, and are there any opportunities for optimization?

SELECT 
    dc.channel,
    YEAR(fsm.date) AS sales_year,
    SUM(fsm.sold_quantity) AS total_quantity_sold,
    COUNT(DISTINCT fsm.customer_code) AS unique_customers,
    COUNT(*) AS total_transactions
FROM fact_sales_monthly fsm
JOIN dim_customer dc 
    ON fsm.customer_code = dc.customer_code
GROUP BY dc.channel, YEAR(fsm.date)
ORDER BY dc.channel, sales_year;

--Geographical Sales Distribution:
--Analyze sales distribution across different geographical regions.How does sales performance vary by region, and are there any emerging markets worth focusing on?

SELECT 
    dc.region,
    SUM(fsm.sold_quantity) AS total_quantity_sold,
    COUNT(DISTINCT fsm.customer_code) AS unique_customers
FROM fact_sales_monthly fsm
JOIN dim_customer dc 
    ON fsm.customer_code = dc.customer_code
GROUP BY dc.region
ORDER BY total_quantity_sold DESC;

--Customer Acquisition Cost Analysis:
--Calculate the customer acquisition cost (CAC) for each market and channel. Which acquisition channels provide the highest return on investment (ROI), and where should resources be allocated for customer acquisition?

WITH first_purchase AS (
    SELECT
        customer_code,
        MIN(date) AS first_purchase_date
    FROM fact_sales_monthly
    GROUP BY customer_code
)
SELECT 
    dc.market,
    dc.channel,
    COUNT(fp.customer_code) AS new_customers
FROM first_purchase fp
JOIN dim_customer dc 
    ON fp.customer_code = dc.customer_code
GROUP BY dc.market, dc.channel
ORDER BY new_customers DESC;

--Product Mix Optimization:
--Determine the optimal product mix based on sales volume,profitability, and market demand. How can product portfolios be adjusted to maximize overall revenue?

WITH product_profitability AS (
    SELECT 
        fsm.product_code,
        dp.product,
        dp.variant,
        SUM(fsm.sold_quantity) AS total_units_sold,
        AVG(gp.gross_price) AS gross_price,
        AVG(mc.manufacturing_cost) AS manufacturing_cost,
        SUM(fsm.sold_quantity * gp.gross_price) AS total_revenue,
        SUM(fsm.sold_quantity * mc.manufacturing_cost) AS total_cost,
        SUM((fsm.sold_quantity * gp.gross_price) - (fsm.sold_quantity * mc.manufacturing_cost)) AS total_profit,
        CASE 
            WHEN SUM(fsm.sold_quantity * gp.gross_price) = 0 THEN 0
            ELSE SUM((fsm.sold_quantity * gp.gross_price) - (fsm.sold_quantity * mc.manufacturing_cost)) * 1.0 
                 / SUM(fsm.sold_quantity * gp.gross_price)
        END AS profit_margin
    FROM fact_sales_monthly fsm
    JOIN fact_gross_price gp 
        ON fsm.product_code = gp.product_code 
        --AND YEAR(fsm.date) = gp.fiscal_year
    JOIN fact_manufacturing_cost mc 
        ON fsm.product_code = mc.product_code 
        --AND YEAR(fsm.date) = mc.cost_year
    JOIN dim_product dp ON fsm.product_code = dp.product_code
    GROUP BY fsm.product_code, dp.product, dp.variant
),

demand_forecast AS (
    SELECT 
        product_code,
        SUM(forecast_quantity) AS total_forecast_demand
    FROM fact_forecast_monthly
    GROUP BY product_code
)

SELECT 
    pp.product_code,
    pp.product,
    pp.variant,
    pp.total_units_sold,
    ISNULL(df.total_forecast_demand, 0) AS total_forecast_demand,
    pp.total_revenue,
    pp.total_cost,
    pp.total_profit,
    pp.profit_margin,
    RANK() OVER (ORDER BY pp.total_profit DESC) AS profit_rank,
    RANK() OVER (ORDER BY pp.total_units_sold DESC) AS volume_rank,
    RANK() OVER (ORDER BY ISNULL(df.total_forecast_demand, 0) DESC) AS demand_rank
FROM product_profitability pp
LEFT JOIN demand_forecast df 
    ON pp.product_code = df.product_code
ORDER BY pp.total_profit DESC;

--Customer Lifetime Value Calculation:
--Calculate the customer lifetime value (CLV) for each customer segment. Which segments are the most valuable in terms of long-term revenue generation?

WITH customer_profit AS (
    SELECT 
        fsm.customer_code,
        dc.platform,
        dc.channel,
        dc.region,
        SUM(fsm.sold_quantity * gp.gross_price) AS total_revenue,
        SUM(fsm.sold_quantity * mc.manufacturing_cost) AS total_cost,
        SUM((fsm.sold_quantity * gp.gross_price) - (fsm.sold_quantity * mc.manufacturing_cost)) AS total_profit
    FROM fact_sales_monthly fsm
    JOIN fact_gross_price gp 
        ON fsm.product_code = gp.product_code 
        AND YEAR(fsm.date) = gp.fiscal_year
    JOIN fact_manufacturing_cost mc 
        ON fsm.product_code = mc.product_code 
        AND YEAR(fsm.date) = mc.cost_year
    JOIN dim_customer dc 
        ON fsm.customer_code = dc.customer_code
    GROUP BY fsm.customer_code, dc.platform, dc.channel, dc.region
),

customer_lifetime_value AS (
    SELECT 
        platform,
        channel,
        region,
        COUNT(customer_code) AS total_customers,
        AVG(total_profit) AS avg_profit_per_customer,
        AVG(total_profit) * 5 AS estimated_clv
    FROM customer_profit
    GROUP BY platform, channel, region
)

SELECT *
FROM customer_lifetime_value
ORDER BY estimated_clv DESC;

--Inventory Management Analysis:
--Analyze inventory turnover rates and identify slow-moving or obsolete products. How can inventory management practices be optimized to reduce carrying costs and improve cash flow?

WITH product_sales_cost AS (
    SELECT 
        fsm.product_code,
        dp.product,
        dp.variant,
        SUM(fsm.sold_quantity) AS total_units_sold,
        AVG(mc.manufacturing_cost) AS avg_unit_cost,
        SUM(fsm.sold_quantity * mc.manufacturing_cost) AS total_cogs
    FROM fact_sales_monthly fsm
    JOIN fact_manufacturing_cost mc 
        ON fsm.product_code = mc.product_code 
           --AND YEAR(fsm.date) = mc.cost_year
    JOIN dim_product dp 
        ON fsm.product_code = dp.product_code
    GROUP BY fsm.product_code, dp.product, dp.variant
),

inventory_turnover AS (
    SELECT 
        product_code,
        product,
        variant,
        total_units_sold,
        avg_unit_cost,
        total_cogs,
        (total_units_sold / 6.0) * avg_unit_cost AS avg_inventory_value,
        total_cogs / NULLIF((total_units_sold / 6.0) * avg_unit_cost, 0) AS turnover_ratio
    FROM product_sales_cost
)

SELECT *
FROM inventory_turnover
ORDER BY turnover_ratio ASC;

--Competitor Benchmarking:
--Compare sales performance with competitors in the same market segments. How does your company's market share and growth rate compare to industry benchmarks?

SELECT 
    dp.segment,
    dc.market,
    YEAR(fs.date) AS sales_year,
    SUM(fs.sold_quantity) AS total_units_sold
FROM 
    fact_sales_monthly fs
JOIN dim_product dp ON fs.product_code = dp.product_code
JOIN dim_customer dc ON fs.customer_code = dc.customer_code
GROUP BY 
    dp.segment, dc.market, YEAR(fs.date)
ORDER BY 
    dp.segment, dc.market, sales_year;

--Estimate growth rate (YOY change)

WITH sales_by_year AS (
    SELECT 
        dp.segment,
        dc.market,
        YEAR(fs.date) AS sales_year,
        SUM(fs.sold_quantity) AS total_units_sold
    FROM 
        fact_sales_monthly fs
    JOIN dim_product dp ON fs.product_code = dp.product_code
    JOIN dim_customer dc ON fs.customer_code = dc.customer_code
    GROUP BY 
        dp.segment, dc.market, YEAR(fs.date)
)

SELECT 
    a.segment,
    a.market,
    a.sales_year AS current_year,
    a.total_units_sold,
    b.total_units_sold AS prev_year_units,
    CASE 
        WHEN b.total_units_sold IS NULL THEN NULL
        ELSE ROUND(((a.total_units_sold - b.total_units_sold) * 100.0 / b.total_units_sold), 2)
    END AS growth_rate_pct
FROM 
    sales_by_year a
LEFT JOIN 
    sales_by_year b
    ON a.segment = b.segment AND a.market = b.market AND a.sales_year = b.sales_year + 1
ORDER BY 
    segment, market, current_year;

--Price Elasticity Estimation:
--Assess the price elasticity of demand for different product categories. How sensitive are sales volumes to changes in product prices, and what pricing strategies can be implemented to maximize revenue?
--Aggregate sales and price per product per year

WITH yearly_sales AS (
    SELECT 
        dp.category,
        fs.product_code,
        YEAR(fs.date) AS sales_year,
        SUM(fs.sold_quantity) AS total_quantity,
        AVG(gp.gross_price) AS avg_price
    FROM fact_sales_monthly fs
    JOIN fact_gross_price gp 
        ON fs.product_code = gp.product_code 
		--AND YEAR(fs.date) = gp.fiscal_year
    JOIN dim_product dp 
        ON fs.product_code = dp.product_code
    GROUP BY dp.category, fs.product_code, YEAR(fs.date)
)

--Calculate Year-over-Year Changes for PED

,elasticity_calc AS (
    SELECT 
        curr.category,
        curr.product_code,
        curr.sales_year,
        curr.total_quantity AS curr_quantity,
        prev.total_quantity AS prev_quantity,
        curr.avg_price AS curr_price,
        prev.avg_price AS prev_price,
        
        -- Calculate % changes
        CASE 
            WHEN prev.total_quantity = 0 THEN NULL
            ELSE ROUND((1.0 * (curr.total_quantity - prev.total_quantity) / prev.total_quantity) * 100, 2)
        END AS pct_change_quantity,

        CASE 
            WHEN prev.avg_price = 0 THEN NULL
            ELSE ROUND((1.0 * (curr.avg_price - prev.avg_price) / prev.avg_price) * 100, 2)
        END AS pct_change_price,

        -- Calculate Elasticity
        CASE 
            WHEN prev.avg_price = 0 OR prev.total_quantity = 0 THEN NULL
            WHEN (curr.avg_price - prev.avg_price) = 0 THEN 0
            ELSE ROUND(
                (1.0 * (curr.total_quantity - prev.total_quantity) / prev.total_quantity) /
                (1.0 * (curr.avg_price - prev.avg_price) / prev.avg_price), 2
            )
        END AS price_elasticity
    FROM yearly_sales curr
    LEFT JOIN yearly_sales prev 
        ON curr.product_code = prev.product_code 
        AND curr.sales_year = prev.sales_year + 1
)

SELECT 
    category,
    product_code,
    sales_year,
    curr_quantity,
    curr_price,
    prev_quantity,
    prev_price,
    pct_change_quantity,
    pct_change_price,
    price_elasticity
FROM elasticity_calc
ORDER BY category, product_code, sales_year;

--Customer Satisfaction Analysis:

--Utilize customer feedback data to assess overall satisfaction levels and identify areas for improvement. How do customer satisfaction scores correlate with sales performance?

CREATE TABLE customer_feedback (
    customer_code INT,
    feedback_date DATE,
    satisfaction_score INT,
    feedback_text VARCHAR(255),
    FOREIGN KEY (customer_code) REFERENCES dim_customer(customer_code)
);



INSERT INTO customer_feedback (customer_code, feedback_date, satisfaction_score, feedback_text)
VALUES 
(70020104, '2025-06-15', 9, 'Excellent service and timely delivery'),
(70021096, '2025-06-20', 6, 'Product quality was average'),
(70022084, '2025-06-22', 3, 'Late delivery and damaged packaging'),
(70022085, '2025-07-01', 8, 'Very satisfied, smooth process'),
(70023031, '2025-07-03', 7, 'Good experience overall'),
(70023032, '2025-07-05', 2, 'Poor customer support'),
(70022060, '2025-07-08', 10, 'Exceptional quality and service'),
(70022078, '2025-07-10', 5, 'Product mismatch, but support helped'),
(80001019, '2025-07-15', 8, 'Happy with repeat order'),
(80006154, '2025-07-18', 4, 'Stock not available'),
(80006155, '2025-07-20', 6, 'Improved experience this time'),
(70020104, '2025-07-22', 9, 'Quick delivery and accurate order'),
(70021096, '2025-07-25', 7, 'Consistent quality'),
(70022084, '2025-07-27', 3, 'Refund took too long'),
(70022085, '2025-07-28', 9, 'Very satisfied again');
--------------
WITH avg_feedback AS (
    SELECT 
        customer_code,
        AVG(satisfaction_score) AS avg_satisfaction_score
    FROM customer_feedback
    GROUP BY customer_code
)
, customer_sales AS (
    SELECT 
        fs.customer_code,
        SUM(fs.sold_quantity) AS total_quantity,
        SUM(fs.sold_quantity * gp.gross_price) AS total_revenue
    FROM fact_sales_monthly fs
    JOIN fact_gross_price gp 
        ON fs.product_code = gp.product_code 
		--AND YEAR(fs.date) = gp.fiscal_year
    GROUP BY fs.customer_code
)
SELECT 
    cs.customer_code,
    af.avg_satisfaction_score,
    cs.total_quantity,
    cs.total_revenue
FROM customer_sales cs
JOIN avg_feedback af 
    ON cs.customer_code = af.customer_code
ORDER BY af.avg_satisfaction_score DESC;

--Marketing Campaign Effectiveness:
--Evaluate the effectiveness of marketing campaigns in driving sales and brand awareness. Which campaigns have yielded the highest return on investment, and how can future campaigns be optimized for better results?

--Calculate Revenue per Region or Platform per Month
SELECT
    dc.market,
    dc.platform,
    FORMAT(fsm.date, 'yyyy-MM') AS sales_month,
    SUM(fsm.sold_quantity * fgp.gross_price) AS total_revenue
FROM fact_sales_monthly fsm
JOIN dim_customer dc ON fsm.customer_code = dc.customer_code
JOIN fact_gross_price fgp ON fsm.product_code = fgp.product_code
    --AND YEAR(fsm.date) = fgp.fiscal_year
GROUP BY dc.market, dc.platform, FORMAT(fsm.date, 'yyyy-MM')
ORDER BY dc.market, dc.platform, sales_month;

--Estimate Revenue Change Before and After Campaign (Simple Lift)
WITH revenue_summary AS (
    SELECT
        FORMAT(fsm.date, 'yyyy-MM') AS sales_month,
        SUM(fsm.sold_quantity * fgp.gross_price) AS revenue
    FROM fact_sales_monthly fsm
    JOIN dim_customer dc ON fsm.customer_code = dc.customer_code
    JOIN fact_gross_price fgp ON fsm.product_code = fgp.product_code
        --AND YEAR(fsm.date) = fgp.fiscal_year
    WHERE dc.platform = 'E-Commerce'
      --AND fsm.date BETWEEN '2023-05-01' AND '2023-07-31'
    GROUP BY FORMAT(fsm.date, 'yyyy-MM')
)
SELECT *
FROM revenue_summary
ORDER BY sales_month;

--ROI Estimate (Assume Budget)
--If you assume a fixed budget (e.g., ₹1,00,000) for the campaign in June:

WITH campaign_revenue AS (
    SELECT SUM(fsm.sold_quantity * fgp.gross_price) AS revenue
    FROM fact_sales_monthly fsm
    JOIN dim_customer dc ON fsm.customer_code = dc.customer_code
    JOIN fact_gross_price fgp ON fsm.product_code = fgp.product_code
        AND YEAR(fsm.date) = fgp.fiscal_year
    WHERE dc.platform = 'E-Commerce'
      AND fsm.date BETWEEN '2023-06-01' AND '2023-06-30'
)
SELECT 
    revenue,
    100000.00 AS budget,
    revenue - 100000.00 AS profit,
    ROUND(((revenue - 100000.00) / 100000.00) * 100, 2) AS roi_percent
FROM campaign_revenue;

---TASK-5---

-- 1. UDF: Total Forecasted Quantity
CREATE FUNCTION dbo.fn_total_forecast_quantity (
    @product_code VARCHAR(45),
    @fiscal_year INT
)
RETURNS INT
AS
BEGIN
    DECLARE @total_forecast INT;
    SELECT @total_forecast = SUM(forecast_quantity)
    FROM fact_forecast_monthly
    WHERE product_code = @product_code AND fiscal_year = @fiscal_year;
    RETURN ISNULL(@total_forecast, 0);
END;

-- 2. Customers with purchases above average
SELECT customer_code, SUM(sold_quantity) AS total_sold
FROM fact_sales_monthly
GROUP BY customer_code
HAVING SUM(sold_quantity) > (
    SELECT AVG(monthly_total)
    FROM (
        SELECT SUM(sold_quantity) AS monthly_total
        FROM fact_sales_monthly
        GROUP BY DATEPART(MONTH, date), DATEPART(YEAR, date)
    ) AS avg_data
);

-- 3. SP: Update Gross Price
CREATE PROCEDURE dbo.sp_update_gross_price
    @product_code VARCHAR(45),
    @fiscal_year INT,
    @new_price DECIMAL(15,4)
AS
BEGIN
    UPDATE fact_gross_price
    SET gross_price = @new_price
    WHERE product_code = @product_code AND fiscal_year = @fiscal_year;
END;

-- 4. Trigger: Insert Audit on Sales
CREATE TABLE sales_audit (
    audit_id INT IDENTITY PRIMARY KEY,
    product_code VARCHAR(45),
    customer_code INT,
    date DATE,
    sold_quantity INT,
    inserted_at DATETIME DEFAULT GETDATE()
);

CREATE TRIGGER trg_insert_sales_audit
ON fact_sales_monthly
AFTER INSERT
AS
BEGIN
    INSERT INTO sales_audit (product_code, customer_code, date, sold_quantity)
    SELECT product_code, customer_code, date, sold_quantity FROM inserted;
END;

-- 5. Ranking Products by Monthly Sales
SELECT *,
    RANK() OVER(PARTITION BY YEAR(date) ORDER BY sold_quantity DESC) AS rank_by_year
FROM fact_sales_monthly;

-- 6. STRING_AGG of Customers for a Product
DECLARE @product_code VARCHAR(45) = 'P1001';
DECLARE @start_date DATE = '2023-01-01';
DECLARE @end_date DATE = '2023-12-31';

SELECT STRING_AGG(DISTINCT c.customer, ', ') AS customers
FROM fact_sales_monthly f
JOIN dim_customer c ON f.customer_code = c.customer_code
WHERE f.product_code = @product_code AND f.date BETWEEN @start_date AND @end_date;

-- 7. UDF: Total Manufacturing Cost
CREATE FUNCTION dbo.fn_total_manufacturing_cost (
    @product_code VARCHAR(45),
    @start_year INT,
    @end_year INT
)
RETURNS DECIMAL(15,4)
AS
BEGIN
    DECLARE @total_cost DECIMAL(15,4);
    SELECT @total_cost = SUM(manufacturing_cost)
    FROM fact_manufacturing_cost
    WHERE product_code = @product_code AND cost_year BETWEEN @start_year AND @end_year;
    RETURN ISNULL(@total_cost, 0);
END;

-- 8. SP + Trigger for Insert & Inventory Constraint
CREATE TABLE inventory (
    product_code VARCHAR(45) PRIMARY KEY,
    available_quantity INT
);

CREATE PROCEDURE dbo.sp_insert_sales
    @date DATE,
    @product_code VARCHAR(45),
    @customer_code INT,
    @sold_quantity INT
AS
BEGIN
    INSERT INTO fact_sales_monthly (date, product_code, customer_code, sold_quantity)
    VALUES (@date, @product_code, @customer_code, @sold_quantity);
END;

CREATE TRIGGER trg_check_inventory
ON fact_sales_monthly
INSTEAD OF INSERT
AS
BEGIN
    IF EXISTS (
        SELECT 1 FROM inserted i
        JOIN inventory inv ON i.product_code = inv.product_code
        WHERE i.sold_quantity > inv.available_quantity
    )
    BEGIN
        RAISERROR('Sold quantity exceeds available inventory.', 16, 1);
        ROLLBACK;
    END
    ELSE
    BEGIN
        INSERT INTO fact_sales_monthly (date, product_code, customer_code, sold_quantity)
        SELECT date, product_code, customer_code, sold_quantity FROM inserted;
    END
END;

-- 9. LAG for Previous Month Sales
SELECT *,
    LAG(sold_quantity) OVER(PARTITION BY product_code ORDER BY date) AS prev_month_qty
FROM fact_sales_monthly;

-- 10. Top-Selling Products in Each Market
SELECT * FROM (
    SELECT dp.product_code, dc.market, SUM(fsm.sold_quantity) AS total_sales,
           RANK() OVER(PARTITION BY dc.market ORDER BY SUM(fsm.sold_quantity) DESC) AS rnk
    FROM fact_sales_monthly fsm
    JOIN dim_product dp ON fsm.product_code = dp.product_code
    JOIN dim_customer dc ON fsm.customer_code = dc.customer_code
    GROUP BY dp.product_code, dc.market
) AS ranked_data
WHERE rnk = 1;

-- 11. UDF: Total Freight Cost
CREATE FUNCTION dbo.fn_total_freight_cost (
    @market VARCHAR(45),
    @fiscal_year INT,
    @base_cost DECIMAL(15,4)
)
RETURNS DECIMAL(15,4)
AS
BEGIN
    DECLARE @freight_pct DECIMAL(5,4);
    SELECT @freight_pct = freight_pct FROM fact_freight_cost
    WHERE market = @market AND fiscal_year = @fiscal_year;
    RETURN @base_cost * ISNULL(@freight_pct, 0);
END;

-- 12. Trigger: Update Inventory
CREATE TRIGGER trg_update_inventory
ON fact_sales_monthly
AFTER INSERT
AS
BEGIN
    UPDATE inv
    SET available_quantity = inv.available_quantity - i.sold_quantity
    FROM inventory inv
    JOIN inserted i ON inv.product_code = i.product_code;
END;

-- 13. Trigger for Referential Integrity
CREATE TRIGGER trg_check_product_reference
ON fact_sales_monthly
INSTEAD OF INSERT
AS
BEGIN
    IF EXISTS (
        SELECT 1 FROM inserted i
        WHERE NOT EXISTS (SELECT 1 FROM dim_product p WHERE p.product_code = i.product_code)
    )
    BEGIN
        RAISERROR('Product not found in dim_product.', 16, 1);
        ROLLBACK;
    END
    ELSE
    BEGIN
        INSERT INTO fact_sales_monthly (date, product_code, customer_code, sold_quantity)
        SELECT date, product_code, customer_code, sold_quantity FROM inserted;
    END
END;

-- 14. SP: Month-over-Month Sales Growth
CREATE PROCEDURE dbo.sp_sales_growth_report
AS
BEGIN
    SELECT product_code, date,
           sold_quantity,
           LAG(sold_quantity) OVER(PARTITION BY product_code ORDER BY date) AS prev_month_qty,
           (CAST(sold_quantity AS FLOAT) - LAG(sold_quantity) OVER(PARTITION BY product_code ORDER BY date)) /
           NULLIF(LAG(sold_quantity) OVER(PARTITION BY product_code ORDER BY date), 0) AS growth_rate
    FROM fact_sales_monthly;
END;

-- 15. UDF: Average Discount for Product
CREATE FUNCTION dbo.fn_avg_discount_pct (@product_code VARCHAR(45))
RETURNS DECIMAL(5,4)
AS
BEGIN
    DECLARE @avg_discount DECIMAL(5,4);
    SELECT @avg_discount = AVG(discounts_pct)
    FROM fact_post_invoice_deductions
    WHERE product_code = @product_code;
    RETURN ISNULL(@avg_discount, 0);
END;

-- 16. Top Customers by Region
SELECT * FROM (
    SELECT dc.region, dc.customer_code, SUM(fsm.sold_quantity) AS total_sales,
           RANK() OVER(PARTITION BY dc.region ORDER BY SUM(fsm.sold_quantity) DESC) AS rnk
    FROM fact_sales_monthly fsm
    JOIN dim_customer dc ON fsm.customer_code = dc.customer_code
    GROUP BY dc.region, dc.customer_code
) AS ranked_data
WHERE rnk = 1;

-- 17. SP: Total Revenue for Period
CREATE PROCEDURE dbo.sp_total_revenue (
    @start_date DATE,
    @end_date DATE
)
AS
BEGIN
    SELECT SUM(gp.gross_price * fsm.sold_quantity) AS total_revenue
    FROM fact_sales_monthly fsm
    JOIN fact_gross_price gp ON fsm.product_code = gp.product_code
    WHERE fsm.date BETWEEN @start_date AND @end_date;
END;

-- 18. Trigger: Update Forecast on New Product
CREATE TRIGGER trg_update_forecast_on_product
ON dim_product
AFTER INSERT
AS
BEGIN
    INSERT INTO fact_forecast_monthly (date, product_code, customer_code, forecast_quantity, fiscal_year)
    SELECT GETDATE(), i.product_code, 0, 100, YEAR(GETDATE())
    FROM inserted i;
END;

-- 19. Trigger: Flag Sales Outliers
ALTER TABLE fact_sales_monthly ADD is_outlier BIT DEFAULT 0;

CREATE TRIGGER trg_flag_outliers
ON fact_sales_monthly
AFTER INSERT
AS
BEGIN
    UPDATE fsm
    SET is_outlier = 1
    FROM fact_sales_monthly fsm
    JOIN (
        SELECT product_code, AVG(sold_quantity) AS avg_qty, STDEV(sold_quantity) AS std_qty
        FROM fact_sales_monthly
        GROUP BY product_code
    ) stats ON fsm.product_code = stats.product_code
    WHERE ABS(fsm.sold_quantity - stats.avg_qty) > 2 * stats.std_qty;
END;

-- 20. Products with Highest Avg Gross Price
SELECT product_code, AVG(gross_price) AS avg_price
FROM fact_gross_price
GROUP BY product_code
ORDER BY avg_price DESC;

--Task-6--
---Aanalyze the monthly forecast accuracy for a specific product over multiple fiscal years.

DECLARE @ProductCode VARCHAR(45) = 'A0118150101';

WITH MonthlyData AS (
    SELECT
        FORMAT(fm.date, 'yyyy-MM') AS Month,
        fm.fiscal_year,
        fm.forecast_quantity,
        COALESCE(sm.sold_quantity, 0) AS sold_quantity
    FROM fact_forecast_monthly fm
    LEFT JOIN fact_sales_monthly sm
        ON fm.date = sm.date
        AND fm.product_code = sm.product_code
        AND fm.customer_code = sm.customer_code
    WHERE fm.product_code = @ProductCode
),
Aggregated AS (
    SELECT
        Month,
        fiscal_year,
        SUM(forecast_quantity) AS Total_Forecast,
        SUM(sold_quantity) AS Total_Sales
    FROM MonthlyData
    GROUP BY Month, fiscal_year
),
Final AS (
    SELECT
        Month,
        fiscal_year,
        Total_Forecast,
        Total_Sales,
        CASE
            WHEN Total_Forecast = 0 THEN NULL
            ELSE ROUND((CAST(Total_Sales AS FLOAT) / NULLIF(Total_Forecast, 0)) * 100, 2)
        END AS Forecast_Accuracy_Percent
    FROM Aggregated
)
SELECT
    Month,
    -- FY 2022
    MAX(CASE WHEN fiscal_year = 2022 THEN Total_Forecast END) AS Forecast_2022,
    MAX(CASE WHEN fiscal_year = 2022 THEN Total_Sales END) AS Actual_2022,
    MAX(CASE WHEN fiscal_year = 2022 THEN Forecast_Accuracy_Percent END) AS Accuracy_2022,

    -- FY 2023
    MAX(CASE WHEN fiscal_year = 2023 THEN Total_Forecast END) AS Forecast_2023,
    MAX(CASE WHEN fiscal_year = 2023 THEN Total_Sales END) AS Actual_2023,
    MAX(CASE WHEN fiscal_year = 2023 THEN Forecast_Accuracy_Percent END) AS Accuracy_2023

FROM Final
GROUP BY Month
ORDER BY Month;

