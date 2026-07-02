-- Retail Sales Analysis: Table Schema
-- Run this first to create the table before loading retail_sales.csv

CREATE TABLE retail_sales (
    order_id      INTEGER PRIMARY KEY,
    order_date    DATE NOT NULL,
    customer_name TEXT NOT NULL,
    product       TEXT NOT NULL,
    category      TEXT NOT NULL,
    quantity      INTEGER NOT NULL,
    unit_price    DECIMAL(10,2) NOT NULL,
    region        TEXT NOT NULL
);
