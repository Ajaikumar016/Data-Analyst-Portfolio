# 📦 Inventory Optimization Analysis

## Overview
Analysis of historical inventory and sales data to identify slow-moving products, stock-out patterns, and excess inventory, with recommendations for optimal reorder levels.

## Business Problem
Operations and supply chain teams needed better visibility into inventory efficiency — which products were overstocked (tying up capital), which were at risk of stocking out, and what reorder levels would balance availability against holding costs.

## Tools & Technologies
- **SQL** – Inventory KPI queries and reorder-level calculations
- **Excel** – Data validation and cross-checking
- **Python (Pandas, Matplotlib, Seaborn)** – Trend and demand analysis
- **Power BI** – Interactive inventory monitoring dashboard

## Dataset
`data/inventory_data.csv` — synthetic sample of 120 SKUs across 6 categories and 5 warehouses, with fields:
`SKU, Category, Warehouse, AvgMonthlyDemand, LeadTimeDays, CurrentStock, ReorderLevel, UnitCost, StockoutEventsYTD, LastRestockDate, DaysSinceLastSale, StockStatus`

> Note: This is a synthetically generated dataset built to demonstrate the analysis workflow. Replace with your organization's actual inventory/sales extract if available.

## Approach
1. **Data Cleaning** – Removed duplicate SKUs, validated stock and demand figures (`python/inventory_analysis.py`).
2. **Trend & Demand Analysis** – Analyzed demand patterns, lead times, and days-since-last-sale to classify stock status.
3. **SQL Analysis** – Queried slow-moving items, stock-out risk, and excess inventory (`sql/inventory_analysis.sql`).
4. **Reorder Optimization** – Applied a safety-stock formula (`AvgMonthlyDemand/30 × LeadTimeDays × safety factor`) to recommend reorder quantities.
5. **Dashboard Development** – Built a Power BI dashboard to monitor inventory KPIs and stock availability.

## Key KPIs Tracked
- Stock Status Distribution (Optimal / Low Stock / Excess / Stock-Out)
- Capital Tied Up in Slow-Moving Inventory
- Stock-Out Events YTD by Category
- Recommended Reorder Quantity per SKU
- Inventory Value by Warehouse
- Months of Stock on Hand (Turnover Proxy)

## Key Insights
- Roughly **40% of SKUs are classified as "Excess"**, tying up significant working capital.
- A notable share of SKUs sit **below their reorder level**, creating near-term stock-out risk.
- **Electronics** and **Home & Kitchen** categories have the highest stock-out event counts YTD, pointing to a demand-forecasting gap.
- Recommended safety-stock levels differ meaningfully from current reorder levels for several SKUs, revealing an opportunity to standardize reorder policy.

## Recommendations
- Implement the calculated safety-stock reorder levels for high-velocity SKUs to reduce stock-outs.
- Run a clearance/promotion campaign for slow-moving, high-value excess stock.
- Improve demand forecasting for Electronics and Home & Kitchen using historical seasonality.
- Set up automated low-stock alerts tied to the reorder-level threshold.

## Files in this Folder
```
inventory-optimization-analysis/
├── data/
│   └── inventory_data.csv             # Sample dataset
├── sql/
│   └── inventory_analysis.sql         # KPI & reorder-level queries
├── python/
│   └── inventory_analysis.py          # Cleaning, analysis & chart generation
├── powerbi/
│   └── dashboard_notes.md             # Dashboard design notes
└── README.md
```

## How to Reproduce
1. Clone this repo and navigate to the project folder.
2. Run `python python/inventory_analysis.py` to clean data, compute reorder recommendations, and generate charts.
3. Load the enriched CSV into Power BI Desktop.
4. Rebuild dashboard visuals following notes in `powerbi/dashboard_notes.md`.
