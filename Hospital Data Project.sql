Drop Table If Exists Hospital_Data;
Create Table Hospital_Data(
        Hospital_Name VARCHAR(100) NOT NULL,	
        City VARCHAR(50),
        Department VARCHAR(50),
        Doctors_Count INT,
        Patients_Count	INT,
        Admission_Date DATE,
        Discharge_Date	DATE,
        Medical_Expenses NUMERIC(10,2)
);

SELECT * FROM Hospital_Data;

/* 1.Total Number of Patients
Write an SQL query to find the total number of patients across all hospitals.*/

SELECT COUNT(*) AS total_patients
FROM hospital_data;


/*2.Average Number of Doctors per Hospital
Retrieve the average count of doctors available in each hospital.*/
SELECT Hospital_Name,
       AVG(Doctors_Count) AS avg_doctors
FROM hospital_data
GROUP BY Hospital_Name;


/*3.Top 3 Departments with the Highest Number of Patients
Find the top 3 hospital departments that have the highest number of patients.*/
SELECT Department,
       COUNT(*) AS total_patients
FROM hospital_data
GROUP BY Department
ORDER BY total_patients DESC
LIMIT 3;


/*4.
Hospital with the Maximum Medical Expenses
Identify the hospital that recorded the highest medical expenses.*/
SELECT Hospital_Name,
       SUM(Medical_Expenses) AS total_expenses
FROM hospital_data
GROUP BY Hospital_Name
ORDER BY total_expenses DESC
LIMIT 1;


/*5.Daily Average Medical Expenses
Calculate the average medical expenses per day for each hospital.*/
SELECT Hospital_Name,
       AVG(Medical_Expenses) AS avg_daily_expense
FROM hospital_data
GROUP BY Hospital_Name;


/*6.Longest Hospital Stay
Find the patient with the longest stay by calculating the difference between Discharge Date and Admission Date.*/
SELECT *,
       (Discharge_Date - Admission_Date) AS stay_days
FROM hospital_data
ORDER BY stay_days DESC
LIMIT 1;


/*7.Total Patients Treated Per City
Count the total number of patients treated in each city.*/
SELECT City,
       COUNT(*) AS total_patients
FROM hospital_data
GROUP BY City;


/*8.Average Length of Stay Per Department
Calculate the average number of days patients spend in each department.*/
SELECT Department,
       AVG(Discharge_Date - Admission_Date) AS avg_stay_days
FROM hospital_data
GROUP BY Department;


/*9.Identify the Department with the Lowest Number of Patients
Find the department with the least number of patients.*/
SELECT Department,
       COUNT(*) AS total_patients
FROM hospital_data
GROUP BY Department
ORDER BY total_patients ASC
LIMIT 1;


/*10.Monthly Medical Expenses Report
Group the data by month and calculate the total medical expenses for each month.*/

SELECT 
       DATE_TRUNC('month', Admission_Date) AS month,
       SUM(Medical_Expenses) AS total_expenses
FROM hospital_data
GROUP BY month
ORDER BY month;




SELECT 
       TRIM(TO_CHAR(Admission_Date, 'Month')) AS month_name,
       SUM(Medical_Expenses) AS total_expenses
FROM hospital_data
GROUP BY month_name
ORDER BY MIN(Admission_Date);



