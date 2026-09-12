#  Hospital Patient Analytics

### End-to-End Healthcare Data Analytics Project using SQL, Python & Power BI

An interactive healthcare analytics project designed to transform hospital patient and encounter data into meaningful **patient, operational, utilization, and financial insights**.

The project combines **SQL data analysis, Python-based data preparation, and Power BI dashboarding** to provide a 360° view of hospital performance.

---

##  Project Overview

Healthcare organizations generate large amounts of patient, encounter, procedure, payer, and cost data.

This project analyzes that data to answer important business questions such as:

- How many patients and encounters does the hospital handle?
- Which encounter types contribute the most to hospital utilization?
- How are healthcare costs distributed across payers?
- What is the average encounter cost?
- What percentage of patients are repeat patients?
- Which patient age groups generate the highest utilization?
- Which procedures are performed most frequently?
- How does hospital utilization change over time?
- How does encounter volume relate to cost?

The final solution is presented through an interactive **Power BI Healthcare Intelligence Dashboard**.

---

#  Technologies Used

<p align="left">

<a href="https://www.microsoft.com/en-us/sql-server">
<img src="https://img.shields.io/badge/SQL%20Server-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white"/>
</a>

<a href="https://www.python.org/">
<img src="https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white"/>
</a>

<a href="https://powerbi.microsoft.com/">
<img src="https://img.shields.io/badge/Power%20BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black"/>
</a>

<a href="https://pandas.pydata.org/">
<img src="https://img.shields.io/badge/Pandas-150458?style=for-the-badge&logo=pandas&logoColor=white"/>
</a>

<a href="https://numpy.org/">
<img src="https://img.shields.io/badge/NumPy-013243?style=for-the-badge&logo=numpy&logoColor=white"/>
</a>

<a href="https://matplotlib.org/">
<img src="https://img.shields.io/badge/Matplotlib-11557C?style=for-the-badge&logo=matplotlib&logoColor=white"/>
</a>

<a href="https://learn.microsoft.com/en-us/dax/">
<img src="https://img.shields.io/badge/DAX-005A9C?style=for-the-badge&logo=microsoft&logoColor=white"/>
</a>

<a href="https://learn.microsoft.com/en-us/power-query/">
<img src="https://img.shields.io/badge/Power%20Query-742774?style=for-the-badge&logo=microsoft&logoColor=white"/>
</a>

</p>

---

#  Dashboard Overview

The Power BI solution is divided into three analytical perspectives:

### 1️⃣ Executive Overview
Provides a high-level view of:

- Total Patients
- Total Encounters
- Average Encounter Cost
- Repeat Patient Rate
- Payer Coverage
- Healthcare Cost by Payer
- Utilization vs Cost
- Care Setting Distribution
- Hospital Utilization Trend

### 2️⃣ Patient & Care Intelligence

Focuses on patient demographics and care utilization:

- Patient population by age and gender
- Repeat vs single-encounter patients
- Average encounter duration
- Procedures per encounter
- Patient utilization patterns
- Encounter behavior across different age groups

### 3️⃣ Operations & Financial Intelligence

Focuses on hospital operations and financial performance:

- Total Encounters
- Total Healthcare Cost
- Total Payer Coverage
- Average Encounter Cost
- Cost per Patient
- Coverage Analysis
- Encounter Type Performance
- Procedure Analysis

---

#  Dashboard Preview

## Executive Overview

![Executive Overview](Dashboard/Overview.png)

The executive page provides a management-level snapshot of hospital performance and patient activity.

### Key KPIs

| KPI | Value |
|---|---:|
| Total Patients | **974** |
| Total Encounters | **28K** |
| Average Encounter Cost | **116.18** |
| Repeat Patient Rate | **87.68%** |
| Payer Coverage | **$31.10M** |

---

## Patient & Care Intelligence

![Patient & Care Intelligence](Dashboard/Patient.png)

This page explores patient demographics, encounter behavior and care utilization.

### Key Metrics

| KPI | Value |
|---|---:|
| Total Patients | **974** |
| Cost per Patient | **3.33K** |
| Average Encounter Duration | **7.27** |
| Repeat Patient Rate | **87.68%** |
| Procedures per Encounter | **1.71** |


---

## Operations & Financial Intelligence

![Operations & Financial Intelligence](Dashboard/Operation.png)

This page focuses on the financial and operational side of healthcare delivery.

### Key Metrics

| KPI | Value |
|---|---:|
| Total Encounters | **28K** |
| Total Healthcare Cost | **$108.76M** |
| Total Payer Coverage | **$31.10M** |
| Average Encounter Cost | **116.18** |
| Cost per Patient | **3.33K** |

The page provides analysis of:

- Healthcare coverage
- Encounter types
- Procedure volumes
- Operational utilization
- Financial performance

---

#  Key Business Insights

###  Patient Insights

- The hospital serves approximately **974 unique patients**.
- **87.68% of patients are repeat patients**, indicating strong recurring utilization.
- Patients aged **75+ represent the largest patient group** in the analyzed population.
- Patient utilization varies significantly across age groups.

###  Encounter Insights

- Approximately **28K encounters** are recorded in the dataset.
- **Ambulatory encounters contribute the largest share** of overall encounters.
- Outpatient and urgent care also contribute significantly to hospital activity.
- Encounter volumes show noticeable changes across different years.

###  Financial Insights

- Total healthcare cost reaches approximately **$108.76M**.
- Total payer coverage is approximately **$31.10M**.
- The overall average encounter cost is approximately **116.18**.
- Cost patterns vary considerably across payer categories.

###  Procedure Insights

The most frequently performed procedures include:

1. Assessment of health and social care needs
2. Hospice care
3. Depression screening
4. Patient health questionnaire screening
5. Substance-use assessment

These procedures provide insight into the types of healthcare services most frequently utilized.

---

#  Business Questions Answered

This project was built around real analytical questions rather than simply creating visual charts.

### Patient Analytics

- Who are the major patient demographics?
- Which age groups have the highest encounter volumes?
- What percentage of patients return for additional encounters?
- How does utilization differ between age groups?

### Operational Analytics

- Which encounter classes are used most frequently?
- Which care settings generate the highest activity?
- How does hospital utilization change over time?
- Which procedures contribute the highest volume?

### Financial Analytics

- Which payers contribute the highest healthcare costs?
- What is the average cost per encounter?
- What is the cost per patient?
- How does encounter volume relate to average cost?
- What proportion of healthcare costs is covered by payers?

---

#  SQL Analysis

SQL was used to perform structured healthcare data analysis before visualization.

The project includes analytical techniques such as:

- `SELECT`
- `WHERE`
- `GROUP BY`
- `ORDER BY`
- Aggregate functions
- `JOIN`
- `CASE`
- Subqueries
- Common Table Expressions (CTEs)
- Window Functions
- Ranking
- Patient-level analysis
- Encounter-level analysis
- Financial aggregation
- Trend analysis

### Example Analytical Query

```sql
WITH EncounterSummary AS
(
    SELECT
        ENCOUNTERCLASS,
        COUNT(*) AS Total_Encounters,
        AVG(TOTAL_CLAIM_COST) AS Avg_Encounter_Cost
    FROM Encounters
    GROUP BY ENCOUNTERCLASS
)
SELECT *
FROM EncounterSummary
ORDER BY Total_Encounters DESC;
```

---

#  Python Data Analysis

Python was used for data preparation, exploration, validation and analytical understanding.

### Python Workflow

```text
Raw Healthcare Data
        ↓
Data Loading
        ↓
Data Cleaning
        ↓
Missing Value Analysis
        ↓
Duplicate Detection
        ↓
Data Type Validation
        ↓
Exploratory Data Analysis
        ↓
Business Analysis
        ↓
Power BI
```


#  End-to-End Project Workflow

```text
                    ┌────────────────────┐
                    │   Raw Dataset      │
                    └─────────┬──────────┘
                              │
                              ▼
                    ┌────────────────────┐
                    │ Python Cleaning    │
                    │ & EDA              │
                    └─────────┬──────────┘
                              │
                              ▼
                    ┌────────────────────┐
                    │ SQL Analysis       │
                    │ CTEs / Joins /     │
                    │ Window Functions   │
                    └─────────┬──────────┘
                              │
                              ▼
                    ┌────────────────────┐
                    │ Power Query        │
                    │ Transformation     │
                    └─────────┬──────────┘
                              │
                              ▼
                    ┌────────────────────┐
                    │ Data Model         │
                    │ & Relationships    │
                    └─────────┬──────────┘
                              │
                              ▼
                    ┌────────────────────┐
                    │ DAX Measures       │
                    │ & KPIs             │
                    └─────────┬──────────┘
                              │
                              ▼
                    ┌────────────────────┐
                    │ Power BI Dashboard │
                    └────────────────────┘
```


#  Why This Project Is Different

This project goes beyond basic dashboard creation.

### Business-first approach

Instead of only visualizing data, the project focuses on answering actual healthcare management questions.

### Multi-layer analytics

The solution combines:

```text
Python
   +
SQL
   +
Power Query
   +
DAX
   +
Power BI
```

### Three analytical perspectives

The dashboard separates insights into:

```text
Executive Performance
        ↓
Patient & Care Intelligence
        ↓
Operations & Financial Intelligence
```

This makes the dashboard useful for different stakeholders such as:

- Hospital Management
- Operations Teams
- Finance Teams
- Healthcare Analysts
- Care Management Teams

---

#  Project Structure

```text
Hospital-Patient-Analytics/
│
├── Dataset/
│   ├── Raw/
│   └── Cleaned/
│
├── python/
│   ├── 01_data_cleaning.ipynb
│
├── sql/
│   ├── 02-Analysis.sql
│   ├── 03_Advance_Analysis.sql
│   └── SQL-01-Data.sql
│
│
├── Dashboard/
│   ├── Overview.png
│   ├── Patient.png
│   └── Operation.png
│
└── README.md
```

---

#  Skills Demonstrated

```text
Data Cleaning
Data Understanding
Exploratory Data Analysis
SQL Analysis
Advanced SQL
Common Table Expressions
Window Functions
Data Transformation
Power Query
DAX
Data Modeling
Healthcare Analytics
KPI Development
Dashboard Design
Business Intelligence
Data Storytelling
```

---


#  Project Highlights

```text
✔ End-to-End Data Analytics Project
✔ Healthcare Domain
✔ Python Data Cleaning & EDA
✔ SQL Basic & Advanced Analysis
✔ CTE & Window Function Analysis
✔ Power Query Transformation
✔ DAX Measures & KPIs
✔ Interactive Power BI Dashboard
✔ Patient + Operational + Financial Analytics
✔ Business-Oriented Insights
```

---


## ⭐ Give the Project a Star

If you found this healthcare analytics project useful or interesting, consider giving the repository a ⭐.

**Built with SQL + Python + Power BI | Turning Healthcare Data into Actionable Intelligence 📊🏥**
