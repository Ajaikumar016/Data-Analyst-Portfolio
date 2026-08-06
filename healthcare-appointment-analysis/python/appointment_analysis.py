"""
Healthcare Appointment Data Analysis
--------------------------------------
Loads healthcare_appointments_data.csv, identifies appointment
delays, no-show patterns, and operational performance gaps.
Outputs charts used to design the Power BI dashboard.

Run:  python appointment_analysis.py
"""

import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns

sns.set(style="whitegrid")

# 1. Load data
df = pd.read_csv("../data/healthcare_appointments_data.csv", parse_dates=["AppointmentDate"])

# 2. Data cleaning
df.drop_duplicates(subset="AppointmentID", inplace=True)
df["Month"] = df["AppointmentDate"].dt.to_period("M").astype(str)

print("Dataset shape:", df.shape)
print("\nStatus distribution:\n", df["Status"].value_counts())

# 3. Overall utilization rate
completed_rate = (df["Status"] == "Completed").mean() * 100
no_show_rate = (df["Status"] == "No-Show").mean() * 100
cancel_rate = (df["Status"] == "Cancelled").mean() * 100
print(f"\nUtilization (Completed) Rate: {completed_rate:.2f}%")
print(f"No-Show Rate: {no_show_rate:.2f}%")
print(f"Cancellation Rate: {cancel_rate:.2f}%")

# 4. No-show rate by department
dept_no_show = df.groupby("Department").apply(
    lambda x: (x["Status"] == "No-Show").mean() * 100
).sort_values(ascending=False)

plt.figure(figsize=(9, 5))
dept_no_show.plot(kind="bar", color="indianred")
plt.title("No-Show Rate by Department (%)")
plt.ylabel("No-Show Rate (%)")
plt.tight_layout()
plt.savefig("no_show_rate_by_department.png")
plt.close()

# 5. Average wait time by department (completed appointments)
completed = df[df["Status"] == "Completed"]
avg_wait = completed.groupby("Department")["WaitTimeMin"].mean().sort_values(ascending=False)

plt.figure(figsize=(9, 5))
avg_wait.plot(kind="bar", color="steelblue")
plt.title("Average Patient Wait Time by Department (min)")
plt.ylabel("Avg Wait Time (min)")
plt.tight_layout()
plt.savefig("avg_wait_time_by_department.png")
plt.close()

# 6. Appointment volume by time slot
slot_volume = df["TimeSlot"].value_counts().sort_index()
plt.figure(figsize=(10, 5))
slot_volume.plot(kind="bar", color="mediumseagreen")
plt.title("Appointment Volume by Time Slot")
plt.ylabel("Number of Appointments")
plt.tight_layout()
plt.savefig("volume_by_timeslot.png")
plt.close()

# 7. Monthly utilization trend
monthly = df.groupby("Month").apply(lambda x: (x["Status"] == "Completed").mean() * 100)
plt.figure(figsize=(12, 5))
monthly.plot(kind="line", marker="o", color="darkorange")
plt.title("Monthly Utilization Rate Trend (%)")
plt.ylabel("Utilization Rate (%)")
plt.xticks(rotation=45)
plt.tight_layout()
plt.savefig("monthly_utilization_trend.png")
plt.close()

# 8. No-show rate by booking lead time bucket
bins = [-1, 3, 7, 14, 100]
labels = ["0-3 days", "4-7 days", "8-14 days", "15+ days"]
df["LeadTimeBucket"] = pd.cut(df["BookingLeadDays"], bins=bins, labels=labels)
lead_no_show = df.groupby("LeadTimeBucket").apply(lambda x: (x["Status"] == "No-Show").mean() * 100)
print("\nNo-show rate by booking lead time bucket:\n", lead_no_show)

# 9. Export cleaned data for Power BI
df.to_csv("../data/healthcare_appointments_data_cleaned.csv", index=False)

print("\nAnalysis complete. Charts saved as PNG files. Cleaned dataset exported for Power BI.")

# ------------------------------------------------------------
# KEY INSIGHTS (example findings from this synthetic dataset)
# ------------------------------------------------------------
# 1. Overall no-show rate is around 14-15%, with certain
#    departments (e.g., Dermatology, ENT) showing higher rates
#    than others - a target for reminder-call/SMS interventions.
# 2. Average patient wait time varies notably by department,
#    with the busiest departments showing wait times 2-3x higher
#    than the least busy ones.
# 3. Appointments booked with longer lead times (15+ days) show
#    a higher no-show rate than same-week bookings, suggesting
#    the value of reminder systems closer to the appointment date.
# 4. Utilization rate (share of scheduled slots completed) shows
#    seasonal dips, useful for adjusting staffing schedules.
