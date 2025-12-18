# E-Commerce MySQL Database Project

## Overview
This project is a real-world e-commerce database built using MySQL. 
It includes Customers, Products, Orders, Order_Items, and Payments tables, with proper relationships and business logic.

## Features
- Fully normalized tables
- One-to-many and many-to-many relationships
- Triggers to automatically update stock
- ER Diagram for visualization
- Realistic sample data
- Business queries for analytics

## Tables
- `customers`
- `products`
- `orders`
- `order_items`
- `payments`

## Business Queries
- Orders with customer details
- Total revenue per order
- Total spending per customer
- Best selling products
- Low stock alerts

## Tools Used
- MySQL Workbench
- Git & GitHub

## How to Run
1. Open MySQL Workbench
2. Create the database: `CREATE DATABASE ecommerce_db1;`
3. Run `schema.sql` to create tables and triggers
4. Run `data.sql` to insert sample data
5. Run `queries.sql` to execute business queries
