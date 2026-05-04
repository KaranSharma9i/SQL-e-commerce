--=============================================================
--            DATA LOADING INTO TABELS 
--=============================================================
--CUSTOMERS
---------------------------------------------------------------
DROP TABLE  IF EXISTS customers;

CREATE TABLE customers(
		customer_id	CHAR(1000) PRIMARY KEY NOT NULL,
		customer_unique_id CHAR(1000) NOT NULL ,
		customer_zip_code_prefix INT ,
		customer_city VARCHAR(255),
		customer_state VARCHAR(255)
);
COPY customers
FROM 'D:\Brazilian-e-commerce\customers.csv'
DELIMITER ','
CSV HEADER ;
-----------------------------------------------------------------
--  ORDERS ------------------------------------------------------

DROP TABLE IF EXISTS orders;
CREATE TABLE orders (
	order_id CHAR(1000) ,
	order_item_id INT NOT NULL, 
	product_id CHAR(1000),
	seller_id CHAR(1000),
	shipping_limit_date TIMESTAMP ,
	price FLOAT, 
	freight_value FLOAT
);
COPY orders
FROM 'D:\Brazilian-e-commerce\orders.csv'
DELIMITER ','
CSV HEADER ;

-----------------------------------------------------------------
--  ORDER DETALS------------------------------------------------

DROP TABLE IF EXISTS order_details;
CREATE TABLE order_details (
			order_id CHAR(1000) PRIMARY KEY NOT NULL,
			customer_id CHAR(1000),
			order_status VARCHAR(255),
			order_purchase_timestamp TIMESTAMP,
			order_approved_at TIMESTAMP,
			order_delivered_carrier_date TIMESTAMP,
			order_delivered_customer_date TIMESTAMP,
			order_estimated_delivery_date TIMESTAMP
);
COPY order_details
FROM 'D:\Brazilian-e-commerce\orders_detail.csv'
DELIMITER ','
CSV HEADER ;

-----------------------------------------------------------------
--  TRANSACTIONS ------------------------------------------------

DROP TABLE IF EXISTS transactions;
CREATE TABLE transactions(
	order_id CHAR(1000),
	payment_sequential CHAR(1000) NOT NULL,
	payment_type VARCHAR(255),
	payment_installments SMALLINT,
	payment_value FLOAT
);
COPY transactions
FROM 'D:\Brazilian-e-commerce\transactions.csv'
DELIMITER ','
CSV HEADER ;

-----------------------------------------------------------------
--  PRODUCTS ----------------------------------------------------

DROP TABLE IF EXISTS products;
CREATE TABLE products(
	product_id CHAR(1000) PRIMARY KEY NOT NULL,
	product_category_name VARCHAR(255),
	product_name_lenght SMALLINT,
	product_description_lenght INT,
	product_photos_qty SMALLINT,
	product_weight_g INT,
	product_length_cm INT,
	product_height_cm INT,
	product_width_cm INT

);

COPY products 
FROM 'D:\Brazilian-e-commerce\products.csv'
DELIMITER ','
CSV HEADER ;

-----------------------------------------------------------------
--  SELLERS--------------------------------------------------------
DROP TABLE IF EXISTS sellers;
CREATE TABLE sellers (
	seller_id CHAR(1000) PRIMARY KEY NOT NULL,
	seller_zip_code_prefix CHAR(1000),
	seller_city VARCHAR(255),
	seller_state VARCHAR(255)

);
COPY sellers
FROM 'D:\Brazilian-e-commerce\sellers.csv'
DELIMITER ','
CSV HEADER ;

-----------------------------------------------------------------
--  REVIEWS -----------------------------------------------------
DROP TABLE IF EXISTS reviews;
CREATE TABLE reviews(
	review_id CHAR(1000)NOT NULL,
	order_id CHAR(1000),
	review_score INT,
	review_comment_title TEXT,
	review_comment_message TEXT,
	review_creation_date DATE,
	review_answer_timestamp TIMESTAMP
);

COPY reviews
FROM 'D:\Brazilian-e-commerce\reviews.csv'
DELIMITER ','
CSV HEADER ;

--=================================================================================
--           				DATA ASSESSMEN                                      --
--=================================================================================
-- Creating backup to ensure data saftey--
CREATE TABLE customers_backup AS
SELECT * FROM customers;

CREATE TABLE orders_backup AS
SELECT * FROM orders;

CREATE TABLE order_details_backup AS 
SELECT * FROM order_details;

CREATE TABLE transactions_backup AS 
SELECT * FROM transactions;

CREATE TABLE products_backup AS 
SELECT * FROM products;

CREATE TABLE sellers_backup AS
SELECT * FROM sellers;

CREATE TABLE reviews_backup AS 
SELECT * FROM reviews;
--------------------------------------------------------------------------------------
-- #-----checking details 
SELECT * FROM information_schema.TABLES 
WHERE TABLE_SCHEMA ='public'
AND TABLE_NAME = 'customers';

SELECT * FROM information_schema.TABLES 
WHERE TABLE_SCHEMA ='public'
AND TABLE_NAME = 'orders';

SELECT * FROM information_schema.TABLES 
WHERE TABLE_SCHEMA ='public'
AND TABLE_NAME = 'order_details';

SELECT * FROM information_schema.TABLES 
WHERE TABLE_SCHEMA ='public'
AND TABLE_NAME = 'products';

SELECT * FROM information_schema.TABLES 
WHERE TABLE_SCHEMA ='public'
AND TABLE_NAME = 'transactions';

SELECT * FROM information_schema.TABLES 
WHERE TABLE_SCHEMA ='public'
AND TABLE_NAME = 'sellers';

SELECT * FROM information_schema.TABLES 
WHERE TABLE_SCHEMA ='public'
AND TABLE_NAME = 'reviews';

-- #-----storage info---`
SELECT
    pg_size_pretty(pg_relation_size('customers')) AS table_size,  			   --Table size - 111 MB
    pg_size_pretty(pg_indexes_size('customers')) AS indexes_size, 		       --Index size - 11 MB
    pg_size_pretty(pg_total_relation_size('customers')) AS total_size; 		   -- total size - 122 MB

SELECT
    pg_size_pretty(pg_relation_size('orders')) AS table_size,					--Table size - 147 MB
    pg_size_pretty(pg_indexes_size('orders')) AS indexes_size,				    --Index size - 0 MB	
    pg_size_pretty(pg_total_relation_size('orders')) AS total_size;				-- total size - 147 MB

SELECT
    pg_size_pretty(pg_relation_size('order_details')) AS table_size,			--Table size - 111 MB
    pg_size_pretty(pg_indexes_size('order_details')) AS indexes_size,			--Index size - 10 MB
    pg_size_pretty(pg_total_relation_size('order_details')) AS total_size;      -- total size - 122 MB

SELECT
    pg_size_pretty(pg_relation_size('transactions')) AS table_size,  			--Table size - 116 MB
    pg_size_pretty(pg_indexes_size('transactions')) AS indexes_size, 		    --Index size - 0 MB
    pg_size_pretty(pg_total_relation_size('transactions')) AS total_size; 	 	-- total size - 116 MB

SELECT
    pg_size_pretty(pg_relation_size('sellers')) AS table_size,  		    	--Table size - 3.5 MB
    pg_size_pretty(pg_indexes_size('sellers')) AS indexes_size, 		        --Index size - 10.2 MB
    pg_size_pretty(pg_total_relation_size('sellers')) AS total_size; 		    -- total size - 3.6 MB

SELECT
    pg_size_pretty(pg_relation_size('products')) AS table_size,  			     --Table size - 37 MB
    pg_size_pretty(pg_indexes_size('products')) AS indexes_size, 		         --Index size - 3.5 MB
    pg_size_pretty(pg_total_relation_size('products')) AS total_size; 	      	 -- total size - 41 MB

SELECT
    pg_size_pretty(pg_relation_size('reviews')) AS table_size,  				 --Table size - 112 MB
    pg_size_pretty(pg_indexes_size('reviews')) AS indexes_size, 		   		 --Index size - 0 MB
    pg_size_pretty(pg_total_relation_size('reviews')) AS total_size; 			 -- total size - 112 MB

-- #---Rows-----------------
SELECT COUNT(*) FROM customers;         								         -- 99441 rows 
SELECT COUNT(*) FROM products;         								             -- 32851 rows 
SELECT COUNT(*) FROM orders;         								             -- 112650 rows 
SELECT COUNT(*) FROM order_details;         							         -- 99441 rows 
SELECT COUNT(*) FROM transactions;         								         -- 103886 rows 
SELECT COUNT(*) FROM sellers;         								             -- 3095 rows 
SELECT COUNT(*) FROM reviews;         								             -- 99224 rows 
---------------------------------------------------------------------------------------------------------------
--=============================================================================================================
-- 										DATA CLEANING & ANALYSIS                                                                      
--=============================================================================================================

-- #---CUSTOMERS ------------
SELECT * FROM customers LIMIT 10 ;

SELECT DISTINCT(customer_city) FROM customers;                      --4119 Distinct cites
SELECT DISTINCT(customer_state) FROM customers;                      --27 Distinct states

SELECT COUNT(*) FROM customers										-- 0 NULL VALUES for customer_id
		WHERE customer_id IS NULL ;
SELECT COUNT(*) FROM customers
		WHERE customer_unique_id IS NULL ;							-- 0 NULL VALUES for customer_unique_id
SELECT COUNT(*) FROM customers
		WHERE customer_city IS NULL ;								-- 0 NULL VALUES for customer_city
SELECT COUNT(*) FROM customers										
		WHERE customer_state IS NULL ;								-- 0 NULL VALUES for customer_state

SELECT COUNT(DISTINCT(customer_unique_id)) FROM customers;

SELECT customer_city, COUNT(customer_unique_id) AS number_of_customers
		FROM customers
		GROUP BY customer_city 
		ORDER BY number_of_customers DESC LIMIT 10;
		
SELECT customer_state, COUNT(customer_unique_id) AS number_of_customers
		FROM customers
		GROUP BY customer_state 
		ORDER BY number_of_customers DESC LIMIT 10;
/*
Total 99441 customers registered 
WHERE 96096 were unique from 4119 Distinct cites and 27 states.
#---#--TOP 10 Cities with Highest Number of customers 
"sao paulo"	            15540
"rio de janeiro"	    6882
"belo horizonte"	    2773
"brasilia"	            2131
"curitiba"	            1521
"campinas"	            1444
"porto alegre"	        1379
"salvador"	            1245
"guarulhos"	            1189
"sao bernardo do campo"	938

TOP 10 States with Highest Number of customers
"SP"	41746
"RJ"	12852
"MG"	11635
"RS"	5466
"PR"	5045
"SC"	3637
"BA"	3380
"DF"	2140
"ES"	2033
"GO"	2020
*/


-- #---ORDERS ------------
SELECT * FROM orders LIMIT 10 ;

SELECT MAX(price) AS max_price, MIN(price) AS min_price,
	   MAX(order_item_id) as max_number_of_items,
	   MAX (freight_value) AS max_freight, MIN(freight_value) AS min_freight
	   FROM orders;

SELECT COUNT(*) FROM orders
		WHERE  order_id IS NULL;                                           -- 0 NULLs for order_id
SELECT COUNT(*) FROM orders
		WHERE  order_item_id IS NULL;                                      -- 0 NULLs for order_item_id
SELECT COUNT(*) FROM orders
		WHERE  product_id IS NULL;                                         -- 0 NULLs for product_id
SELECT COUNT(*) FROM orders
		WHERE  seller_id IS NULL;                                           -- 0 NULLs for seller_id
SELECT COUNT(*) FROM orders
		WHERE  shipping_limit_date IS NULL;                                -- 0 NULLs for shipping_limit_date
SELECT COUNT(*) FROM orders
		WHERE  price IS NULL;                             		           -- 0 NULLs for price
SELECT COUNT(*) FROM orders
		WHERE  freight_value IS NULL;                                      -- 0 NULLs for freight_value

SELECT * FROM orders
		WHERE  freight_value =0;
SELECT * FROM orders
		WHERE  price =0;
		
/*
for 383 order_id there were no freight charges.

| max_price | min_price | max_number_of_items | max_freight | min_freight |
| --------- | --------- | ------------------- | ----------- | ----------- |
| 6735      | 0.85      | 21                  | 409.68      | 0           |
*/

-- #---ORDER_DETAILS ------------

SELECT * FROM order_details LIMIT 10 ;

SELECT DISTINCT(order_status) FROM order_details;

SELECT MAX(order_purchase_timestamp) AS last_entery ,
		MIN(order_purchase_timestamp) AS first_entery ,
		MAX(order_delivered_carrier_date) AS first_delivery_record,
		MIN(order_delivered_carrier_date) AS last_delivery_record,
		MAX(order_delivered_customer_date) AS last_customer_delivery,
		MIN(order_delivered_customer_date) AS first_customer_delivery
		FROM order_details ;

SELECT COUNT(*) FROM order_details 
		WHERE customer_id IS NULL ;											 	    --0 NULL for customer_id
SELECT COUNT(*) FROM order_details 
		WHERE order_status IS NULL ;												--0 NULL for order_status
SELECT COUNT(*) FROM order_details 
		WHERE order_purchase_timestamp IS NULL ;									--0 NULL for order_purchase_times_stamp
SELECT COUNT(*) FROM order_details 
		WHERE order_approved_at IS NULL ;											--0 NULL for order_approved_at										
SELECT COUNT(*) FROM order_details 
		WHERE order_delivered_carrier_date IS NULL ; 								--0 NULL for order_delivered_carrier date
SELECT COUNT(*) FROM order_details 
		WHERE order_delivered_customer_date IS NULL ; 								--0 NULL for customor_delivered_carrier date
SELECT COUNT(*) FROM order_details 
		WHERE order_estimated_delivery IS NULL ; 		   				        	--0 NULL for order_estimated_delivery date

SELECT order_status ,COUNT(*) FROM order_details 
		GROUP BY order_status 
		ORDER BY COUNT(*);

UPDATE order_details
SET order_status = CASE 
    WHEN order_status = 'approved' THEN 'shipped'
    WHEN order_status = 'created' THEN 'invoiced'
    ELSE order_status
END;
/*
 order status is catehories into 9 different category.
	"approved"	    2
	"created"	    5
	"processing"	301
	"invoiced"	    314
	"unavailable"	609
	"canceled"	    625
	"shipped"	    1107
	"delivered"	    96478

##- Replaced approved to shipped and created to invoiced

| first_entery        | first_delivery_record | first_customer_delivery |
| ------------------- | --------------------- | ----------------------- |
| 2016-09-04 21:15:19 |   2016-10-08 10:34:01 |  2018-09-11 19:48:28    |

| last_entery         |  last_delivery_record |last_customer_delivery   |
|  2016-10-11 13:46:32| 2018-10-17 13:22:46   | 2018-10-17 17:30:18     | 


*/
-- #---PRODUCT ------------
SELECT * FROM Products LIMIT 10 ;

SELECT COUNT(DISTINCT(product_category_name)) category
FROM products;

SELECT MAX(product_photos_qty), MIN(product_photos_qty)
FROM products;
SELECT MAX(product_weight_g), MIN(product_weight_g)
FROM products;



SELECT COUNT(*) FROM products 
		WHERE product_category_name IS NULL;                                             --610 NULL for product_category
SELECT COUNT(*) FROM products 
		WHERE product_description_lenght IS NULL;                                        --610 NULL for productdescription
SELECT COUNT(*) FROM products 
		WHERE product_photos_qty IS NULL;                                                --610 NULL for productphotos


SELECT * FROM products 
	WHERE product_weight_g = 0;
UPDATE products 
	SET product_weight_g = NULL
	WHERE product_weight_g = 0;



/*
 1.  73 different categories available in category, 610 Null values.
 2.  MAXIMUM 20 photos for a products and at least a photo.
 3.  40Kg is the maximum weighted product in data. while some products also have 0 weight
 		“cama_mesa_banho” = Bed, Table & Bath (home linen category)
	REPLACING IT with null;
*/

-- #---TRANSACTIONS ------------
SELECT * FROM transactions LIMIT 10;

SELECT COUNT(*) FROM transactions
WHERE payment_sequential IS NULL;                                              --0 NULL for payment_sequential

SELECT DISTINCT(payment_type) 
		FROM transactions;
SELECT COUNT(*) FROM transactions                                            
		WHERE payment_type IS NULL;
SELECT COUNT(*) FROM transactions                                              --0 NULL payemnt_type
		WHERE payment_type ='credit_card';

SELECT payment_installments, COUNT(*) AS inst_count
		FROM transactions 
		GROUP BY payment_installments
		ORDER BY payment_installments;
SELECT COUNT(*) FROM transactions                                            
		WHERE payment_installments = 0;

SELECT * FROM transactions
		WHERE payment_value = 0;
SELECT MAX(payment_value),
		MIN(payment_value) FROM transactions;
		
/*
Sequence representing cases where an order is paid using more than one payment method.
---#-Payment type summary
"not_defined" = 3
"boleto"      = 19784
,"debit_card" = 1529
"voucher",    = 5775
"credit_card" = 76795

----Installments summary
- People had opted for 0-24 installments . [* Fun-Fact : NONE of them ever opted for 19 installments]
0  =	2
1  =	52546
2  =	12413
3  =	10461
4  =	7098
5  =	5239
6  =	3920
7  =	1626
8  =	4268
9  =	644
10  =	5328
11  =	23
12  =	133
13  =	16
14  =	15
15  =	74
16  =	5
17  =	8
18  =	27
20  =	17
21  =	3
22  =	1
23  =	1
24  =	18

----Payment Value summary

There were 9 transactions where payment value is been 0. (6 of those payment were made by
vouchers , 3 was not_defined)
MAX payment value ever been paid is 136664.08 Reais.
*/

---#-SELLERS-------------
SELECT * FROM sellers LIMIT 10;

SELECT seller_city, COUNT(*) 
	FROM sellers 
	GROUP BY seller_city
	ORDER BY COUNT(*) DESC LIMIT 5;

SELECT seller_state, COUNT(*) 
	FROM sellers 
	GROUP BY seller_state
	ORDER BY COUNT(*) DESC LIMIT 5;
/*
TOP 5 Cities with Highest Number of Sellers
"sao paulo"	        694
"curitiba"      	127
"rio de janeiro"	96
"belo horizonte"	68
"ribeirao preto"	52

TOP 5 states with Highest Number of Sellers
"SP"	1849
"PR"	349
"MG"	244
"SC"	190
"RJ"	171
*/

55---#-REVIEWS-------------
SELECT * FROM reviews LIMIT 10;

SELECT 
    review_score, 
    COUNT(*) AS count, 
    ROUND((COUNT(*)::numeric / 99224) * 100 ,2) AS percent_distribution
FROM reviews
GROUP BY review_score
ORDER BY review_score;

SELECT COUNT(*) FROM reviews
		WHERE review_score IS NULL;

SELECT COUNT(*) FROM reviews
		WHERE review_comment_message IS NOT NULL;
		
/*
Distribution among review score
1	11424	11.51
2	3151	3.18
3	8179	8.24
4	19142	19.29
5	57328	57.78

| review_score | count | percent_distribution (%) |
| ------------ | ----- | ------------------------ |
| 1            | 11424 | 11.51                    |
| 2            | 3151  | 3.18                     |
| 3            | 8179  | 8.24                     |
| 4            | 19142 | 19.29                    |
| 5            | 57328 | 57.78                    |

40977 Non-null review-messages while more than 50000 are null;
*/
--===============================================================================
--   					EXPLORATORY DATA ANALYSIS
--===============================================================================
SELECT * FROM customers LIMIT 10;
SELECT * FROM orders LIMIT 10;
SELECT * FROM order_details LIMIT 10;
SELECT * FROM transactions LIMIT 10;
SELECT * FROM products LIMIT 10;
SELECT * FROM sellers LIMIT 10;
SELECT * FROM reviews LIMIT 10;

SELECT COUNT(DISTINCT(customer_id)) FROM order_details;

DROP MATERIALIZED VIEW IF EXISTS master ;

CREATE MATERIALIZED VIEW master AS  
SELECT t1.customer_id,
		t2.order_id,
		t3.order_item_id,
		t3.product_id,
		t3.seller_id,
		t1.customer_unique_id,
		t4.product_category_name AS category,
		t4.product_description_lenght,
		t4.product_photos_qty,
		t4.product_weight_g,
		t5.seller_city,
		t5.seller_state,
		t3.price,
		t3.freight_value,
		t1.customer_city,
		t1.customer_state,
		t2.order_status,
		t2.order_purchase_timestamp,
		t2.order_approved_at,
		t2.order_delivered_carrier_date,
		t2.order_delivered_customer_date,
		t2.order_estimated_delivery_date,
		t3.shipping_limit_date
		FROM customers t1
JOIN order_details t2 ON t1.customer_id = t2.customer_id
JOIN orders t3        ON t2.order_id	= t3.order_id
JOIN products t4      ON t3.product_id  = t4.product_id
JOIN sellers t5       ON t3.seller_id   = t5.seller_id;
-----------------------------------------------------------------
SELECT * FROM master limit 5;

SELECT MAX(price), MIN(price),														
		ROUND(AVG(price::INT),2) AS avg_price,
		ROUND(STDDEV(price)) AS deviation,
    	ROUND(VARIANCE(price)) AS variance,
	    PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY price) AS Q1,
	    PERCENTILE_CONT(0.5)  WITHIN GROUP (ORDER BY price) AS median,
	    PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY price) AS Q3
		FROM master;
		
SELECT * FROM master 
	WHERE price = 6735;
SELECT * FROM master 
	WHERE price = 0.85;
	

SELECT *
FROM (
    SELECT 
        PERCENTILE_CONT(0.25) WITHIN  GROUP (ORDER BY price) AS Q1,
        PERCENTILE_CONT(0.5)  WITHIN GROUP (ORDER BY price) AS median,
        PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY price) AS Q3
    FROM master
) t
JOIN master m ON TRUE
WHERE 
    m.price < t.Q1 - 1.5 * (t.Q3 - t.Q1)
    OR
    m.price > t.Q1 + 1.5 * (t.Q3 - t.Q1);
/* 
costliest product price : 6735 RIAL (utilidades_domesticas, 489ae2aa008f021502940f251d4cce7f    )
cheepest  product price : 0.85 RIAL
Avg price 				: 120.86 RIAL
Deviation b/w prices    : 184 RIAL
VARIANCE                : 33721 RIAL
25% of the prices       < 39.9 RIAL
50% of the price 		< 74.9 RIAL 
75% of the price        < 134.9 RIAL

POSSIBLE outliers by IQR and Z-scores : 16640 price fall out of -3 to +3 std.
*/

SELECT category, MAX(price),
				 MIN(price),
		 ROUND(AVG(price::INT),2) AS avg_price,
		ROUND(STDDEV(price::INT),2) AS deviation,
		ROUND(VARIANCE(price::INT)) AS variance,
		PERCENTILE_CONT(0.25) WITHIN GROUP(ORDER BY price) AS q1,
		PERCENTILE_CONT(0.5) WITHIN GROUP  (ORDER BY price) AS median,
		PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY price) AS q3
		FROM master
		GROUP BY category
		HAVING AVG(price::INT) > 120.86  
		ORDER BY q3 DESC, deviation DESC, max DESC;

/* 
There are such 32 categories out of 74 which has avg more than the whole.
Where pcs (perhaps miscellaneous category) have 75% of their prices more than 1340 with having
the maximum price 6729 RIAL amd min 34.5 RIAL with the avg price of 1098.34
IN ALL THESE CATEGORIES DATA VARIES ALOT. (446919 is the variance of pcs)
*/

SELECT order_status, total_items, COUNT(*) AS num_orders
FROM (
    SELECT order_status ,order_id, COUNT(*) AS total_items
    FROM master
    GROUP BY order_id, order_status
) t
GROUP BY total_items, order_status
HAVING order_status = 'delivered'
ORDER BY total_items;
/*
number of items bought and delivered together :
1	86843
2	7392
3	1306
4	495
5	193
6	191
7	22
8	8
9	3
10	8
11	4
12	5
13	1
14	2
15	2
20	2
21	1
*/
SELECT * FROM master LIMIT 5; 

SELECT seller_id, COUNT(DISTINCT customer_unique_id) AS number_of_customers
FROM master
WHERE order_status 
GROUP BY seller_id
ORDER BY number_of_customers;


SELECT seller_id, COUNT(DISTINCT customer_unique_id) AS number_of_customers
FROM master
GROUP BY seller_id
HAVING  COUNT(DISTINCT customer_unique_id) < 5
ORDER BY number_of_customers;

WITH dup_check AS (
    SELECT 
        seller_id,
        customer_unique_id,
        COUNT(*) AS cnt
    FROM master
    GROUP BY seller_id, customer_unique_id
)
SELECT *
FROM dup_check
WHERE cnt > 1
ORDER BY cnt DESC;

/*
Number of unique customers served by sellers
Seller IDS : (6560211a19b47992c3666cc44a7e94c0) : 1824 served the most number of customers 
			(4a3ca9315b744ce9f8e9374361493884) : 1729
			(cc419e0650a3c5ba77189a1882b7556a) : 1657
			(955fee9216a65b617aa5c0531780ce60) : 1282
			(da8622b14eb17ae2831f4ac5b9dab84a) : 1275

While there are 1303 such customers who had sold their products to less than 5 people.

Seller IDs : (53243585a1d6dc2643021fd1853d8905) : 24 times (max) served a single customer (c8460e4251689ba205045f3ea17884a1) 
			 (2709af9587499e95e803a6498a5a56e9) : 21 times 								  (4546caea018ad8c692964e3382debd19)
			 (8e6d7754bc7e0f22c96d255ebda59eba)	: 20 times								  (c402f431464c72e27330a67f7b94d4fb)

*/
SELECT seller_id, product_id, category, count(product_id) AS cnt
		FROM master 
		GROUP BY product_id,seller_id , category
		ORDER BY cnt DESC;

/*
##Which customer bought which product the most times (within a category)?

| customer_unique_id               | product_id                       | category               | cnt |
| -------------------------------- | -------------------------------- | ---------------------- | --- |
| c8460e4251689ba205045f3ea17884a1 | e7cc48a9daff5436f63d3aad9426f28b | telefonia              | 24  |
| 698e1cf81d01a3d389d96145f7fa6df8 | 9571759451b1d780ee7c15012ea109d4 | automotivo             | 20  |
| c402f431464c72e27330a67f7b94d4fb | ee3d532c8a438679776d222e997606b3 | informatica_acessorios | 20  |
| 0f5ac8d5c31de21d2f25e24be15bbffb | 89b190a046022486c635022524a974a8 | moveis_decoracao       | 15  |
| 11f97da02237a49c8e783df6af50e8e  | 37eb69aca8718e843d897aa7b82f462d | ferramentas_jardim     | 15  |


## Which seller sold which product the most times (within a category) ?

| seller_id                        | product_id                       | category           | cnt |
| -------------------------------- | -------------------------------- | ------------------ | --- |
| 955fee9216a65b617aa5c0531780ce60 | aca2eb7d00ea1a7b8ebd4e68314663af | moveis_decoracao   | 527 |
| 1f50f920176fa81dab994f9023523100 | 422879e10f46682990de24d770e7f83d | ferramentas_jardim | 484 |
| 4a3ca9315b744ce9f8e9374361493884 | 99a4788cb24856965c36a24e339b6058 | cama_mesa_banho    | 482 |
| 1f50f920176fa81dab994f9023523100 | 389d119b48cf3043d311335e499d9c6b | ferramentas_jardim | 392 |
| 1f50f920176fa81dab994f9023523100 | 368c6c730842d78016ad823897a372db | ferramentas_jardim | 388 |

*/
SELECT CORR(product_description_lenght,price) AS des_dep,
	   CORR(product_photos_qty,price) AS photo_dep,
	   CORR (product_weight_g, price) AS weight_dep
FROM master;
/*
des_dep = 0.198 -> very weak positive correlation between description length and price
photo_dep = 0.052 -> almost no correlation between number of photos and price
weight_dep = 0.338 -> weak correlation between weight and price

Longer descriptions slightly relate to higher prices (but not strongly)
More photos basically don’t affect price
Weight of products does slightly relates with price but not that much.
*/
SELECT * FROM master LIMIT 5;
SELECT CORR(price, freight_value) FROM master;      --  0.41 correletaion coeffecient means freight_value is slightly correlated with price

--#--#---DELIVERY ANALYSIS
DROP VIEW IF EXISTS time_data; 
CREATE VIEW time_data AS
			SELECT 
			    ROUND(EXTRACT(EPOCH FROM (order_approved_at - order_purchase_timestamp)) / 60) AS approval_period, 
				ROUND(EXTRACT(EPOCH FROM (order_delivered_carrier_date -order_approved_at))/60) AS Operational_period,
				ROUND(EXTRACT(EPOCH FROM(order_delivered_customer_date - order_delivered_carrier_date))/60) AS delivery_period,
				ROUND(EXTRACT(EPOCH FROM(order_estimated_delivery_date -order_delivered_customer_date))/60) AS est_difference,
				EXTRACT(EPOCH FROM(order_estimated_delivery_date -shipping_limit_date))/60 AS buffer_period,
				EXTRACT(EPOCH FROM(shipping_limit_date -order_delivered_customer_date))/60 AS remaining_time,
				ROUND(EXTRACT(EPOCH FROM (order_delivered_customer_date -order_approved_at))/60) AS transition_period 	
			FROM master 
			WHERE order_status = 'delivered';


--#Approval 
SELECT ROUND(AVG(approval_period)) AS avg_time,
	   PERCENTILE_CONT(0.99) WITHIN GROUP (ORDER BY approval_period) 
FROM time_data;

SELECT category , 
		ROUND(AVG(EXTRACT(EPOCH FROM (order_approved_at - order_purchase_timestamp)) / 60)) AS avg_approval_cat
		FROM master
		WHERE order_status = 'delivered'
		GROUP BY category
		ORDER BY avg_approval_cat ;
		
SELECT order_item_id , 
		ROUND(AVG(EXTRACT(EPOCH FROM (order_approved_at - order_purchase_timestamp)) / 60)) AS avg_approval_qty
		FROM master
		WHERE order_status = 'delivered'
		GROUP BY order_item_id
		ORDER BY avg_approval_qty DESC;


/*
1. Platform take almost 631 minutes/10.5 hours to approve a order
2. 75% of orders are approved within ~15 hours, remaining 25% take more than 15 hours.
3. 90% of orders are approved within ~35 hours, remaining 10% take more than 35 hours.
4. Almost 1% of orders take ~90 hours.
5. Categories that take most time to approve
"cine_foto"								1135 minutes 
"artes_e_artesanato"					1081 minutes
"seguros_e_servicos"					1076 minutes
"agro_industria_e_comercio"		    	1064 minutes
"sinalizacao_e_seguranca"				1009 minutes

6. Categories that gets early approval
"la_cuisine"							250 minutes
"fashion_roupa_masculina"				428 minutes
"fashion_calcados"						433 minutes
"moveis_colchao_e_estofado"				434 minutes
"construcao_ferramentas_ferramentas"	456 minutes

7. Reasonably if the products are few they took less time and more took much time.
1-item 	 619 minutes
2-item   687 minutes
3-item	 785 minutes

29-item	 1446 minutes
19-item	 1781 minutes
19-item	 1781 minutes
*/

--#Operational Period 
SELECT ROUND(AVG(operational_period)) AS avg_time,
	   PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY operational_period) AS q3
FROM time_data


SELECT category , 
		ROUND(AVG(EXTRACT(EPOCH FROM (order_delivered_carrier_date -order_approved_at)) / 60)) AS avg_operational_cat
		FROM master
		WHERE order_status = 'delivered'
		GROUP BY category
		ORDER BY avg_operational_cat;

SELECT	ROUND(AVG(EXTRACT(EPOCH FROM (order_delivered_carrier_date -order_purchase_timestamp)) / 60)) AS time_to_ship
		FROM master

SELECT category , 
		ROUND(AVG(EXTRACT(EPOCH FROM (order_delivered_carrier_date -order_purchase_timestamp)) / 60)) AS avg_operational_cat
		FROM master
		GROUP BY category
		ORDER BY avg_operational_cat ;
/*
1. Platform take almost 4097 minutes/69 hours to ship the product after approving a order.
2. 75% of orders after approval shipped in 5232 minutes/87 hours, remaining 25% take more than 87 hours.

3. categories that takes more time in shippment 
"moveis_escritorio"			14792 minutes
"fashion_calcados"			7552 minutes
"fashion_roupa_masculina"	6625 minutes
"fashion_roupa_feminina"	5907 minutes
"moveis_quarto"				5855 minutes

4. catefories that ships shortly after approval 
"seguros_e_servicos"							1317 minutes
"la_cuisine"									1865 minutes
"portateis_cozinha_e_preparadores_de_alimentos"	1932 minutes

5. 4738 minutes / 78 hours : to ship product after purchase.
6. "la_cuisine"	 gets early shippment in 2115 minutes 35 hours While
"moveis_escritorio" took almost 10 days.
*/

SELECT ROUND(AVG(delivery_period)) AS avg_time,
	   PERCENTILE_CONT(0.9) WITHIN GROUP (ORDER BY delivery_period) AS q3
FROM time_data;

SELECT category , 
		ROUND(AVG(EXTRACT(EPOCH FROM (order_delivered_customer_date - order_delivered_carrier_date)) / 62400)) AS avg_deli_cat
		FROM master
		WHERE order_status = 'delivered'
		GROUP BY category
		ORDER BY avg_deli_cat DESC;


SELECT	ROUND(AVG(EXTRACT(EPOCH FROM (order_delivered_customer_date -order_purchase_timestamp)) / 62400)) AS total_time_to_deliver
		FROM master
		WHERE order_status = 'delivered';

SELECT category , 
		ROUND(AVG(EXTRACT(EPOCH FROM (order_delivered_customer_date -order_purchase_timestamp)) / 62400)) AS avg_operational_cat
		FROM master
		WHERE order_status = 'delivered'
		GROUP BY category
		ORDER BY avg_operational_cat;

SELECT customer_state , 
		ROUND(AVG(EXTRACT(EPOCH FROM (order_delivered_customer_date -order_purchase_timestamp)) / 62400)) AS avg_delivery_state
		FROM master
		WHERE order_status = 'delivered'
		GROUP BY customer_state
		ORDER BY avg_delivery_state;
/*
1. Logistics department take avg of 9 days to deliver the product after shipping a order.
2. 75% of orders after shipping reaches to customers in 11 days, remaining 25% take more than 11 days.
3. 90% of orders after shipping reaches to customers in 18 days, remaining 10% take more than 18 days.

4.  categories that takes more time to deliver 
"seguros_e_servicos"			19 Days
"casa_conforto_2"				17 Days
"artigos_de_natal"				17 Days
"moveis_colchao_e_estofado"		16 Days
"ferramentas_jardim"			15 Days

5. 4. catefories that delivers shortly after  shippment
"artes_e_artesanato"		5 Days
"livros_importados"			7 Days
"pc_gamer"					9 Days

6. Avg 17 days to get deliver the product completly. 
7. Categories thank takes most time to get deliver after purchase :
"moveis_escritorio"			29 Days
"artigos_de_natal"			22 Days
"fashion_calcados"			21 Days
"seguros_e_servicos"		21 Days
"casa_conforto_2"			20 Days

8. Categories that take least time to get delivered .
"artes_e_artesanato"							8 Days
"portateis_cozinha_e_preparadores_de_alimentos"	11 Days
"la_cuisine"									11 Days
"livros_importados"								11 Days
"fashion_roupa_infanto_juvenil"					12 Days

9. IN which states product reaches in delay
"AP"	39 Days
"RR"	39 Days
"AM"	37 Days
"AL"	34 Days
"PA"	33 Days

10. States in which delivery is comparatively fast
"SP"	12 Days
"MG"	17 Days
"PR"	17 Days
"DF"	18 Days
"GO"	21 Days
*/
--#Estimation difference 
SELECT * FROM time_data 
WHERE est_difference <= 0 ;

SELECT ROUND(AVG(est_difference)) AS est_diff,
	   PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY approval_period) 
FROM time_data
WHERE est_difference > 0;


SELECT category , 
		ROUND(AVG(EXTRACT(EPOCH FROM (order_estimated_delivery_date -order_delivered_customer_date)) / 62400)) AS avg_est_cat
		FROM master
		WHERE order_status = 'delivered'
		GROUP BY category
		ORDER BY avg_est_cat ;

SELECT category , 
		ROUND(AVG(EXTRACT(EPOCH FROM (order_estimated_delivery_date -order_purchase_timestamp)) / 62400)) AS estimation
		FROM master
		WHERE order_status = 'delivered'
		GROUP BY category
		ORDER BY estimation DESC ;

SELECT customer_state , 
		ROUND(AVG(EXTRACT(EPOCH FROM (order_estimated_delivery_date -order_purchase_timestamp)) / 62400)) AS estimation
		FROM master
		WHERE order_status = 'delivered'
		GROUP BY customer_state
		ORDER BY estimation;
		

/*
1. 8716 times product delivered before the estimated time. 
2. Otherwise most products take more 15 days. 
3. Category that take most time more than estimaed 
"seguros_e_servicos"			23 Days
"la_cuisine"					22 Days
"cds_dvds_musicais"				22 Days
"fashion_roupa_infanto_juvenil"	21 Days
"artigos_de_festas"				20 Days

4. categories that takes least time than estimated
"artes_e_artesanato"							8 Days
"moveis_colchao_e_estofado"						9 Days
"casa_conforto_2"								11 Days
"portateis_cozinha_e_preparadores_de_alimentos"	12 Days
"pc_gamer"										12 Days

5. Categories stimated early to be reached till customers
"artes_e_artesanato"							16 Days
"pc_gamer"										23 Days
"portateis_cozinha_e_preparadores_de_alimentos"	24 Days
"alimentos"										26 Days
"livros_importados"								26 Days

6.Categories expected to be reached late :
"moveis_escritorio"								44 Days
"seguros_e_servicos"							43 Days
"fashion_calcados"								41 Days
"market_place"									37 Days
"telefonia_fixa"								37 Days

7. States that were estimated till the products will reach in delay
"RR"	64 Days
"AM"	63 Days
"AP"	63 Days
"AC"	57 Days
"RO"	54 Days
8. States that were estimated till the products will reach in no delay/less delay
"SP"	27 Days
"DF"	34 Days
"PR"	34 Days
"MG"	34 Days
"ES"	35 Days
*/
--PRICE ANALYSIS
SELECT * FROM MASTER LIMIT 5;

SELECT customer_state, ROUND(SUM(price))
FROM master
WHERE order_status = 'delivered'
GROUP BY customer_state
ORDER BY 2 ;

SELECT category, ROUND(SUM(price))
FROM master
WHERE order_status = 'delivered'
GROUP BY category
ORDER BY 2 ;

SELECT seller_city, ROUND(SUM(price))
FROM master
WHERE order_status = 'delivered'
GROUP BY seller_city
ORDER BY 2 DESC ;

SELECT product_id, COUNT(*) ,ROUND(SUM(price))
FROM master
WHERE order_status = 'delivered'
GROUP BY 1
ORDER BY 2 DESC, 3 DESC ;


SELECT SUM(freight_value) FROM master 
WHERE order_status = 'delivered';

SELECT order_status , ROUND(SUM(price))
FROM master 
GROUP BY 1
ORDER BY 2 DESC;

SELECT SUM(price + freight_value) FROM master 
WHERE order_status ='delivered';

/*
1' Total Realized Revenue by State
"SP"	5067633 RIAL
"RJ"	1759651 RIAL
"MG"	1552482 RIAL
"RS"	728897 RIAL
"PR"	666064 RIAL
2. Bottom 3 :
"RR"	7057 RIAL
"AP"	13375 RIAL
"AC"	15931 RIAL

3. Top 5 category which had most sale
"beleza_saude"				1233132 RIAL
"relogios_presentes"		1166177 RIAL
"cama_mesa_banho"			1023435 RIAL
"esporte_lazer"				954853 RIAL
"informatica_acessorios"	888725 RIAL

4. categories with least sale
"seguros_e_servicos"			283 RIAL
"fashion_roupa_infanto_juvenil"	520 RIAL
"cds_dvds_musicais"				730 RIAL
"casa_conforto_2"				760 RIAL
"flores"						1110 RIAL

5. Sellers FROM these city sells most
"sao paulo"						2628635 RIAL
"ibitinga"						614836 RIAL
"curitiba"						458812 RIAL
"rio de janeiro"				342342 RIAL
"guarulhos"						318218 RIAL

6. overall Freight value paid by cumstomers when order was delivered : 2198275 RIAL
7. "delivered"	13221498 (132million RIAL)
	"shipped"	150937    (150k RIAL)

| Rank | PRODUCT ID                       | count   | SUM     |
| ---- | -------------------------------- | ------: | ------: |
| 1    | aca2eb7d00ea1a7b8ebd4e68314663af |     520 |   37104 |
| 2    | 422879e10f46682990de24d770e7f83d |     484 |   26577 |
| 3    | 99a4788cb24856965c36a24e339b6058 |     477 |   42050 |
| 4    | 389d119b48cf3043d311335e499d9c6b |     390 |   21337 |
| 5    | 368c6c730842d78016ad823897a372db |     388 |   21057 |


8. 15,419,773 RIAL were paid by customers as total_bill when the order is delivered.	
*/
---# Chronological Revenue Analysis (Year-Month Breakdown)
SELECT DATE_PART('YEAR',order_purchase_timestamp), 
ROUND(SUM(price)) AS total_sale
FROM master
WHERE order_status = 'delivered' 
GROUP BY DATE_PART('YEAR',order_purchase_timestamp),EXTRACT(YEAR FROM order_purchase_timestamp)
ORDER BY EXTRACT(YEAR FROM order_purchase_timestamp);


SELECT TO_CHAR(order_purchase_timestamp,'MONTH'), 
ROUND(SUM(price)) AS total_sale
FROM master
WHERE order_status = 'delivered' 
GROUP BY TO_CHAR(order_purchase_timestamp,'MONTH'),EXTRACT(MONTH FROM order_purchase_timestamp)
ORDER BY EXTRACT(MONTH FROM order_purchase_timestamp);
------
SELECT TO_CHAR(order_purchase_timestamp,'MONTH'), 
ROUND(SUM(price)) AS total_sale
FROM master
WHERE order_status = 'delivered' 
GROUP BY TO_CHAR(order_purchase_timestamp,'MONTH'),EXTRACT(MONTH FROM order_purchase_timestamp)
ORDER BY EXTRACT(MONTH FROM order_purchase_timestamp);
-------
SELECT 
    EXTRACT(YEAR FROM order_purchase_timestamp) AS sale_year,
    TO_CHAR(order_purchase_timestamp, 'MONTH') AS sale_month,
    ROUND(SUM(price)) AS total_sale
FROM master
WHERE order_status = 'delivered'
GROUP BY 1, 2, EXTRACT(YEAR FROM order_purchase_timestamp), EXTRACT(MONTH FROM order_purchase_timestamp)
ORDER BY 1, EXTRACT(MONTH FROM order_purchase_timestamp);
------
WITH MonthlySales AS (
    SELECT 
        EXTRACT(YEAR FROM order_purchase_timestamp) AS sale_year,
        EXTRACT(MONTH FROM order_purchase_timestamp) AS sale_month,
        ROUND(SUM(price)) AS total_sale
    FROM master
    WHERE order_status = 'delivered'
    GROUP BY 1, 2
)
SELECT 
    sale_year,
    sale_month,
    total_sale,
    ROUND((total_sale - LAG(total_sale) OVER (ORDER BY sale_year, sale_month)) 
      / NULLIF(LAG(total_sale) OVER (ORDER BY sale_year, sale_month), 0) * 100) AS mom_growth_pct,
    ROUND((total_sale - LAG(total_sale, 12) OVER (ORDER BY sale_year, sale_month)) 
      / NULLIF(LAG(total_sale, 12) OVER (ORDER BY sale_year, sale_month), 0) * 100) AS yoy_growth_pct
FROM MonthlySales
ORDER BY sale_year, sale_month;


/*
YEAR ON YEAR SALES :
2016	40471
2017	5962902
2018	7218125

MONTH ON TOTAL SALES :

"JANUARY  "	1036443
"FEBRUARY "	1060661
"MARCH    "	1312555
"APRIL    "	1314204
"MAY      "	1466883 (#MAX)
"JUNE     "	1278001
"JULY     "	1349558	 (3rd)
"AUGUST   "	1393276  (2nd)
"SEPTEMBER"	607535
"OCTOBER  "	688573
"NOVEMBER "	987765
"DECEMBER "	726044

EVERY MONTH ANALYSIS
2016	"SEPTEMBER"	135
2016	"OCTOBER  "	40325
2016	"DECEMBER "	11
2017	"JANUARY  "	111798
2017	"FEBRUARY "	234223
2017	"MARCH    "	359199
2017	"APRIL    "	340670
2017	"MAY      "	489338
2017	"JUNE     "	421923
2017	"JULY     "	481605
2017	"AUGUST   "	554700
2017	"SEPTEMBER"	607400
2017	"OCTOBER  "	648248
2017	"NOVEMBER "	987765
2017	"DECEMBER "	726033
2018	"JANUARY  "	924645
2018	"FEBRUARY "	826437
2018	"MARCH    "	953356
2018	"APRIL    "	973534
2018	"MAY      "	977545
2018	"JUNE     "	856078
2018	"JULY     "	867953
2018	"AUGUST   "	838577


GROWTH ---

| sale_year | sale_month | total_sale | mom_growth_pct | yoy_growth_pct |
| --------- | ---------- | ---------- | -------------- | -------------- |
| 2016      | 9          | 135        | –              | –              |
| 2016      | 10         | 40325      | 29770          | –              |
| 2016      | 12         | 11         | -100           | –              |
| 2017      | 1          | 111798     | 1016245        | –              |
| 2017      | 2          | 234223     | 110            | –              |
| 2017      | 3          | 359199     | 53             | –              |
| 2017      | 4          | 340670     | -5             | –              |
| 2017      | 5          | 489338     | 44             | –              |
| 2017      | 6          | 421923     | -14            | –              |
| 2017      | 7          | 481605     | 14             | –              |
| 2017      | 8          | 554700     | 15             | –              |
| 2017      | 9          | 607400     | 10             | –              |
| 2017      | 10         | 648248     | 7              | 480084         |
| 2017      | 11         | 987765     | 52             | 2350           |
| 2017      | 12         | 726033     | -26            | 6600200        |
| 2018      | 1          | 924645     | 27             | 727            |
| 2018      | 2          | 826437     | -11            | 253            |
| 2018      | 3          | 953356     | 15             | 165            |
| 2018      | 4          | 973534     | 2              | 186            |
| 2018      | 5          | 977545     | 0              | 100            |
| 2018      | 6          | 856078     | -12            | 103            |
| 2018      | 7          | 867953     | 1              | 80             |
| 2018      | 8          | 838577     | -3             | 51             |

*/

--#-Transactions----
SELECT COUNT(DISTINCT(order_id)) FROM transactions;
SELECT COUNT(order_id) FROM order_details ;

DROP VIEW IF EXISTS payment;
CREATE VIEW payment AS
(SELECT o.order_id,
	   o.customer_id,
	   o.order_status,
	   o.order_purchase_timestamp,
	   t.payment_type,
	   t.payment_installments,
	   t.payment_value
FROM order_details o  
LEFT JOIN transactions t
ON o.order_id = t.order_id);

SELECT * FROM payment LIMIT 5;

SELECT 
    payment_type,
    ROUND(SUM(payment_value)) AS total_value,
    ROUND(
        (SUM(payment_value) * 100
        / SUM(SUM(payment_value)) OVER ())::NUMERIC,2 ) AS percentage
FROM payment
WHERE order_status = 'delivered' AND payment_value IS NOT NULL
GROUP BY 1
ORDER BY 2 DESC;
------
SELECT 
    payment_installments,    
    ROUND(SUM(payment_value)) AS total_value,
    ROUND(
        ( SUM(payment_value) * 100.0 
            / SUM(SUM(payment_value)) OVER ()
        )::NUMERIC, 
        2) AS percentage_value,
 ROUND((COUNT(payment_installments) * 100.0 
            / SUM(COUNT(payment_installments)) OVER ())::NUMERIC,2) AS percentage_count
FROM payment
WHERE order_status = 'deliverd' 
  AND payment_value IS NOT NULL
GROUP BY 1
ORDER BY 2 DESC;
---


/*
# FILTER : WHEN THE ORDER IS DELIVERED
1. Most of payments were made via 
Credit card > boleto (regional payment) > voucher > debit_card
"credit_card"		12101095 RIAL		 78.46%
"boleto"			2769933 RIAL	     17.96%
"voucher"			343013 RIAL			 2.22%
"debit_card"		208421 RIAL			 1.35%

2. Most of payment (36%) was made in a single installments 
Whereas second favorite installment type is 10 installments where 
the 13.71% of the total payment happens.
| Payment Installments | Total Value | % of Value | % of Count |
| -------------------- | ----------: | ---------: | ---------: |
| 1                    |   5,688,328 |     36.88% |     50.55% |
| 10                   |   2,114,268 |     13.71% |      5.11% |
| 2                    |   1,528,582 |      9.91% |     11.98% |
| 3                    |   1,443,288 |      9.36% |     10.09% |
| 8                    |   1,266,802 |      8.21% |      4.10% |

Single installment dominates usage (50%+) but contributes ~37% revenue,
Higher installments (like 10) have low usage but high value contribution
fewer users → bigger transactions
*/

-- FILTER: canceled
/*
installments where payment was canceled most of them was done by credit card : 54.53% 
*/
DROP VIEW IF EXISTS reivew_v;
CREATE VIEW review_v AS
(SELECT o.order_id,
	   o.order_status,
	   r.review_score,
	   r.review_comment_message,
	   r.review_creation_date,
	   r.review_answer_timestamp
FROM order_details o 
LEFT JOIN reviews r
ON o.order_id = r.order_id
LEFT JOIN ;
	   
SELECT ,order_status,ROUND(AVG(review_score),2) FROM review_v 
GROUP BY 1
ORDER BY 2 DESC

SELECT * FROM review_v LIMIT 5;

/*
FOR the deliverd order average rating was 4.16 
and FOR the canceled order it was 1.81
*/


SELECT * FROM payment limit 5;
SELECT * FROM review_v limit 5;
SELECT *  FROM master LIMIT 5;
SELECT * FROM customers LIMIT 5;
SELECT * FROM products LIMIT 5;
SELECT * FROM orders LIMIT 5;
SELECT * FROM order_details LIMIT 5;
SELECT * FROM transactions LIMIT 5;
SELECT * FROM sellers LIMIT 5;
SELECT * FROM reviews LIMIT 5;    

--==========================================================================================================
/*
INSIGHTS :
1. The business is not evenly distributed — it relies heavily on urban purchasing power.
			Top cities: Sao Paulo, Rio de Janeiro, Belo Horizonte, Brasilia
			Top state: SP (Sao Paulo) dominates both customer count and revenue

2. Pricing is not driven by product metadata, but rather by category, brand positioning, and demand.

3. Customers prefer low-risk, single-product purchases, suggesting cautious buying behavior.
			Most orders contain only 1 item (~86,000+),
			Multi-item orders are rare
			
4. Most users prefer simple payments ,but high-value transactions use installments, 
indicating credit-driven purchasing for expensive items

5. Marketplace follows a power-law distribution:
			Few dominant sellers and many low-activity sellers

6. Revenue is highly skewed, with a few categories generating most of the income.

7. Logistics efficiency varies heavily by region and category, indicating infrastructure limitations.

8. Customer satisfaction is strongly tied to successful delivery. Failed orders drastically reduce ratings.

--============================================================================================================
*/
--++++++++++++++++++++++++++++++ THANK YOU FOR VISITING IT++++++++++++++++++++++++++++++++++++++++++++++++++--
