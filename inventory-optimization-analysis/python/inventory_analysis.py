"""
Inventory Optimization Analysis
---------------------------------
Loads inventory_data.csv, identifies slow-moving products,
stock-out risk, and excess inventory, and computes recommended
reorder levels. Outputs charts used to design the Power BI
dashboard.

Run:  python inventory_analysis.py
"""

import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns

sns.set(style="whitegrid")

# 1. Load data
df = pd.read_csv("../data/inventory_data.csv", parse_dates=["LastRestockDate"])

# 2. Data cleaning
df.drop_duplicates(subset="SKU", inplace=True)
df["InventoryValue"] = df["CurrentStock"] * df["UnitCost"]

print("Dataset shape:", df.shape)
print("\nStock status distribution:\n", df["StockStatus"].value_counts())

# 3. Recommended reorder quantity (safety-stock model)
df["RecommendedSafetyStock"] = round((df["AvgMonthlyDemand"] / 30) * df["LeadTimeDays"] * 1.25)
df["RecommendedReorderQty"] = (df["RecommendedSafetyStock"] - df["CurrentStock"]).clip(lower=0)

# 4. Stock status distribution chart
plt.figure(figsize=(7, 5))
df["StockStatus"].value_counts().plot(kind="bar", color=["#4C72B0", "#DD8452", "#55A868"])
plt.title("Product Count by Stock Status")
plt.ylabel("Number of SKUs")
plt.tight_layout()
plt.savefig("stock_status_distribution.png")
plt.close()

# 5. Slow-moving products (no sale in 90+ days)
slow_moving = df[df["DaysSinceLastSale"] > 90].sort_values("InventoryValue", ascending=False)
print(f"\nSlow-moving products (90+ days no sale): {len(slow_moving)}")
print(f"Capital tied up in slow-moving stock: {slow_moving['InventoryValue'].sum():,.2f}")

plt.figure(figsize=(10, 6))
sns.barplot(data=slow_moving.head(10), y="SKU", x="InventoryValue", palette="flare")
plt.title("Top 10 Slow-Moving Products by Tied-Up Capital")
plt.tight_layout()
plt.savefig("slow_moving_products.png")
plt.close()

# 6. Stock-out risk products (current stock below reorder level)
at_risk = df[df["CurrentStock"] < df["ReorderLevel"]].sort_values("CurrentStock")
print(f"\nProducts below reorder level (stock-out risk): {len(at_risk)}")

# 7. Category-wise stockout events
category_stockouts = df.groupby("Category")["StockoutEventsYTD"].sum().sort_values(ascending=False)
plt.figure(figsize=(9, 5))
category_stockouts.plot(kind="bar", color="tomato")
plt.title("Total Stock-Out Events YTD by Category")
plt.ylabel("Stock-Out Events")
plt.tight_layout()
plt.savefig("stockout_events_by_category.png")
plt.close()

# 8. Warehouse-level inventory value
warehouse_value = df.groupby("Warehouse")["InventoryValue"].sum().sort_values(ascending=False)
plt.figure(figsize=(9, 5))
warehouse_value.plot(kind="bar", color="seagreen")
plt.title("Total Inventory Value by Warehouse")
plt.ylabel("Inventory Value")
plt.tight_layout()
plt.savefig("inventory_value_by_warehouse.png")
plt.close()

# 9. Export cleaned/enriched data for Power BI
df.to_csv("../data/inventory_data_cleaned.csv", index=False)

print("\nAnalysis complete. Charts saved as PNG files. Enriched dataset exported for Power BI.")

# ------------------------------------------------------------
# KEY INSIGHTS (example findings from this synthetic dataset)
# ------------------------------------------------------------
# 1. ~40% of SKUs are classified as "Excess," tying up significant
#    working capital that could be redeployed.
# 2. A meaningful share of SKUs sit below their reorder level,
#    creating near-term stock-out risk if not replenished.
# 3. Electronics and Home & Kitchen categories show the highest
#    stock-out event counts YTD, suggesting demand forecasting
#    for these categories needs improvement.
# 4. Recommended safety-stock levels (based on lead time and
#    demand) differ meaningfully from current reorder levels for
#    several SKUs — an opportunity to standardize reorder policy.
