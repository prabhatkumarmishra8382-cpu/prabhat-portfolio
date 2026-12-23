# Superstore Sales Analytics | Power BI

## Objective
Build a retail performance dashboard to evaluate sales, profit, margin, year-over-year growth and performance by region/category.

## Dataset
Download the public Sample Superstore CSV from [Kaggle](https://www.kaggle.com/datasets/vivek468/superstore-dataset-final). Raw data is not included in this repository.

## Workflow
1. Download the CSV and note its local path.
2. Import it into Power BI Desktop and use Power Query to clean text, remove duplicate Row IDs, handle blank critical fields and set explicit data types.
3. Create a Date dimension with `01_Date_Table.dax`; mark it as the model date table and relate Date[Date] to FactSales[Order Date].
4. Add measures from `02_Measures.dax`.
5. Build KPI cards, monthly sales/profit trends, region and category charts, and slicers for date, region, segment and ship mode.
6. Reconcile dashboard totals to the cleaned fact table before interpreting results.

## Business questions
- Which region and category contribute most to sales and profit?
- Which categories have the strongest profit margins?
- What monthly/seasonal trends appear?
- How does sales compare with the prior year?
- Are higher discounts associated with lower profit?

## Files
- `02_Measures.dax`: core KPI and growth measures.
- `01_Date_Table.dax`: date dimension.
- `Model_and_Report_Guide.md`: model and visual design checklist.

## Status
This repository contains the build specification and DAX starter files. Create and validate the native .pbix file in Power BI Desktop after importing the Kaggle CSV. Do not claim numeric findings until the dataset has been loaded and checked.
