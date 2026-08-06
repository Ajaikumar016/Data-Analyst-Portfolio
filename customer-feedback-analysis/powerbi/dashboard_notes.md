# Power BI Dashboard – Build Notes

## Data Load
- Import `data/customer_feedback_data.csv` (or the cleaned export from the Python script).
- Create a Date table from `FeedbackDate` for time-based filtering.

## Measures (DAX)
```DAX
Total Feedback = COUNTROWS(customer_feedback)
Avg Rating = AVERAGE(customer_feedback[Rating])
% Negative = DIVIDE(CALCULATE(COUNTROWS(customer_feedback), customer_feedback[Sentiment]="Negative"), [Total Feedback])
% Resolved (Negative) =
VAR NegTotal = CALCULATE(COUNTROWS(customer_feedback), customer_feedback[Sentiment]="Negative")
VAR NegResolved = CALCULATE(COUNTROWS(customer_feedback), customer_feedback[Sentiment]="Negative", customer_feedback[Resolved]="Yes")
RETURN DIVIDE(NegResolved, NegTotal, 0)
```

## Suggested Pages
1. **CSAT Overview** – KPI cards (Avg Rating, % Negative, Total Feedback), sentiment donut chart, trend line.
2. **Complaint Categories** – Bar chart of issue category volume, avg rating by category.
3. **Channel & Region View** – Sentiment breakdown by channel and region (matrix/heatmap).
4. **Resolution Tracking** – Resolved vs. unresolved negative feedback, aging analysis.

## Slicers/Filters
- Date range
- Channel
- Region
- Issue Category
- Sentiment

## Formatting Tips
- Use red/amber/green for sentiment (Negative/Neutral/Positive).
- Add a card visual highlighting the top complaint category of the current month.
