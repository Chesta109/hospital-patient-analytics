USE HealthcareAnalytics;
GO

/* Encounters over Years */
SELECT YEAR(START) as Encounter_Year , COUNT(*) AS Total_encounters FROM encounter
GROUP BY YEAR(START)
ORDER BY Encounter_Year;

/* Encounters over Months */
SELECT 
   YEAR(START) as Encounter_year , MONTH(START) as Encounter_Month , COUNT(*) as Total_Encounters 
   FROM encounter GROUP BY YEAR(START) , MONTH(START) ORDER BY Encounter_year , Encounter_Month ;

/* Top -10 High Utilization Patients */
SELECT TOP 10 PATIENT , COUNT(*) AS Encounter_count , SUM(TOTAL_CLAIM_COST) as Total_claim 
FROM encounter GROUP BY PATIENT ORDER BY Encounter_count DESC;

/* Is encounter duration associated with high claim cost */
SELECT
    ENCOUNTERCLASS,

    ROUND(AVG(DATEDIFF(MINUTE, START, STOP) / 60.0), 2) AS Avg_Duration_Hours,
    ROUND( AVG(TOTAL_CLAIM_COST),2) AS Avg_Claim_Cost
    FROM encounter WHERE STOP IS NOT NULL GROUP BY ENCOUNTERCLASS
    ORDER BY Avg_Claim_Cost DESC;

/* Most Frequently Used Procedures */
SELECT TOP 10 DESCRIPTION as Procedure_name , COUNT(*) As Procedure_Count 
FROM procedures GROUP BY DESCRIPTION ORDER BY Procedure_Count DESC;

/* Most Expensive Procedures */
SELECT TOP 10 DESCRIPTION as Procedure_name , COUNT(*) AS Procedure_Count ,
SUM(BASE_COST) as Total_Procedure_cost , AVG(BASE_COST) AS Average_Procedure_Cost 
FROM procedures GROUP BY DESCRIPTION ORDER BY Average_Procedure_Cost DESC;

/* Pateints returned within 30 days of their previous encounter */
With PatientEncounter AS(
SELECT PATIENT , START , STOP ,ENCOUNTERCLASS ,
LAG(START) OVER(PARTITION BY PATIENT ORDER BY START) AS Previous_Encounter_date
FROM encounter )
SELECT COUNT(*) AS Total_Return_Encounters ,
SUM(
        CASE
            WHEN DATEDIFF(
                DAY, Previous_Encounter_date,START
            ) <= 30
            THEN 1
            ELSE 0
        END
    ) AS Readmissions_Within_30_Days
FROM PatientEncounter WHERE Previous_Encounter_date IS NOT NULL;

/* Patients Repeatedly Return within 30 days */
WITH PatientEncounters AS
(
    SELECT PATIENT,START,
    LAG(START) OVER ( PARTITION BY PATIENT ORDER BY START ) AS Previous_Encounter_Date
    FROM encounter
)

SELECT TOP 10
    PATIENT,COUNT(*) AS Readmission_Count

FROM PatientEncounters

WHERE Previous_Encounter_Date IS NOT NULL
AND DATEDIFF(DAY,Previous_Encounter_Date,START ) <= 30
GROUP BY PATIENT
ORDER BY Readmission_Count DESC;