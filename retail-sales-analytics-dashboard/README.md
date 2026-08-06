# 📊 Retail Sales Analytics Dashboard

## Overview
End-to-end analysis of retail sales data to identify revenue trends, product performance, and regional sales patterns. The project combines SQL for data querying, Python for exploratory data analysis (EDA), and Power BI for interactive KPI dashboards.

## Business Problem
Retail management needed visibility into which products, regions, and time periods were driving revenue and profit, in order to make informed decisions on inventory, marketing spend, and regional strategy.

## Tools & Technologies
- **SQL** – Data extraction, aggregation, and KPI queries
- **Excel** – Initial data cleaning and pivot-table validation
- **Python (Pandas, Matplotlib, Seaborn)** – Exploratory data analysis
- **Power BI** – Interactive dashboard and visualization

## Dataset
`data/retail_sales_data.csv` — synthetic sample of ~3,000 retail transactions (Jan 2023 – Dec 2024) with fields:
`OrderID, OrderDate, CustomerID, Region, Category, Product, Quantity, UnitPrice, Revenue, Cost, Profit`

> Note: This is a synthetically generated dataset built to demonstrate the analysis workflow. Replace with your own company/organization data (or a public dataset such as Superstore Sales) if you have access to real transaction data.

## Approach
1. **Data Collection & Cleaning** – Removed duplicates, handled missing values, validated data types (`python/eda_retail_sales.py`).
2. **Exploratory Data Analysis** – Analyzed revenue trends, seasonality, and customer purchasing behavior.
3. **SQL Analysis** – Wrote queries (`sql/retail_sales_analysis.sql`) to compute KPIs: total revenue, profit margin, month-over-month growth, top products, and regional performance.
4. **Dashboard Development** – Built an interactive Power BI dashboard with filters for region, category, and date range.
5. **Insight Generation** – Summarized findings into actionable business recommendations.

## Key KPIs Tracked
- Total Revenue, Cost & Profit
- Profit Margin %
- Month-over-Month Sales Growth
- Regional Revenue Contribution
- Top 10 Products by Revenue
- Seasonal Demand Patterns

## Key Insights
- Revenue peaks in **November–December**, indicating a strong holiday shopping season (~40–50% uplift vs. average months).
- **Electronics** drives the highest revenue but has a thinner profit margin than Apparel or Beauty — a pricing/margin opportunity.
- **North and South regions** together contribute over 45% of total revenue, suggesting where to prioritize marketing and stock.
- The top 10 products account for a disproportionate share of revenue (80/20 pattern), useful for prioritizing inventory planning.

## Recommendations
- Increase inventory allocation ahead of Q4 for high-demand categories.
- Re-evaluate Electronics pricing/vendor costs to improve margin.
- Launch region-specific promotions in underperforming regions (East/Central).
- Bundle slow-moving products with top sellers to boost overall basket value.

## Files in this Folder
```
retail-sales-analytics-dashboard/
├── data/
│   └── retail_sales_data.csv          # Sample dataset
├── sql/
│   └── retail_sales_analysis.sql      # KPI & trend queries
├── python/
│   └── eda_retail_sales.py            # EDA & chart generation script
├── powerbi/
│   └── dashboard_notes.md             # Dashboard design notes / how to rebuild in Power BI
└── README.md
```

## How to Reproduce
1. Clone this repo and navigate to the project folder.
2. Run `python python/eda_retail_sales.py` to generate cleaned data and charts.
3. Load `data/retail_sales_data.csv` (or the cleaned export) into Power BI Desktop.
4. Use the SQL scripts in `sql/` if working with a database backend (MySQL/PostgreSQL/SQL Server).
5. Rebuild dashboard visuals following notes in `powerbi/dashboard_notes.md`.
