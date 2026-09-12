/* Total Patients */
SELECT COUNT(DISTINCT id) as Total_patients from patients;
/* Total Encounters */
SELECT COUNT(*) as Total_Encounters FROM encounter;
/* Average encounters Per patient */
SELECT 
    CAST(COUNT(*) AS FLOAT) /
    COUNT(DISTINCT PATIENT) AS Avg_Encounters_Per_Patient
FROM encounter;
/* Repeated Patients */
SELECT PATIENT , COUNT(*) as Encounter_Count FROM encounter 
GROUP BY PATIENT HAVING COUNT(*) >1 ORDER BY Encounter_Count DESC; 
/* Segmenting Customers Based On Utilization */
WITH PatientVisit as (
SELECT PATIENT , COUNT(*) as Encounter_Count FROM encounter GROUP BY PATIENT)
SELECT 
   CASE
        WHEN Encounter_Count = 1 THEN 'Low Utilization'
        WHEN Encounter_Count BETWEEN 2 AND 4 THEN 'Moderate Utilization'
        WHEN Encounter_Count BETWEEN 5 and 9 THEN 'High Utilization'
        ELSE 'Very high Utilization'
    END AS Utilization_Segment ,
    COUNT(*) As Patient_Count 
    FROM PatientVisit
GROUP BY 
   CASE
        WHEN Encounter_Count = 1 THEN 'Low Utilization'
        WHEN Encounter_Count BETWEEN 2 AND 4 THEN 'Moderate Utilization'
        WHEN Encounter_Count BETWEEN 5 and 9 THEN 'High Utilization'
        ELSE 'Very high Utilization'
    END 
ORDER BY Patient_Count DESC;
/* Encounter Type Analysis */
SELECT ENCOUNTERCLASS, COUNT(*) AS Encounter_Count
FROM encounter
GROUP BY ENCOUNTERCLASS
ORDER BY Encounter_Count DESC;

SELECT ENCOUNTERCLASS , COUNT(*) as Encounter_Count ,
ROUND( COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (),
        2
    ) AS Encounter_Percentage
FROM encounter
GROUP BY ENCOUNTERCLASS ORDER BY Encounter_Count DESC;

/* Cost Analysis */
SELECT
    ENCOUNTERCLASS,
    COUNT(*) AS Encounter_Count,
    SUM(TOTAL_CLAIM_COST) AS Total_Claim_Cost,
    AVG(TOTAL_CLAIM_COST) AS Avg_Claim_Cost
FROM encounter
GROUP BY ENCOUNTERCLASS
ORDER BY Total_Claim_Cost DESC;

/* Payer Analysis */
SELECT
    p.NAME AS Payer_Name,
    COUNT(e.Id_x) AS Encounter_Count,
    SUM(e.TOTAL_CLAIM_COST) AS Total_Claim_Cost,
    SUM(e.PAYER_COVERAGE) AS Total_Payer_Coverage,
    SUM(e.TOTAL_CLAIM_COST - e.PAYER_COVERAGE) AS Patient_Responsibility
FROM encounter e
JOIN payers p
    ON e.PAYER = p.Id
GROUP BY p.NAME
ORDER BY Total_Claim_Cost DESC;