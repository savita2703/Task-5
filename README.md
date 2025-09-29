Task 5: SQL Joins (Inner, Left, Right, Full)
Objective

Learn to combine data from multiple tables using SQL JOINs and understand how to retrieve related information efficiently.

Tools

MySQL Workbench

Tables Created
1. Customers
Column Name	Data Type
cust_id	INT (Primary Key)
name	VARCHAR(50)
city	VARCHAR(70)
2. Orders
Column Name	Data Type
order_id	INT (Primary Key)
cust_id	INT (Foreign Key references Customers(cust_id))
product	VARCHAR(100)
amount	INT
Sample Data
Customers
cust_id	name	city
1	Alice	Delhi
2	Bob	Mumbai
3	Charlie	Bangalore
4	Diana	Pune
Orders
order_id	cust_id	product	amount
101	1	Laptop	50000
102	1	Mouse	500
103	2	Keyboard	1500
104	3	Monitor	8000
SQL Queries
1. INNER JOIN
Returns only rows with matching cust_id in both tables.
    SELECT columns
    FROM TableA
    INNER JOIN TableB ON TableA.common_column = TableB.common_column;
3. LEFT JOIN
Returns all rows from the left table and the matching rows from the right table. If there is no match in the right table, NULL values are returned for the right table's columns.
    SELECT columns
    FROM TableA
    LEFT JOIN TableB ON TableA.common_column = TableB.common_column;
3. RIGHT JOIN
Returns all rows from the right table and the matching rows from the left table. If there is no match in the left table, NULL values are returned for the left table's columns.
    SELECT columns
    FROM TableA
    RIGHT JOIN TableB ON TableA.common_column = TableB.common_column;

4. FULL OUTER JOIN (MySQL workaround)
Returns all rows when there is a match in either the left or the right table. If there is no match, NULL values are returned for the non-matching side.

    SELECT columns
    FROM TableA
    FULL JOIN TableB ON TableA.common_column = TableB.common_column;
Outcome

Understand how INNER, LEFT, RIGHT, and FULL joins work.

Practice combining data from multiple tables.

Learn MySQL workaround for FULL OUTER JOIN.

Notes

Always check column names before querying to avoid Unknown column errors.

Use DESC table_name; to inspect table structure if needed.
