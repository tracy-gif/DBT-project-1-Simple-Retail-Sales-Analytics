# Retail Sales Analytics - dbt Project

## Project Overview
This project demonstrates the use of **dbt** to transform raw retail sales (orders, customers, products) data into clean, analysis-ready tables. For this project the workflow is as follows:
- Loading CSV seed data for customers, products, and orders
- Creating staging models with proper data types and cleaning
- Building a mart model (`sales_summary`) that joins all data
- Implementing basic data quality tests (not_null, unique)
- Generating dbt docs and visualizing model lineage

My goal is to show and learn dbt workflow, SQL transformations, and data testing as a skill.

## Project Structure

### Seeds (Raw Data)

1. **customers.csv** – contains customer information: `customer_id`, `first_name`, `last_name`, `email`, `signup_date`.  
2. **products.csv** – contains product catalog: `product_id`, `product_name`, `category`, `price`, `stock_quantity`.  
3. **orders.csv** – contains order transactions: `order_id`, `customer_id`, `product_id`, `order_date`, `quantity`, `total_amount`.


### Staging Models

- **stage_customers** – cleans and casts customer data  
- **stage_products** – cleans and casts product data  
- **stage_orders** – cleans and casts order data  

### Mart Model

- **sales_summary** – joins customers, products, and orders; calculates `price_per_unit`

### Data Quality Tests

Used dbt’s built-in tests:
- `not_null` on primary key columns (`customer_id`, `product_id`, `order_id`)  
- `unique` on primary key columns (`customer_id`, `product_id`, `order_id`)  


## Lineage Graph

This graph shows the data flow from raw seeds through staging models to the mart:

![DBT Lineage Graph](docs/dbt-project1-lineagegraph.png)

---

## Running the Project

1. Activate your virtual environment:

```bash
.\.venv\Scripts\activate
```
2. Install dbt dependencies (if any):
```bash
dbt deps
```
3. Load seed data:
```bash
dbt seed
```
4.Run models:
```bash
dbt run
```
5.Test models:
```bash
dbt test
```
6.Generate and view docs:
```bash
dbt docs generate
dbt docs serve
```

#### Author
Tracy Leung