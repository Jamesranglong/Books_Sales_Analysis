-- Books sales analysis Project

-- Buissness Questions


-- Q1: Retrieve all books in the 'fiction' genre:

SELECT
    *
FROM
    books
WHERE
    genre = 'Fiction';


-- Q2: Find Books published after the year 1950

SELECT
    *
FROM
    books
WHERE 
    published_year > 1950;


-- Q3: List all customers from Canada

SELECT
    *
FROM
    customers
WHERE
    country = 'Canada';

-- Q4: Show orders placed in November 2023

SELECT
    *
FROM
    orders
WHERE
    order_date BETWEEN '2023-11-01' AND '2023-11-30'
ORDER BY    
    order_date ASC;



--Q5: Retrieve the total stocks of books available

SELECT
    SUM(stock) AS total_books
FROM
    books;


-- Q6: Find the details of the most expensive book

SELECT
    *
FROM
    books
ORDER BY
    price DESC
LIMIT 1;


-- Q7: show all customers who oredered more than 1 quantity of book

SELECT  
    *
FROM
    orders
WHERE
    quantity > 1
ORDER BY
    quantity DESC;



-- Q8: Retrive all orders where the total amount exceeds $20

SELECT
    *
FROM
    orders
WHERE  
    total_amount > 20
ORDER BY
    total_amount DESC;



-- Q9: list all genres Available in the Books table

SELECT
    DISTINCT genre
FROM
    books;


-- Q10: Find the book with the lowest stock

SELECT
    *
FROM
    books
ORDER BY
    stock ASC
LIMIT 1;



-- Q11: Calculate the total revenue generated from all orders

SELECT
    SUM(total_amount) AS total_revenue
FROM
    orders;


-- Q12: Retrieve the total number of books sold for each genre

SELECT
    b.genre,
    SUM(o.quantity) AS total_books_sold
FROM
    orders o
JOIN books b ON o.book_id = b.book_id
GROUP BY
    b.genre;


-- Q13: Find the average price of the book in the fantasy genre

SELECT
    genre,
    ROUND(AVG(price), 2) AS avg_price
FROM
    books
WHERE
    genre = 'Fantasy'
GROUP BY
    genre;



-- Q14: List customers who have placed at least 2 orders

SELECT
    c.customer_id,
    c.name,
    c.email,
    COUNT(o.order_id) AS total_orders
FROM
    customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.name,
    c.email
HAVING
    COUNT(o.order_id) >= 2
ORDER BY
    total_orders DESC;



-- Q15: Find the most Frequently Ordered Books

SELECT
    b.book_id,
    b.title,
    b.genre,
    COUNT(order_id) AS order_count
FROM
    orders o
JOIN books b ON o.book_id = b.book_id
GROUP BY
    b.book_id,
    b.title,
    b.genre
ORDER BY
    order_count DESC
LIMIT 
    10;


-- Q16: Show the top 3 most expensive books of the 'Fantasy' genre

SELECT
    *
FROM
    books
WHERE
    genre = 'Fantasy'
ORDER BY    
    price DESC
LIMIT   
    3;


-- Q17: Retrieve the total quantity of books sold by each author

SELECT 
    b.author,
    SUM(o.quantity) AS total_books_sold
FROM
    orders o
JOIN books b ON o.book_id = b.book_id
GROUP BY
    b.author;


-- Q18: List the cities where customers who spent over $100 are located

SELECT
    DISTINCT c.city,
    o.total_amount
FROM
    customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE
    o.total_amount > 100
ORDER BY
    o.total_amount DESC;


-- Q19: Find the top 10 customer who spend the most on orders

SELECT
    c.customer_id,
    c.name,
    SUM(o.total_amount) AS total_spend
FROM
    customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY
    c.name,
    c.customer_id
ORDER BY
    total_spend DESC
LIMIT 
    10;


-- Q20: Calculate the stock remaining after fullfulling all orders

SELECT
    b.book_id,
    b.title,
    b.stock,
    COALESCE(SUM(o.quantity), 0) AS order_quantity,
    b.stock - COALESCE(SUM(o.quantity), 0) AS remaining_quantity
FROM
    books b
LEFT JOIN orders o ON b.book_id = o.book_id
GROUP BY
    b.book_id
ORDER BY
    remaining_quantity DESC;






