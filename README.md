# Netflix_Content_Analysis

<!-- =========================
     PREMIUM DARK THEME README
     Replace placeholders:
     - yourusername
     - your-linkedin-url
     - your-email@example.com
     - assets/dashboard.gif
     - assets/dashboard-preview.png
     - assets/eda-preview.gif
     - assets/netflix-banner.gif
========================= -->

<h1 align="center">🎬 Netflix Content Strategy Analysis</h1>

<p align="center">
  <img src="https://readme-typing-svg.demolab.com?font=Poppins&weight=600&size=26&pause=1000&color=E50914&center=true&vCenter=true&width=900&lines=From+Raw+Data+to+Business+Strategy;Python+%7C+SQL+%7C+Power+BI;Content+Analytics+for+Growth%2C+Engagement+%26+Expansion" alt="Typing SVG" />
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Domain-Business%20Analytics-black?style=for-the-badge&logo=databricks&logoColor=red" />
  <img src="https://img.shields.io/badge/Python-Data%20Cleaning-111111?style=for-the-badge&logo=python&logoColor=yellow" />
  <img src="https://img.shields.io/badge/SQL-Exploratory%20Analysis-111111?style=for-the-badge&logo=microsoftsqlserver&logoColor=red" />
  <img src="https://img.shields.io/badge/Power%20BI-Dashboarding-111111?style=for-the-badge&logo=powerbi&logoColor=F2C811" />
  <img src="https://img.shields.io/badge/Status-Completed-111111?style=for-the-badge&logo=github&logoColor=red" />
</p>

<p align="center">
  <img src="assets/netflix-banner.gif" alt="Netflix Banner" width="100%" />
</p>

---

## 🌑 Project Overview

This project goes beyond basic EDA and focuses on a real business question:

> **How can Netflix optimize its content strategy by analyzing trends in content type, duration, audience targeting, and geographic distribution to maximize engagement and growth?**

Using Python, SQL, and Power BI, I transformed raw Netflix catalog data into a business-focused analytics project that uncovers:

- content distribution patterns  
- growth trends over time  
- geographic production concentration  
- genre demand  
- audience targeting strategy  
- binge-friendly duration behavior  

---

## 🎯 Business Objective

Streaming platforms do not grow just by adding more titles.  
They grow by making better decisions on:

- **what kind of content to invest in**
- **which markets to expand into**
- **which audience segments to target**
- **what format best supports retention and binge behavior**

This analysis was built to simulate exactly that decision-making process.

---

## 🧠 Key Business Questions

- Is Netflix focusing more on **Movies or TV Shows**?
- Which countries contribute the most content, and where is Netflix underrepresented?
- How has Netflix’s content library grown over time?
- Which genres dominate the catalog?
- Is Netflix primarily targeting **mature audiences** or **family-friendly viewers**?
- What do duration patterns suggest about **viewer engagement**?

---

## 📦 Dataset Summary

- **Dataset:** Netflix Titles
- **Total Records:** 8,807 titles
- **Content Types:** Movies and TV Shows

### Main Columns
- `show_id`
- `type`
- `title`
- `director`
- `cast`
- `country`
- `date_added`
- `release_year`
- `rating`
- `duration`
- `listed_in`
- `description`

### Derived Columns
- `duration_value`
- `duration_unit`
- `year_added`
- `country_list`
- `listed_list`

---

## 🛠️ Tech Stack

<p align="center">
  <img src="https://skillicons.dev/icons?i=python,github" />
</p>

<p align="center">
  <img src="https://img.shields.io/badge/SQL%20Server-Data%20Querying-0d1117?style=flat-square&logo=microsoftsqlserver&logoColor=CC2927" />
  <img src="https://img.shields.io/badge/Power%20BI-Visualization-0d1117?style=flat-square&logo=powerbi&logoColor=F2C811" />
  <img src="https://img.shields.io/badge/Pandas-Data%20Wrangling-0d1117?style=flat-square&logo=pandas&logoColor=white" />
  <img src="https://img.shields.io/badge/NumPy-Analysis-0d1117?style=flat-square&logo=numpy&logoColor=4DABCF" />
</p>

---

## ⚙️ Data Cleaning & Preprocessing

### What I cleaned
- handled missing values in:
  - `rating`
  - `director`
  - `cast`
  - `country`
  - `duration`
- standardized `Season` → `Seasons`
- split `duration` into:
  - `duration_value`
  - `duration_unit`
- cleaned `date_added`
- stripped extra spaces from text columns
- corrected categorical inconsistencies
- normalized multi-valued fields for country and genre analysis

### Sample cleaning logic

```python
df['rating'] = df['rating'].fillna('Unknown')
df['director'] = df['director'].fillna('Unknown')
df['cast'] = df['cast'].fillna('Not Available')
df['country'] = df['country'].fillna('Not Available')

df['duration'] = df['duration'].fillna('NA')
df['duration'] = df['duration'].str.replace(r'\bSeason\b', 'Seasons', regex=True)

df[['duration_value', 'duration_unit']] = df['duration'].str.split(' ', expand=True)
df['duration_value'] = pd.to_numeric(df['duration_value'], errors='coerce').astype('Int64')
df['duration_unit'] = df['duration_unit'].fillna('NA')

df['date_added'] = df['date_added'].str.strip()
df['date_added'] = pd.to_datetime(df['date_added'], format='%B %d, %Y', errors='coerce')

df['title'] = df['title'].str.strip()
df['description'] = df['description'].str.strip()
df['listed_in'] = df['listed_in'].str.strip()
