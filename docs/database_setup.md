# Database Setup and Data Ingestion

## 1. Overview

This document describes the database structure and data ingestion process developed for the **Customer Intelligence Platform** project.

The project uses the Brazilian E-Commerce Public Dataset by Olist as its primary data source.

The database is implemented in PostgreSQL, while Python and Pandas are used to process and load the original CSV files.

## 2. Database Configuration

The project uses PostgreSQL as its relational database management system.

Database connection parameters are stored in environment variables and loaded through the `python-dotenv` library.

The connection is established using SQLAlchemy and the PostgreSQL driver `psycopg2`.

### Technologies

| Technology | Purpose |
|---|---|
| PostgreSQL | Relational database |
| SQLAlchemy | Database connection and interaction |
| Psycopg2 | PostgreSQL driver |
| Pandas | Data loading and manipulation |
| Python-dotenv | Environment variable management |

## 3. Database Architecture

The database uses a schema named `raw_layer`. This layer stores the original Olist datasets.

### Raw Layer

The following nine tables were created:

| Table | Source File | Description |
|---|---|---|
| `customers_raw` | olist_customers_dataset.csv | Customer information |
| `geolocation_raw` | olist_geolocation_dataset.csv | Geographic coordinates and location information |
| `order_items_raw` | olist_order_items_dataset.csv | Products and items associated with orders |
| `order_payments_raw` | olist_order_payments_dataset.csv | Payment information |
| `order_reviews_raw` | olist_order_reviews_dataset.csv | Customer reviews and ratings |
| `orders_raw` | olist_orders_dataset.csv | Order information and timestamps |
| `products_raw` | olist_products_dataset.csv | Product attributes |
| `sellers_raw` | olist_sellers_dataset.csv | Seller information |
| `product_category_name_translation_raw` | product_category_name_translation.csv | Product category translations |

## 4. Data Types

Data types were explicitly defined during CSV ingestion to avoid automatic type inference.

The following conventions were adopted:

| Data category | Pandas data type | PostgreSQL data type |
|---|---|---|
| Identifiers | `string` | `VARCHAR` |
| Text fields | `string` | `VARCHAR` / `TEXT` |
| Integer values | `Int64` | `INTEGER` |
| Decimal values | `float64` | `NUMERIC` |
| Geographic coordinates | `float64` | `DOUBLE PRECISION` |
| Date and time | `datetime64` | `TIMESTAMP` |

## 5. Data Ingestion Process

The ingestion process was implemented in Python using Pandas and SQLAlchemy.

The process consists of the following steps:

1. Load database credentials from environment variables.
2. Establish a connection to PostgreSQL.
3. Define the source CSV files and their corresponding destination tables.
4. Define expected data types for each table.
5. Identify date columns requiring parsing.
6. Read each CSV file using `pandas.read_csv()`.
7. Load the resulting DataFrame into its corresponding PostgreSQL table using `DataFrame.to_sql()`.

### Data Type Configuration

A dictionary named `DTYPES` defines the expected Pandas data types for each table.

Another dictionary, `DATE_COLS`, identifies the columns that must be interpreted as dates.

### Data Loading

The data is loaded using the following Pandas method:

```python
df.to_sql(
    name=table_name,
    con=ENGINE,
    schema=SCHEMA,
    if_exists="replace",
    index=False
)
```

The `replace` option recreates the destination table when it already exists.

---

**Project:** Customer Intelligence Platform  
**Data Source:** Brazilian E-Commerce Public Dataset by Olist  
**Database:** PostgreSQL  
**Ingestion Tools:** Python, Pandas and SQLAlchemy
