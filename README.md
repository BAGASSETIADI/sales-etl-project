# Sales Data ETL Pipeline & Data Warehouse

![Python](https://img.shields.io/badge/Python-3.11-blue)
![SQL](https://img.shields.io/badge/SQL-BigQuery-green)
![ETL](https://img.shields.io/badge/Project-ETL-orange)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen)


## Project Overview

This project demonstrates an end-to-end Data Engineering and Business Intelligence workflow using Python, Google BigQuery, SQL, and Looker Studio.

The objective is to simulate a real-world sales analytics environment by generating transactional data, introducing data quality issues, building an ETL pipeline, creating a dimensional data warehouse, and developing interactive business dashboards.

---

## Business Problem

Organizations often collect large volumes of sales data from multiple sources. However, raw transactional data typically contains:

- Missing values
- Duplicate records
- Invalid IDs
- Inconsistent categories
- Outliers
- Data quality issues

These issues must be addressed before reliable business reporting and analytics can be performed.

This project demonstrates how to build a complete ETL pipeline to transform raw sales data into a structured data warehouse suitable for reporting and decision-making.

---

## Project Architecture

```text
Raw Data Generation
        │
        ▼
Dirty Data Injection
        │
        ▼
Python ETL Pipeline
        │
        ▼
Data Quality Monitoring
        │
        ▼
Cleaned Dataset
        │
        ▼
Google BigQuery
        │
        ▼
Star Schema Data Warehouse
        │
        ▼
SQL Analytics
        │
        ▼
Looker Studio Dashboard
```

---

## Technology Stack

### Programming

- Python
- SQL

### Data Processing

- Pandas
- NumPy

### Cloud Platform

- Google BigQuery

### Visualization

- Looker Studio

### Development Tools

- VS Code
- Git
- GitHub

---

## Dataset Information

The dataset was generated using Python and Faker library.

### Dataset Size

| Dataset            | Records |
| ------------------ | ------: |
| Customers          |   5,000 |
| Products           |     200 |
| Sales Transactions | 50,000+ |

---

## Simulated Data Quality Issues

To simulate real-world scenarios, the dataset includes:

- Missing values
- Duplicate records
- Invalid customer IDs
- Invalid product IDs
- Outlier quantities
- Negative quantities
- Inconsistent payment methods
- Inconsistent sales channels
- Invalid date formats

---

## ETL Pipeline

### Extract

- Read CSV files
- Load transactional datasets

### Transform

- Handle missing values
- Remove duplicate records
- Validate foreign keys
- Standardize categorical values
- Remove invalid transactions
- Create revenue calculations
- Generate data quality reports

### Load

- Load transformed data into Google BigQuery

---

## Data Warehouse Design

### Star Schema

#### Fact Table

- fact_sales

#### Dimension Tables

- dim_customer
- dim_product
- dim_date

---

## Analytics Layer

### Views

#### vw_sales_summary

Business-ready analytics view containing:

- Customer Information
- Product Information
- Revenue Metrics
- Channel Information

#### vw_monthly_revenue

Monthly aggregated revenue view for trend analysis.

---

## Key Business Metrics

- Total Revenue
- Total Orders
- Total Customers
- Total Units Sold
- Average Order Value

---

## Dashboard Pages

### Executive Overview

Provides high-level business performance metrics.

### Sales Performance

Analyzes:

- Revenue by Category
- Top Products
- Revenue by Channel

### Customer Analytics

Analyzes:

- Revenue by City
- Revenue by Gender
- Revenue by Customer Segment

### Data Quality Monitoring

Tracks:

- Missing Values
- Duplicates
- Invalid IDs
- Outliers
- Negative Quantities

---

## Sample Analytics Queries

### Revenue by Category

```sql
SELECT
    p.category,
    SUM(f.revenue) revenue
FROM fact_sales f
JOIN dim_product p
ON f.product_id = p.product_id
GROUP BY p.category;
```

### Revenue by City

```sql
SELECT
    c.city,
    SUM(f.revenue) revenue
FROM fact_sales f
JOIN dim_customer c
ON f.customer_id = c.customer_id
GROUP BY c.city;
```

---

## Dashboard Preview

### Executive Overview

![Executive Overview](dashboard/executive_overview.png)

### Sales Performance

![Sales Performance](dashboard/sales_performance.png)

### Customer Analytics

![Customer Analytics](dashboard/customer_analytics.png)

### Data Quality Monitoring

![Data Quality Monitoring](dashboard/data_quality_monitoring.png)

---

## Project Results

### Data Quality Improvements

| Metric                    |  Value |
| ------------------------- | -----: |
| Original Records          | 51,000 |
| Final Records             | 48,437 |
| Missing Values Fixed      |  2,000 |
| Duplicate Records Removed |  1,000 |
| Invalid IDs Removed       |  1,000 |

## Business Impact

This project demonstrates how organizations can transform raw transactional data into reliable business insights through a structured ETL process and dimensional data warehouse design.

The resulting analytics layer enables stakeholders to monitor sales performance, customer behavior, product performance, and data quality metrics for better decision-making.
---

## Skills Demonstrated

- Data Engineering
- ETL Development
- Data Cleaning
- Data Quality Monitoring
- SQL Analytics
- Data Warehousing
- Star Schema Design
- Google BigQuery
- Business Intelligence
- Dashboard Development

---

## Author

Bagas Setiadi

Data Analyst | Business Intelligence | Data Engineering Enthusiast

- LinkedIn: https://linkedin.com/in/bagas-setiadi
- Portfolio: https://bagas54.my.id
- GitHub: https://github.com/BAGASSETIADI
