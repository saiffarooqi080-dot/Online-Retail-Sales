# Online Retail Sales Database

## Project Overview
This project is a comprehensive SQL-based implementation of an Online Retail Sales Database. It is designed to model the backend of a modern e-commerce platform, handling everything from product management and customer registration to order processing and shipping tracking.

The database schema is normalized to the **Third Normal Form (3NF)** to ensure data integrity and efficiency. It includes realistic sample data and a suite of analytical queries to demonstrate its capabilities.

## Key Features
-   **Normalized Schema**: 3NF design to prevent data redundancy.
-   **Comprehensive Entities**: Covers Categories, Products, Customers, Addresses, Orders, Order Items, Payments, and Shipping.
-   **Data Integrity**: Uses Primary Keys, Foreign Keys, Unique Constraints, and Check Constraints.
-   **Performance**: Indexed columns for faster query execution.
-   **Analytics**: Pre-written queries for sales reports, customer insights, and inventory alerts.

## Database Structure (ERD)
The system consists of the following key tables:
1.  **Categories**: Product categories.
2.  **Products**: Items available for sale.
3.  **Customers**: User profiles.
4.  **Addresses**: Billing and shipping addresses (One-to-Many with Customers).
5.  **Orders**: Order headers.
6.  **Order_Items**: Line items for each order (Many-to-Many resolution).
7.  **Payments**: Payment transactions linked to orders.
8.  **Shipping**: Shipping and tracking information.

## Getting Started

### Prerequisites
-   A SQL Database Management System (MySQL, PostgreSQL, etc.).
-   A SQL client (e.g., DBeaver, MySQL Workbench) or command-line tool.

### Installation Steps
1.  **Create the Database**:
    ```sql
    CREATE DATABASE OnlineRetailDB;
    USE OnlineRetailDB;
    ```
2.  **Run the Schema Script**:
    Execute `schema.sql` to create the tables and constraints.
3.  **Populate Data**:
    Execute `seed_data.sql` to insert sample data.
4.  **Run Analysis**:
    Execute `queries.sql` to generate reports and insights.

## Files Included
-   `schema.sql`: DDL scripts for table creation.
-   `seed_data.sql`: DML scripts for data population.
-   `queries.sql`: SQL scripts for business analysis.
-   `introduction.txt`: Project introduction.
-   `abstract.txt`: Project abstract.
-   `conclusion.txt`: Project conclusion.


