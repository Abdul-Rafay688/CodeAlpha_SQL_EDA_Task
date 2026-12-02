# Employment & Unemployment in Pakistan

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-4169E1?logo=postgresql&logoColor=white)
![SQL](https://img.shields.io/badge/Language-SQL-lightgrey)
![CodeAlpha](https://img.shields.io/badge/CodeAlpha-Data%20Analytics%20Internship-blue)

Who is out of work in Pakistan, and does it look different for men and women? I explored this across **131 districts** using only SQL (PostgreSQL). This is my **Task 2 (EDA)** project for the CodeAlpha Data Analytics Internship.

## The Data

[Pakistan Employment Dataset 2023](https://www.kaggle.com/datasets/mabdullahsajid/pakistan-employment-dataset-2023) by Abdullah Sajid (Kaggle, Open Database License). It has 4,730 rows covering labour force, unemployment, participation and literacy by district, split into Rural / Urban and Male / Female.

> The author doesn't say where the numbers come from or which year they describe, so treat everything here as **exploratory, not official statistics**.

## What I Did

- **Cleaned the raw data:** removed 24 duplicate rows, turned `-` placeholders into proper missing values (without filling them in), fixed typos like `56..0`, corrected 9 misspelled district names and converted text to numbers.
- **Checked the data's quality:** Male + Female matched Total in 99.1% of rows, and Employed + Unemployed matched the Labour Force in 99.2%. I flagged the oddities instead of hiding them.
- **Answered five questions** with SQL, using medians (the middle value) so a few extreme districts wouldn't skew the picture.

## What I Used

PostgreSQL, pgAdmin (to import the data), VS Code with SQLTools (to write and run queries), Git and GitHub.
SQL used: `UPDATE`, `CASE WHEN`, `GROUP BY`, CTEs, views, `PERCENTILE_CONT` and `corr()`.

---

## Questions & What I Found

### 1. Which provinces have the highest unemployment?

![Unemployment rate by province](Images/Unemployment_Rate_by_Province.png)

| Province | Unemployment rate |
|---|---:|
| Khyber Pakhtunkhwa | **8.8%** |
| Punjab | 6.8% |
| Balochistan | 5.6% |
| Sindh | **3.9%** |

**Insight:** Khyber Pakhtunkhwa is highest and Sindh lowest. That order matches the official Labour Force Survey 2024-25, which is reassuring (only the order is comparable, since the years differ). Urban unemployment is higher than rural in all four provinces.

### 2. Is unemployment higher in cities than in the countryside?

Yes. The median is **7.2% in urban districts** and **4.7% in rural ones**. Out of 113 districts that have both numbers, urban is higher in **86 (76%)**.

**Insight:** Rural work like farming and family labour is often counted as employment, while cities have more people actively searching for jobs.

### 3. Do districts with more literate women have more women working?

| Group | Correlation |
|---|---:|
| All districts | -0.29 |
| Rural only | 0.00 |
| Urban only | +0.10 |

**Insight:** Overall it looks like more literacy goes with *fewer* women working, which sounds wrong, and it is. Inside rural districts and inside urban districts there is basically **no link**. Rural districts have lower literacy but more women doing farm work, and urban districts are the reverse. Mixing the two groups creates a pattern that isn't really there.

### 4. How big is the gap between men and women at work?

![Female vs male participation by district](Images/Female_vs_Male%20Participation_by_District.png)

Median participation is about **59-75% for men** in every province and area. For women it ranges from **4.7%** (urban Balochistan) to **33.9%** (rural Punjab). Women's median unemployment is also higher: **9.8% vs 5.6%**.

**Insight:** This is the biggest pattern in the whole dataset. Eight rural districts report women's participation above 50% (Dera Bugti is 91.1%). That could be unpaid family farm work, or a data problem, so I flagged these rows instead of removing them.

### 5. What goes together with high unemployment?

| Measure | Correlation with unemployment |
|---|---:|
| Services share of jobs | **+0.43** |
| Literacy | **+0.34** |
| Agriculture share of jobs | **-0.43** |
| Participation rate | **-0.33** |

**Insight:** High unemployment shows up in urban, more educated, services-based districts, and low unemployment where farming dominates. Several of these links weaken once rural and urban are separated (literacy drops from +0.34 to +0.11 in urban areas), so part of this is just the urban-rural divide. A correlation is not a cause.

---

## Things to Keep in Mind

- The source and year of the data are unknown, so it may not match official figures.
- About 25% of female unemployment rates are missing. I didn't fill them in, so some answers cover fewer districts.
- Medians treat small and large districts equally. (Provincial rates are rebuilt from raw counts to avoid this.)
- These are descriptive results, not statistical tests, and I couldn't verify a few odd values.

## What I Learned

- Cleaning takes more thought than analysis, and every choice changes the results.
- Medians and averages can tell different stories when a few districts are extreme.
- Mixing groups can create fake patterns, so splitting by a key variable can change a conclusion completely.
- Checking that numbers add up catches real problems.

## Credits


Dataset: Abdullah Sajid, Kaggle (Open Database License). Provincial comparison: Pakistan Bureau of Statistics, Labour Force Survey 2024-25, as reported by The Express Tribune.

**Rafay** | [GitHub: Abdul-Rafay688](https://github.com/Abdul-Rafay688)