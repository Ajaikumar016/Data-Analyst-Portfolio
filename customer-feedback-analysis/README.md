# 💬 Customer Feedback Analysis

## Overview
Analysis of customer feedback and survey data to identify recurring issues, sentiment trends, and drivers of customer satisfaction, supporting improvements in customer experience.

## Business Problem
The customer support and CX teams needed a clear view of which issues customers raised most often, how sentiment trended over time, and which complaint categories were going unresolved — to prioritize service improvements.

## Tools & Technologies
- **Excel** – Initial data review and pivot analysis
- **Python (Pandas, Matplotlib, Seaborn, TextBlob)** – Data cleaning, pre-processing, and sentiment analysis
- **Power BI** – Interactive dashboard for satisfaction and complaint monitoring

## Dataset
`data/customer_feedback_data.csv` — synthetic sample of ~1,500 feedback records (Jun 2023 – Dec 2024) with fields:
`FeedbackID, FeedbackDate, CustomerID, Channel, Region, IssueCategory, Rating, Sentiment, CommentText, Resolved`

> Note: This is a synthetically generated dataset built to demonstrate the analysis workflow. Swap in real survey/CSAT export data if available.

## Approach
1. **Data Cleaning & Pre-processing** – Removed duplicates, standardized text fields, handled missing values (`python/feedback_analysis.py`).
2. **Sentiment Analysis** – Classified feedback sentiment (Positive/Neutral/Negative); optionally scored free text with TextBlob polarity.
3. **Trend Analysis** – Tracked sentiment and complaint volume over time and by channel/region.
4. **Dashboard Development** – Built a Power BI dashboard to monitor CSAT, complaint categories, and resolution rates.
5. **Insight Generation** – Translated findings into CX improvement recommendations.

## Key KPIs Tracked
- Overall Sentiment Distribution (Positive/Neutral/Negative %)
- Average Rating (1–5)
- Complaint Volume by Issue Category
- Resolution Rate for Negative Feedback
- Sentiment Trend Over Time
- Sentiment/Rating by Channel and Region

## Key Insights
- **Product Quality** and **Delivery Delay** are the top two complaint categories, together driving ~40% of negative feedback.
- Only about **70% of negative feedback is marked resolved**, pointing to a gap in the complaint-resolution workflow.
- **Social Media** and **Call Center** channels skew more negative than Website/App channels — likely used for escalation.
- **App/Website Issue** complaints have the lowest average rating, flagging it as a priority for the product/tech team.

## Recommendations
- Set up automated follow-up for unresolved negative feedback older than 48 hours.
- Prioritize a tech/QA sprint to address app/website stability issues.
- Investigate delivery/logistics partner performance to reduce delay-related complaints.
- Monitor social media channels proactively for early complaint detection.

## Files in this Folder
```
customer-feedback-analysis/
├── data/
│   └── customer_feedback_data.csv     # Sample dataset
├── python/
│   └── feedback_analysis.py           # Cleaning, sentiment analysis & chart generation
├── powerbi/
│   └── dashboard_notes.md             # Dashboard design notes
└── README.md
```

## How to Reproduce
1. Clone this repo and navigate to the project folder.
2. Run `python python/feedback_analysis.py` to clean data, run sentiment analysis, and generate charts.
3. Load the cleaned CSV into Power BI Desktop.
4. Rebuild dashboard visuals following notes in `powerbi/dashboard_notes.md`.
