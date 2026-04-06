--1, Companies
CREATE TABLE companies (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

--2. Warehouses
CREATE TABLE warehouses (
    id INT PRIMARY KEY,
    company_id INT,
    name VARCHAR(100)
);

--3. Products
CREATE TABLE products (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    sku VARCHAR(50),
    price FLOAT
);

--4.. Inventory
CREATE TABLE inventory (
    id INT PRIMARY KEY,
    product_id INT,
    warehouse_id INT,
    quantity INT
);

--5. Suppliers
CREATE TABLE suppliers (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

## explanaitons 
"""


---Created basic tables for company, warehouse, product, inventory and supplier  
-- Inventory table is used to store product quantity in warehouses  