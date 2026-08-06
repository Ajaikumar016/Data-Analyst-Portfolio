# 🏥 Healthcare Appointment Data Analysis
*(Business Analysis Simulation Project)*

## Overview
Analysis of healthcare appointment data to identify appointment delays, no-show patterns, and operational performance gaps, supporting improved scheduling efficiency and reduced patient wait times.

## Business Problem
Clinic operations needed insight into where appointment scheduling was breaking down — high no-show departments, long patient wait times, and underutilized time slots — to improve efficiency and patient experience.

## Tools & Technologies
- **Excel** – Initial data review and validation
- **SQL** – Operational KPI queries (no-show rate, wait time, utilization)
- **Python (Pandas, Matplotlib, Seaborn)** – Data cleaning, transformation, and analysis
- **Power BI** – Dashboard tracking utilization, wait time, and efficiency KPIs

## Dataset
`data/healthcare_appointments_data.csv` — synthetic sample of ~2,500 appointments across 7 departments (2024) with fields:
`AppointmentID, AppointmentDate, Department, Doctor, AppointmentType, TimeSlot, ScheduledDurationMin, ActualDurationMin, WaitTimeMin, Status, PatientAge, PatientGender, BookingLeadDays`

> Note: This is a synthetically generated dataset built to demonstrate the analysis workflow for a business analysis simulation exercise. Replace with a real (de-identified) appointment dataset if available.

## Approach
1. **Data Cleaning & Transformation** – Removed duplicates, handled missing wait-time/duration values for non-completed appointments, bucketed booking lead times (`python/appointment_analysis.py`).
2. **Operational Analysis** – Calculated no-show rate, cancellation rate, utilization rate, and average wait time by department, doctor, and time slot.
3. **SQL Analysis** – Queried operational KPIs and trend data (`sql/healthcare_appointment_analysis.sql`).
4. **Dashboard Development** – Built a Power BI dashboard to track appointment utilization, wait time, and efficiency.
5. **Insight Generation** – Converted findings into scheduling and operations recommendations.

## Key KPIs Tracked
- Appointment Utilization Rate (% Completed)
- No-Show Rate (overall, by department, by lead time)
- Cancellation Rate by Appointment Type
- Average Patient Wait Time (by department, doctor, time slot)
- Monthly Utilization Trend
- Actual vs. Scheduled Duration Variance

## Key Insights
- Overall **no-show rate is ~14–15%**, with certain departments (e.g., Dermatology, ENT) running notably higher — a target for reminder-call/SMS interventions.
- **Average patient wait time varies significantly by department**, with the busiest departments showing wait times 2–3x higher than the least busy.
- Appointments booked **15+ days in advance show a higher no-show rate** than same-week bookings, highlighting the value of reminder systems closer to the appointment date.
- **Utilization rate dips seasonally**, useful input for adjusting staffing schedules month to month.

## Recommendations
- Implement automated SMS/call reminders 24–48 hours before appointments, prioritizing high lead-time bookings.
- Redistribute doctor schedules in high-wait-time departments during peak time slots.
- Introduce a standby/waitlist system to fill slots vacated by no-shows.
- Review appointment type scheduling policy for types with high cancellation rates.

## Files in this Folder
```
healthcare-appointment-analysis/
├── data/
│   └── healthcare_appointments_data.csv   # Sample dataset
├── sql/
│   └── healthcare_appointment_analysis.sql # KPI & operational queries
├── python/
│   └── appointment_analysis.py             # Cleaning, analysis & chart generation
├── powerbi/
│   └── dashboard_notes.md                  # Dashboard design notes
└── README.md
```

## How to Reproduce
1. Clone this repo and navigate to the project folder.
2. Run `python python/appointment_analysis.py` to clean data, compute KPIs, and generate charts.
3. Load the cleaned CSV into Power BI Desktop.
4. Rebuild dashboard visuals following notes in `powerbi/dashboard_notes.md`.
