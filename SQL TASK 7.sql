create database bike;
SELECT customer_id, first_name , last_name , email ,city FROM customers;
SELECT product_id, product_name, list_price FROM products;
SELECT product_name , list_price 
FROM products
WHERE list_price > 1000;
SELECT product_name , list_price
FROM products
ORDER BY list_price ASC;

SELECT product_name , list_price
FROM products
ORDER BY list_price DESC;
# Count total products
SELECT COUNT(*) AS total_products
FROM products
SELECT AVG(list_price) AS average_price
FROM products;
SELECT MIN(list_price) AS minimum_price,
	   MAX(list_price) AS maximum_price
FROM products;
-- INNER JOIN
SELECT * 
FROM order_items
INNER JOIN orders
	ON order_items.order_id = orders.order_id
    ;
-- LEFT JOIN
SELECT * 
FROM order_items
LEFT JOIN orders
	ON order_items.order_id = orders.order_id
    ;
  -- RIGHT JOIN
  SELECT * 
FROM order_items
RIGHT JOIN orders
	ON order_items.order_id = orders.order_id
    ;
-- JOINING MULTIPLE Table 
SELECT
    o.order_id,
    o.order_date,
    o.store_id,
    s.first_name,
    s.last_name,
    s.phone
FROM orders o
INNER JOIN staffs s
ON o.staff_id = s.staff_id
AND o.store_id = s.store_id;

-- AGGREGATE WITH GROUP BY

SELECT
    staff_id,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY staff_id;

SELECT
    CONCAT(s.first_name,' ',s.last_name) AS employee_name,
    COUNT(o.order_id) AS total_orders
FROM orders o
JOIN staffs s
ON o.staff_id = s.staff_id
GROUP BY employee_name
HAVING COUNT(o.order_id) > 200;