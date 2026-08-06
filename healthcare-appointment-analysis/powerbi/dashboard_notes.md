# Power BI Dashboard – Build Notes

## Data Load
- Import `data/healthcare_appointments_data.csv` (or the cleaned export from the Python script).
- Create a Date table from `AppointmentDate`.

## Measures (DAX)
```DAX
Total Appointments = COUNTROWS(appointments)
Completed Appointments = CALCULATE(COUNTROWS(appointments), appointments[Status]="Completed")
Utilization Rate % = DIVIDE([Completed Appointments], [Total Appointments])
No-Show Rate % = DIVIDE(CALCULATE(COUNTROWS(appointments), appointments[Status]="No-Show"), [Total Appointments])
Cancellation Rate % = DIVIDE(CALCULATE(COUNTROWS(appointments), appointments[Status]="Cancelled"), [Total Appointments])
Avg Wait Time = CALCULATE(AVERAGE(appointments[WaitTimeMin]), appointments[Status]="Completed")
```

## Suggested Pages
1. **Operations Overview** – KPI cards (Utilization %, No-Show %, Cancellation %, Avg Wait Time), monthly trend line.
2. **Department Performance** – No-show rate and avg wait time by department (bar charts).
3. **Doctor & Time Slot View** – Appointment volume and wait time by doctor/time slot (matrix/heatmap).
4. **No-Show Drivers** – No-show rate by booking lead-time bucket, appointment type.

## Slicers/Filters
- Date range
- Department
- Doctor
- Appointment Type
- Status

## Formatting Tips
- Use a heatmap matrix (Department x Time Slot) to visually spot bottleneck slots.
- Color-code no-show rate cards red/amber/green against a target threshold (e.g., 10%).
