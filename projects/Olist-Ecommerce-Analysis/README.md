# Brazilian E-Commerce Analytics | PostgreSQL

## Objective
Analyze Olist marketplace transactions to answer questions about product revenue, monthly trends, repeat customers and average order value.

## Dataset
Download the [Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce). It contains multiple related CSV files. The raw files are not redistributed in this repository; review the dataset's license before reuse.

## Setup
1. Download and extract the CSV files locally.
2. Create a PostgreSQL database named `olist_ecommerce_analytics`.
3. Run the table creation SQL in pgAdmin or psql.
4. Import the CSVs into matching tables; the README in the downloaded project package provides detailed pgAdmin and psql steps.
5. Run data-quality checks, then execute the analysis queries.

## Business questions
- Which product IDs generate the highest delivered merchandise revenue?
- How does delivered merchandise revenue change monthly?
- What percentage of unique customers have placed more than one delivered order?
- What is the average order value for delivered orders?

## SQL techniques
Multi-table JOINs, CTEs, aggregate functions, FILTER, RANK() and LAG().

## Important metric rules
- Revenue is defined as `SUM(order_items.price)` for delivered orders; freight is excluded.
- Repeat customers are identified using `customer_unique_id`, not `customer_id` (the latter is order-level).
- Aggregate order items to order grain before calculating AOV.
- The source dataset has product IDs and category attributes, not human-readable product names; the top-product result ranks product IDs.

## Status
SQL source and metric definitions are provided. Run the queries against the downloaded dataset and save verified query outputs/screenshots before reporting numerical findings.
