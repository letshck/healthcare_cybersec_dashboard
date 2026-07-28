# Healthcare Cybersecurity Vulnerability Analysis

## Business problem
Healthcare organizations run a large and often outdated mix of connected
medical devices and systems (imaging equipment, patient monitors, hospital
software), making vulnerability management a critical but resource-limited
task. Security teams need to know which vulnerabilities matter most —
by severity, by how they're exploited, and by which products/technologies
are most frequently affected — to prioritize patching under limited time
and staff. This project analyzes a 10,000-record healthcare-sector CVE
(Common Vulnerabilities and Exposures) dataset to answer exactly that.

## Data source
Healthcare-sector CVE dataset (`healthcare_cybersecurity_10k`), containing
fields: CVE_ID, Keyword, Published/Last Modified dates, Status, Description,
Severity, CVSS_Score, Attack_Vector, Weakness (CWE), and Reference.
[Add exact source — e.g. NVD/CVE feed, Kaggle dataset name, or wherever the
raw data originally came from]

## Project structure
```
healthcare_cybersecurity_10k       -- raw table, loaded into MySQL
vulnerability_cleaned (SQL view)    -- cleaned, analysis-ready view
Power BI dashboard                   -- 9 visuals + 5 slicers (see below)
```

## Tools & methods
- **SQL (MySQL Workbench)** — built a `vulnerability_cleaned` view that:
  - Trimmed whitespace across text fields (`TRIM`)
  - Parsed inconsistent date strings into proper `DATE` types (`STR_TO_DATE`)
  - Cast `CVSS_Score` from text to a numeric `DECIMAL(4,1)` for aggregation
  - Extracted `published_year` and `Published_Month` for trend analysis
  - Filtered out records with null/blank `Severity` or `CVSS_Score` to
    ensure downstream analysis only uses complete, valid records
- **Power BI** — built a 9-visual dashboard:
  1. KPI card — Total Vulnerabilities
  2. Donut chart — Severity breakdown (Critical/High/Medium/Low)
  3. Bar chart — Attack Vector distribution (Network/Local/Physical/Adjacent)
  4. Line chart — Vulnerabilities published per year (trend over time)
  5. Horizontal bar chart — Top 10 affected Keywords/technologies
  6. Horizontal bar chart — Top 10 Weaknesses (CWE categories)
  7. Table — Highest-CVSS (most dangerous) CVEs, sorted descending
  8. Column chart — Average CVSS score by Severity level
  9. Pie chart — Current Status of vulnerabilities (Modified/Deferred/Rejected)
  - 5 slicers for interactive filtering: Severity, Published Year, Attack
    Vector, Status, Keyword

## Key findings
- Total valid vulnerability records analyzed: **[X]**
- Severity breakdown: Critical **[%]**, High **[%]**, Medium **[%]**,
  Low **[%]**
- Most common attack vector: **[e.g. Network]** at **[%]** of records
- Vulnerabilities published per year: **[increasing/decreasing/flat]** trend,
  from **[X in earliest year]** to **[Y in latest year]**
- Most frequently affected keyword/technology: **[e.g. specific vendor or
  product]**
- Most common weakness (CWE) category: **[e.g. Buffer Overflow / Improper
  Input Validation]**
- Highest-severity CVE identified: **[CVE ID]** with a CVSS score of **[X]**
- Average CVSS score by severity: Critical **[X]**, High **[X]**,
  Medium **[X]**, Low **[X]**

## Business impact
This dashboard gives a healthcare security team a single view to prioritize
patching effort — surfacing which attack vectors and weakness categories
recur most often (guiding secure coding and infrastructure hardening
priorities), which specific technologies/products are most exposed
(informing vendor risk conversations), and which individual CVEs demand
immediate remediation based on CVSS severity.

## Techniques demonstrated
SQL view creation, data type casting and date parsing, text cleaning
(`TRIM`), filtering for data quality, Power BI DAX measures (`COUNTROWS`,
`AVERAGE`), Top N filtering, multi-visual interactive dashboard design with
cross-filtering slicers.
