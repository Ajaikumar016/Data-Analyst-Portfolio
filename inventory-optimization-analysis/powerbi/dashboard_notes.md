# Power BI Dashboard – Build Notes

## Data Load
- Import `data/inventory_data.csv` (or the enriched export from the Python script).

## Measures (DAX)
```DAX
Total Inventory Value = SUMX(inventory, inventory[CurrentStock] * inventory[UnitCost])
Excess SKU Count = CALCULATE(COUNTROWS(inventory), inventory[StockStatus]="Excess")
Low Stock SKU Count = CALCULATE(COUNTROWS(inventory), inventory[StockStatus]="Low Stock")
Total Stockout Events = SUM(inventory[StockoutEventsYTD])
Recommended Reorder Qty =
VAR SafetyStock = ROUND((inventory[AvgMonthlyDemand] / 30) * inventory[LeadTimeDays] * 1.25, 0)
RETURN MAX(0, SafetyStock - inventory[CurrentStock])
```

## Suggested Pages
1. **Inventory Overview** – KPI cards (Total Value, Excess SKUs, Low Stock SKUs, Stock-Out Events), stock status donut.
2. **Slow-Moving & Excess Stock** – Table/bar of top slow-moving SKUs by tied-up capital.
3. **Stock-Out Risk** – Table of SKUs below reorder level with recommended reorder quantity.
4. **Warehouse View** – Inventory value and stock status by warehouse.

## Slicers/Filters
- Category
- Warehouse
- Stock Status

## Formatting Tips
- Use conditional formatting (red/amber/green) on the Stock Status column.
- Add a matrix visual: Category (rows) x Warehouse (columns) x Inventory Value (values).
