# Global Layoffs Data Cleaning (MySQL)

## Project Overview
This project focuses on cleaning and standardizing a raw global layoffs dataset using MySQL to prepare it for Exploratory Data Analysis (EDA).

## Key Cleaning Steps
1. **Staging Table Creation:** Created a working copy (`layoffs2`) to preserve the raw dataset.
2. **Duplicate Removal:** Identified and removed duplicate records using `ROW_NUMBER()` with `PARTITION BY`.
3. **Data Standardization:**
   - Trimmed whitespace from company names (`TRIM`).
   - Standardized industry labels.
   - Unified country names.
4. **Date Formatting:** Converted string dates into standard MySQL `DATE` format using `STR_TO_DATE`.
5. **Handling Null & Blank Values:**
   - Populated missing `industry` values using a self-join on matching company names.
   - Removed rows where both `total_laid_off` and `percentage_laid_off` were null.

## Tools Used
- MySQL / MySQL Workbench
