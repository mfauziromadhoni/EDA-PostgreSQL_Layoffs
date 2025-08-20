# 📊 EDA Project: Layoffs Dataset (PostgreSQL)

## 🔎 Overview
This project aims to perform **Exploratory Data Analysis (EDA)** on the `layoffs` dataset using **PostgreSQL**.  
The analysis covers:
- Data cleaning and type transformation.  
- Data distribution exploration.  
- Identifying companies with the largest layoffs.  
- Yearly and monthly statistics.  
- Building rolling totals (cumulative layoffs) per month.  

---

## 🎯 Objectives
1. Clean the dataset for analysis (data type casting and handling `NULL` values).  
2. Analyze trends in **percentage of layoffs** (`percentage_laid_off`).  
3. Identify companies with the largest raised capital (`funds_raised_millions`).  
4. Find companies with the **highest layoffs**.  
5. Generate **Top 3 company rankings per year** based on total layoffs.  
6. Create a **monthly rolling total of layoffs** to observe cumulative trends over time.  

---

# Layoffs Data - EDA with PostgreSQL

## Steps

1. **Exploratory Data Preview**  
   Review sample rows to understand the table structure and column contents.

2. **Data Cleaning & Transformation**  
   - Convert string-based columns into numeric types.  
   - Replace `'NULL'` strings with database `NULL` values for accurate analysis.  

3. **Check Min & Max of Percentage Laid Off**  
   Identify the highest and lowest values of the layoff percentage.

4. **Identify Companies with 100% Layoffs**  
   Find companies that laid off their entire workforce (100%).

5. **Companies with the Largest Single Layoff**  
   Discover the company with the biggest layoff event in a single instance.

6. **Companies with the Highest Total Layoffs**  
   Calculate the total layoffs per company across the entire dataset.

7. **Top 3 Layoff Rankings per Year**  
   Rank the top three companies with the most layoffs for each year.
