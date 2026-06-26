CREATE TABLE hospital_patients (
    Patient_ID INT,
    Age INT,
    Gender VARCHAR(20),
    "Condition" VARCHAR(100),
    Medication VARCHAR(100),
    Admission_Date DATE,
    Discharge_Date DATE,
    Patient_State VARCHAR(50),
    Year_of_Admission INT,
    Length_of_Stay INT,
    Readmission VARCHAR(20),
    Outcome VARCHAR(50),
    Satisfaction INT,
    Insurance_Claimed VARCHAR(20),
    Total_Cost NUMERIC(12,2)
);


SELECT * FROM hospital_patients;


SELECT COUNT(*)
FROM hospital_patients;

---data validation---
SELECT * 
FROM hospital_patients
LIMIT 10;


SELECT COUNT(*) - COUNT(age)
FROM hospital_patients;

SELECT ROUND(AVG(age),2) AS average_age
FROM hospital_patients;

SELECT gender,
       COUNT(*) AS patients
FROM hospital_patients
GROUP BY gender;

SELECT patient_state,
       COUNT(*) AS patients
FROM hospital_patients
GROUP BY patient_state
ORDER BY patients DESC;

SELECT "Condition",
       COUNT(*) AS cases
FROM hospital_patients
GROUP BY "Condition"
ORDER BY cases DESC;

SELECT "Condition",
       ROUND(AVG(total_cost),2) AS avg_cost
FROM hospital_patients
GROUP BY "Condition"
ORDER BY avg_cost DESC;

SELECT "Condition",
       ROUND(AVG(length_of_stay),2) AS avg_stay
FROM hospital_patients
GROUP BY "Condition"
ORDER BY avg_stay DESC;

SELECT readmission,
       COUNT(*) AS patients
FROM hospital_patients
GROUP BY readmission;

SELECT outcome,
       COUNT(*) AS patients
FROM hospital_patients
GROUP BY outcome;

SELECT ROUND(AVG(satisfaction),2)
FROM hospital_patients

SELECT "Condition",
       ROUND(AVG(satisfaction),2) AS avg_satisfaction
FROM hospital_patients
GROUP BY "Condition"
ORDER BY avg_satisfaction DESC;


SELECT insurance_claimed,
       COUNT(*) AS patients
FROM hospital_patients
GROUP BY insurance_claimed;


SELECT insurance_claimed,
       ROUND(AVG(total_cost),2) AS avg_cost
FROM hospital_patients
GROUP BY insurance_claimed;

CREATE VIEW patient_summary AS
SELECT
    patient_state,
    gender,
    COUNT(*) AS total_patients,
    ROUND(AVG(age),2) AS avg_age,
    ROUND(AVG(total_cost),2) AS avg_cost
FROM hospital_patients
GROUP BY patient_state, gender;

SELECT *
FROM patient_summary;

SELECT datname
FROM pg_database;

SELECT current_database();

SELECT version();

ALTER USER postgres
WITH PASSWORD 'Postgres@123';