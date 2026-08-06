# Power BI Dashboard – Build Notes

Since a live `.pbix` file can't be generated here, use these notes to rebuild the dashboard quickly in Power BI Desktop with the provided dataset.

## Data Load
- Import `data/retail_sales_data.csv` (or the SQL views from `sql/retail_sales_analysis.sql`).
- Create a **Date table** and mark it as a date table; relate it to `OrderDate`.

## Measures (DAX)
```DAX
Total Revenue = SUM(retail_sales[Revenue])
Total Profit = SUM(retail_sales[Profit])
Profit Margin % = DIVIDE([Total Profit], [Total Revenue], 0)
Total Orders = DISTINCTCOUNT(retail_sales[OrderID])
Avg Order Value = DIVIDE([Total Revenue], [Total Orders], 0)

MoM Revenue Growth % =
VAR CurrMonth = [Total Revenue]
VAR PrevMonth = CALCULATE([Total Revenue], DATEADD('Date'[Date], -1, MONTH))
RETURN DIVIDE(CurrMonth - PrevMonth, PrevMonth, 0)
```

## Suggested Pages
1. **Executive Summary** – KPI cards (Revenue, Profit, Margin %, Orders), revenue trend line, region map/bar.
2. **Product Performance** – Top 10 products bar chart, category treemap, quantity vs. revenue scatter.
3. **Regional Analysis** – Filled map or bar chart by region, region x category matrix.
4. **Trends & Seasonality** – Monthly line chart, YoY comparison, MoM growth % table.

## Slicers/Filters
- Date range slicer
- Region
- Category
- Product

## Formatting Tips
- Use a consistent color theme (e.g., one accent color for revenue, one for profit).
- Add conditional formatting to the MoM growth table (green/red).
- Use tooltips to show profit margin on hover over revenue charts.
