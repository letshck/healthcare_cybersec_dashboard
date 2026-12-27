select count(*) as total_vulnerabilities
from healthcare_cybersecurity_10k;

select* from healthcare_cybersecurity_10k;



DESCRIBE healthcare_cybersecurity_10k;

CREATE VIEW vulnerability_analysis AS
SELECT
    CVE_ID,
    Keyword,

    STR_TO_DATE(Published, '%d-%m-%Y') AS Published_Date,
    STR_TO_DATE(Last_Modified, '%d-%m-%Y') AS Last_Modified_Date,

    Status,
    Description,
    Severity,

    CAST(CVSS_Score AS DECIMAL(4,1)) AS CVSS_Score,

    Attack_Vector,
    Weakness,
    Reference

FROM healthcare_cybersecurity_10k;

drop view vulnerability_analysis;

select 
sum(case when CVE_ID is null or cve_id ='' then 1 else 0 end) as missing_cve,
sum(case when Severity is null or Severity ='' then 1 else 0 end) as missing_severity,
sum(case when CVSS_Score is null or CVSS_Score ='' then 1 else 0 end) as missing_cvss

from healthcare_cybersecurity_10k
;

SELECT *
FROM healthcare_cybersecurity_10k
WHERE Severity IS NULL
   OR Severity = ''
   OR CVSS_Score IS NULL
   OR CVSS_Score = '';

select CVE_ID, count(*) from healthcare_cybersecurity_10k
group by CVE_ID
having count(*) > 1;



select distinct Severity from healthcare_cybersecurity_10k order by Severity;

select * from healthcare_cybersecurity_10k 
where Severity is null;

SELECT DISTINCT Attack_Vector
FROM healthcare_cybersecurity_10k
ORDER BY Attack_Vector;

SELECT DISTINCT Status
FROM healthcare_cybersecurity_10k
ORDER BY Status;

select * from healthcare_cybersecurity_10k 
where CVSS_Score <> '' and (CAST(CVSS_Score as DECIMAL(4,1)) < 0 OR CAST(CVSS_Score as decimal(4,1)) > 10);

select *
from healthcare_cybersecurity_10k
where str_to_date(Published,'%d-%m-%Y') is null OR STR_TO_DATE(Last_Modified,'%d-%m-%Y') IS NULL;


select distinct Status 
from healthcare_cybersecurity_10k;


create view vulnerability_cleaned
AS 
select trim(CVE_ID) as CVE_ID,
trim(Keyword) as Keyword,
str_to_date(Published, '%d-%m-%Y') as published_date,
str_to_date(Last_Modified, '%d-%m-%Y') as Last_Modified_date,
trim(Status) as Status,
TRIM(Description) AS Description,
TRIM(Severity) AS Severity,
cast(CVSS_Score as decimal(4,1))as cvss_score,
trim(Attack_Vector) as attack_vector,
TRIM(Weakness) AS Weakness,
TRIM(Reference) AS Reference,
YEAR(str_to_date(Published,'%d-%m-%Y')) as published_year,
MONTHNAME(STR_TO_DATE(Published,'%d-%m-%Y')) AS Published_Month
From healthcare_cybersecurity_10k
where 
Severity is not null AND
Severity not in ('', 'N/A') AND
CVSS_Score is not NULL and
CVSS_Score not in ('', 'N/A');

SELECT *
FROM vulnerability_cleaned
LIMIT 10;

select count(*)from vulnerability_cleaned;

SELECT COUNT(*) AS Total_Vulnerabilities
FROM vulnerability_cleaned;

SELECT ROUND(AVG(CVSS_Score),2) AS Average_CVSS
FROM vulnerability_cleaned;


SELECT MAX(CVSS_Score) AS Highest_Risk
FROM vulnerability_cleaned;

SELECT COUNT(*) AS Critical_Vulnerabilities
FROM vulnerability_cleaned
WHERE CVSS_Score >= 9;

SELECT COUNT(DISTINCT Weakness) AS Weakness_Types
FROM vulnerability_cleaned;

SELECT
    Severity,
    COUNT(*) AS Total
FROM vulnerability_cleaned
GROUP BY Severity
ORDER BY Total DESC;


SELECT
    Attack_Vector,
    COUNT(*) AS Total
FROM vulnerability_cleaned
GROUP BY Attack_Vector
ORDER BY Total DESC;


SELECT
    Status,
    COUNT(*) AS Total
FROM vulnerability_cleaned
GROUP BY Status
ORDER BY Total DESC;


SELECT
    Published_Year,
    COUNT(*) AS Vulnerabilities
FROM vulnerability_cleaned
GROUP BY Published_Year
ORDER BY Published_Year;

SELECT
    Published_Month,
    COUNT(*) AS Total
FROM vulnerability_cleaned
GROUP BY Published_Month;

SELECT
    Keyword,
    COUNT(*) AS Total
FROM vulnerability_cleaned
GROUP BY Keyword
ORDER BY Total DESC
LIMIT 10;

SELECT
    Weakness,
    COUNT(*) AS Total
FROM vulnerability_cleaned
GROUP BY Weakness
ORDER BY Total DESC
LIMIT 10;

SELECT
    Severity,
    ROUND(AVG(CVSS_Score),2) AS Average_Score
FROM vulnerability_cleaned
GROUP BY Severity
ORDER BY Average_Score DESC;

SELECT
    CVE_ID,
    CVSS_Score
FROM vulnerability_cleaned
ORDER BY CVSS_Score DESC
LIMIT 10;

SELECT
    CVE_ID,
    Last_Modified_Date
FROM vulnerability_cleaned
ORDER BY Last_Modified_Date DESC
LIMIT 10;