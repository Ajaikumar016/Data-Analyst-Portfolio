/* ============================================================
   HEALTHCARE APPOINTMENT DATA ANALYSIS - SQL ANALYSIS
   Dataset: healthcare_appointments_data.csv
   Purpose: Identify appointment delays, no-show patterns, and
            operational performance gaps.
   ============================================================ */

CREATE TABLE appointments (
    AppointmentID         INT PRIMARY KEY,
    AppointmentDate        DATE,
    Department              VARCHAR(50),
    Doctor                  VARCHAR(50),
    AppointmentType          VARCHAR(30),
    TimeSlot                 VARCHAR(20),
    ScheduledDurationMin       INT,
    ActualDurationMin          INT,
    WaitTimeMin                 INT,
    Status                       VARCHAR(20),
    PatientAge                    INT,
    PatientGender                  VARCHAR(10),
    BookingLeadDays                 INT
);

-- 1. Overall appointment status breakdown (utilization overview)
SELECT
    Status,
    COUNT(*) AS Appointment_Count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM appointments), 1) AS Pct_Of_Total
FROM appointments
GROUP BY Status
ORDER BY Appointment_Count DESC;

-- 2. No-show rate by department
SELECT
    Department,
    COUNT(*) AS Total_Appointments,
    SUM(CASE WHEN Status = 'No-Show' THEN 1 ELSE 0 END) AS No_Shows,
    ROUND(SUM(CASE WHEN Status = 'No-Show' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS No_Show_Rate_Pct
FROM appointments
GROUP BY Department
ORDER BY No_Show_Rate_Pct DESC;

-- 3. Average patient wait time by department (completed appointments only)
SELECT
    Department,
    ROUND(AVG(WaitTimeMin), 1) AS Avg_Wait_Time_Min,
    ROUND(MAX(WaitTimeMin), 1) AS Max_Wait_Time_Min
FROM appointments
WHERE Status = 'Completed'
GROUP BY Department
ORDER BY Avg_Wait_Time_Min DESC;

-- 4. Doctor-level performance (utilization & wait time)
SELECT
    Doctor,
    COUNT(*) AS Total_Appointments,
    SUM(CASE WHEN Status = 'Completed' THEN 1 ELSE 0 END) AS Completed_Appointments,
    ROUND(AVG(CASE WHEN Status = 'Completed' THEN WaitTimeMin END), 1) AS Avg_Wait_Time_Min
FROM appointments
GROUP BY Doctor
ORDER BY Total_Appointments DESC;

-- 5. Appointment volume by time slot (identify peak/bottleneck slots)
SELECT
    TimeSlot,
    COUNT(*) AS Total_Appointments,
    ROUND(AVG(CASE WHEN Status = 'Completed' THEN WaitTimeMin END), 1) AS Avg_Wait_Time_Min
FROM appointments
GROUP BY TimeSlot
ORDER BY TimeSlot;

-- 6. Cancellation rate by appointment type
SELECT
    AppointmentType,
    COUNT(*) AS Total_Appointments,
    SUM(CASE WHEN Status = 'Cancelled' THEN 1 ELSE 0 END) AS Cancellations,
    ROUND(SUM(CASE WHEN Status = 'Cancelled' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Cancellation_Rate_Pct
FROM appointments
GROUP BY AppointmentType
ORDER BY Cancellation_Rate_Pct DESC;

-- 7. Booking lead time vs. no-show correlation (bucketed)
SELECT
    CASE
        WHEN BookingLeadDays <= 3 THEN '0-3 days'
        WHEN BookingLeadDays <= 7 THEN '4-7 days'
        WHEN BookingLeadDays <= 14 THEN '8-14 days'
        ELSE '15+ days'
    END AS Lead_Time_Bucket,
    COUNT(*) AS Total_Appointments,
    ROUND(SUM(CASE WHEN Status = 'No-Show' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS No_Show_Rate_Pct
FROM appointments
GROUP BY Lead_Time_Bucket
ORDER BY MIN(BookingLeadDays);

-- 8. Monthly appointment volume and utilization trend
SELECT
    DATE_FORMAT(AppointmentDate, '%Y-%m') AS Month,
    COUNT(*) AS Total_Appointments,
    SUM(CASE WHEN Status = 'Completed' THEN 1 ELSE 0 END) AS Completed,
    ROUND(SUM(CASE WHEN Status = 'Completed' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Utilization_Rate_Pct
FROM appointments
GROUP BY DATE_FORMAT(AppointmentDate, '%Y-%m')
ORDER BY Month;

-- 9. Actual vs scheduled duration variance (schedule accuracy)
SELECT
    Department,
    ROUND(AVG(ActualDurationMin - ScheduledDurationMin), 1) AS Avg_Duration_Variance_Min
FROM appointments
WHERE Status = 'Completed'
GROUP BY Department
ORDER BY Avg_Duration_Variance_Min DESC;
