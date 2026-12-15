# CompanyData: Manufacturer Performance Analysis

Data analysis using BigQuery to evaluate manufacturer performance and identify the optimal manufacturer to deal with.

![Dashboard](images/dashboard.png)

## Questions

- Which manufacturer generates the most sales and profit?
- How does each manufacturer perform compared with the company average?
- Which manufacturer is the best option in each product category?

## Approach

All queries run on one BigQuery table of orders (`Manufacturer`, `Product Category`, `sales`, `profit`, `order qty`) and live in [`sql/manufacturer_performance_analysis.sql`](sql/manufacturer_performance_analysis.sql):

1. Explore the table.
2. Aggregate sales, profit and order count per manufacturer.
3. Rate each manufacturer with a CTE: total profit compared with the **average profit across manufacturers**, labeled `excellent` when above it and `low than avg` otherwise.
4. Repeat the rating **per product category** (Audio, Cameras and camcorders, Cell phones, Computers, Music/Movies/Audio Books, TV and Video).

The results are shown in a dashboard (`images/dashboard.png`).

## Key findings

- Overall: about **15K orders**, **55.39M revenue** and **31.59M profit**.
- The average profit per manufacturer is about **3.16M**. Five manufacturers are above it: **Fabrikam, Inc.** (7.2M), **Contoso, Ltd** (5.7M), **Adventure Works** (4.2M), **Proseware, Inc.** (3.5M) and **Wide World Importers** (3.2M).
- Best performers by category:

| Category | Manufacturers rated excellent |
|---|---|
| Audio | Contoso, Ltd; Wide World Importers |
| Cameras and camcorders | Fabrikam, Inc. |
| Cell phones | The Phone Company |
| Computers | Proseware, Inc.; Adventure Works; Wide World Importers |
| Music, Movies and Audio Books | Contoso, Ltd |
| TV and Video | Contoso, Ltd |

- Computers is the category with the highest sales.

## Repository structure

```
sql/      BigQuery queries
images/   Dashboard screenshot
```

## Tools

Google BigQuery (SQL with CTEs and aggregations) and a BI dashboard for the results.
