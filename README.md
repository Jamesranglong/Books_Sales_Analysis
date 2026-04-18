# 📚 Book_Sale_Analysis

A data analysis project built using **PostgreSQL** and **VS Code**, exploring a fictional
bookstore dataset of 500 books, 500 customers, and 499 orders to answer 20 real-world
business questions through structured SQL queries.

---

---

## 🛠️ Tools & Technologies

- **Database:** PostgreSQL
- **Editor:** Visual Studio Code (VS Code)
- **Language:** SQL

---

## 🗃️ Database Setup

### Step 1 — Create the Database

```sql
CREATE DATABASE OnlineBookstore;
```

### Step 2 — Connect to the Database

```sql
\c OnlineBookstore;
```

### Step 3 — Create the Tables

```sql
-- Books Table
DROP TABLE IF EXISTS Books;
CREATE TABLE Books (
    Book_ID        SERIAL PRIMARY KEY,
    Title          VARCHAR(100),
    Author         VARCHAR(100),
    Genre          VARCHAR(50),
    Published_Year INT,
    Price          NUMERIC(10, 2),
    Stock          INT
);

-- Customers Table
DROP TABLE IF EXISTS Customers;
CREATE TABLE Customers (
    Customer_ID SERIAL PRIMARY KEY,
    Name        VARCHAR(100),
    Email       VARCHAR(100),
    Phone       VARCHAR(15),
    City        VARCHAR(50),
    Country     VARCHAR(150)
);

-- Orders Table
DROP TABLE IF EXISTS Orders;
CREATE TABLE Orders (
    Order_ID     SERIAL PRIMARY KEY,
    Customer_ID  INT REFERENCES Customers(Customer_ID),
    Book_ID      INT REFERENCES Books(Book_ID),
    Order_Date   DATE,
    Quantity     INT,
    Total_Amount NUMERIC(10, 2)
);
```

### Step 4 — Import the CSV Data

```sql
\copy Books     FROM 'Books.csv'     DELIMITER ',' CSV HEADER;
\copy Customers FROM 'Customers.csv' DELIMITER ',' CSV HEADER;
\copy Orders    FROM 'Orders.csv'    DELIMITER ',' CSV HEADER;
```

---

## 🗄️ Dataset Overview

### 📖 Books — 500 Records

| Column | Data Type | Description |
|---|---|---|
| Book_ID | SERIAL PK | Unique identifier for each book |
| Title | VARCHAR(100) | Book title |
| Author | VARCHAR(100) | Author name |
| Genre | VARCHAR(50) | Genre category |
| Published_Year | INT | Year the book was published |
| Price | NUMERIC(10,2) | Price in USD ($5.07 – $49.98) |
| Stock | INT | Available inventory units |

**Genres available:** Fiction, Non-Fiction, Fantasy, Mystery, Romance, Biography, Science Fiction

---

### 👤 Customers — 500 Records

| Column | Data Type | Description |
|---|---|---|
| Customer_ID | SERIAL PK | Unique identifier for each customer |
| Name | VARCHAR(100) | Customer full name |
| Email | VARCHAR(100) | Contact email address |
| Phone | VARCHAR(15) | Phone number |
| City | VARCHAR(50) | City of residence |
| Country | VARCHAR(150) | Country of residence |

**Customers span across 215 unique countries worldwide.**

---

### 🛒 Orders — 499 Records

| Column | Data Type | Description |
|---|---|---|
| Order_ID | SERIAL PK | Unique identifier for each order |
| Customer_ID | INT FK | References the Customers table |
| Book_ID | INT FK | References the Books table |
| Order_Date | DATE | Date the order was placed |
| Quantity | INT | Number of books ordered |
| Total_Amount | NUMERIC(10,2) | Total value of the order in USD |

**Total Revenue across all orders: $75,628.70**

---


- One **Book** can appear in many **Orders**
- One **Customer** can place many **Orders**
- **Orders** acts as the junction table linking Books and Customers

---

## 💡 Business Questions Answered

### 🔹 Basic Queries (Q1 – Q10)

| # | Business Question |
|---|---|
| Q1 | Retrieve all books in the 'Fiction' genre |
| Q2 | Find books published after the year 1950 |
| Q3 | List all customers from Canada |
| Q4 | Show orders placed in November 2023 |
| Q5 | Retrieve the total stock of books available |
| Q6 | Find the details of the most expensive book |
| Q7 | Show all customers who ordered more than 1 quantity |
| Q8 | Retrieve all orders where the total amount exceeds $20 |
| Q9 | List all genres available in the Books table |
| Q10 | Find the book with the lowest stock |

### 🔸 Advanced Queries (Q11 – Q20)

| # | Business Question |
|---|---|
| Q11 | Calculate the total revenue generated from all orders |
| Q12 | Retrieve the total number of books sold for each genre |
| Q13 | Find the average price of books in the Fantasy genre |
| Q14 | List customers who have placed at least 2 orders |
| Q15 | Find the most frequently ordered books |
| Q16 | Show the top 3 most expensive books in the Fantasy genre |
| Q17 | Retrieve the total quantity of books sold by each author |
| Q18 | List cities where customers who spent over $100 are located |
| Q19 | Find the top 10 customers who spent the most on orders |
| Q20 | Calculate remaining stock after fulfilling all orders |

---

## 📊 SQL Concepts Used

| Concept | Used In |
|---|---|
| `WHERE` | Filtering by genre, country, date, price, quantity |
| `ORDER BY` + `LIMIT` | Finding top/bottom records |
| `DISTINCT` | Listing unique genres |
| `BETWEEN` | Filtering orders within a date range |
| `SUM`, `AVG`, `COUNT` | Aggregating revenue, sales, orders |
| `ROUND` | Formatting average price values |
| `COALESCE` | Handling NULL values in stock calculation |
| `INNER JOIN` | Linking Books, Customers, and Orders |
| `LEFT JOIN` | Including books with no orders in stock calculation |
| `GROUP BY` | Grouping sales data by genre and author |
| `HAVING` | Filtering grouped results (e.g., customers with 2+ orders) |

---

## 📈 Key Insights

- **$75,628.70** in total revenue generated across 499 orders
- **7 genres** covered — Science Fiction has the highest number of titles (84 books)
- **215 countries** represented in the customer base
- Books are priced between **$5.07 and $49.98**
- Used advanced SQL techniques like `COALESCE`, `LEFT JOIN`, and `HAVING` to handle
  real-world data scenarios such as unsold stock and repeat customers

---

## 🚀 How to Run This Project

1. **Clone the repository**
```bash
   git clone https://github.com/your-username/Book_Sale_Analysis.git
   cd Book_Sale_Analysis
```

2. **Open PostgreSQL** via the VS Code terminal or pgAdmin

3. **Run the setup scripts** — execute the database creation, table creation,
   and CSV import commands listed in the Database Setup section above

4. **Run the queries** from `queries.sql` to explore the full analysis

---

## 👤 James Halam

**Your Name**  
Aspiring Data Analyst  
[LinkedIn](https://www.linkedin.com/in/jameshalam/) • [GitHub](https://github.com/Jamesranglong)

---

## 📄 License

This project is open source and available under the [MIT License](LICENSE).