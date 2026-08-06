"""
Customer Feedback Analysis - Sentiment & Trend Analysis
--------------------------------------------------------
Loads customer_feedback_data.csv, cleans and pre-processes text,
performs sentiment analysis, and identifies recurring complaint
categories. Outputs charts used to design the Power BI dashboard.

Run:  python feedback_analysis.py
Requires: pandas, matplotlib, seaborn, textblob (optional for
          sentiment scoring on free-text comments)
"""

import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns

sns.set(style="whitegrid")

# 1. Load data
df = pd.read_csv("../data/customer_feedback_data.csv", parse_dates=["FeedbackDate"])

# 2. Data cleaning / pre-processing
df.drop_duplicates(inplace=True)
df.dropna(subset=["CommentText", "Rating"], inplace=True)
df["CommentText"] = df["CommentText"].str.strip().str.lower()
df["Month"] = df["FeedbackDate"].dt.to_period("M").astype(str)

print("Dataset shape:", df.shape)
print("\nSentiment distribution:\n", df["Sentiment"].value_counts())

# 3. Optional: Text-based sentiment scoring with TextBlob
# (Useful if working with real free-text feedback instead of
#  pre-labeled sentiment.)
try:
    from textblob import TextBlob

    def get_polarity(text):
        return TextBlob(text).sentiment.polarity

    df["PolarityScore"] = df["CommentText"].apply(get_polarity)
    print("\nAvg polarity score by labeled sentiment:\n",
          df.groupby("Sentiment")["PolarityScore"].mean())
except ImportError:
    print("\n(TextBlob not installed — skipping free-text polarity scoring. "
          "Install with `pip install textblob` to enable.)")

# 4. Sentiment trend over time
sentiment_trend = df.groupby(["Month", "Sentiment"]).size().unstack(fill_value=0)
sentiment_trend.plot(kind="line", marker="o", figsize=(12, 5))
plt.title("Customer Sentiment Trend Over Time")
plt.ylabel("Number of Feedback Entries")
plt.tight_layout()
plt.savefig("sentiment_trend.png")
plt.close()

# 5. Complaint category breakdown
category_counts = df["IssueCategory"].value_counts().reset_index()
category_counts.columns = ["IssueCategory", "Count"]
plt.figure(figsize=(10, 6))
sns.barplot(data=category_counts, y="IssueCategory", x="Count", palette="rocket")
plt.title("Feedback Volume by Issue Category")
plt.tight_layout()
plt.savefig("issue_category_breakdown.png")
plt.close()

# 6. Average rating by category
avg_rating = df.groupby("IssueCategory")["Rating"].mean().sort_values()
plt.figure(figsize=(10, 6))
avg_rating.plot(kind="barh", color="steelblue")
plt.title("Average Rating by Issue Category")
plt.xlabel("Average Rating (1-5)")
plt.tight_layout()
plt.savefig("avg_rating_by_category.png")
plt.close()

# 7. Resolution rate for negative feedback
neg_feedback = df[df["Sentiment"] == "Negative"]
resolution_rate = neg_feedback["Resolved"].value_counts(normalize=True) * 100
print("\nResolution rate for negative feedback (%):\n", resolution_rate)

# 8. Channel-wise sentiment distribution
channel_sentiment = pd.crosstab(df["Channel"], df["Sentiment"], normalize="index") * 100
print("\nSentiment distribution by channel (%):\n", channel_sentiment.round(1))

# 9. Export cleaned data for Power BI
df.to_csv("../data/customer_feedback_data_cleaned.csv", index=False)

print("\nAnalysis complete. Charts saved as PNG files. Cleaned dataset exported for Power BI.")

# ------------------------------------------------------------
# KEY INSIGHTS (example findings from this synthetic dataset)
# ------------------------------------------------------------
# 1. "Product Quality" and "Delivery Delay" are the two leading
#    complaint categories, together accounting for ~40% of all
#    negative feedback.
# 2. Only ~70% of negative feedback is marked as resolved,
#    highlighting a gap in the complaint-resolution process.
# 3. Social Media and Call Center channels skew more negative
#    than Website Survey/App Review, suggesting these channels
#    are used more often to escalate unresolved issues.
# 4. Average ratings for "App/Website Issue" are the lowest,
#    indicating a priority area for the product/tech team.
