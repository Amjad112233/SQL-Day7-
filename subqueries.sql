-- Products with above average price
SELECT product, price
FROM sales
WHERE price > (
    SELECT AVG(price) FROM sales
);

-- Customers who spent more than average
SELECT name
FROM customers
WHERE customer_id IN (
    SELECT customer_id 
    FROM orders 
    GROUP BY customer_id
    HAVING SUM(amount) > (
        SELECT AVG(amount) FROM orders
    )
);

-- Orders above average amount
SELECT *
FROM orders
WHERE amount > (
    SELECT AVG(amount) FROM orders
);

-- High value customers
SELECT customers.name, SUM(orders.amount) AS total_spent
FROM customers
INNER JOIN orders
ON customers.customer_id = orders.customer_id
GROUP BY customers.name
HAVING total_spent > (
    SELECT AVG(amount) FROM orders
);

-- Products above average price
SELECT product, price
FROM sales
WHERE price > (
    SELECT AVG(price) FROM sales
);

-- High value orders
SELECT *
FROM orders 
WHERE amount > (
    SELECT AVG(amount) FROM orders
);