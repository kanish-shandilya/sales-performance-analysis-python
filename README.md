# Sales Performance Analysis (Python & SQL)

## Overview

This project analyzes retail sales data to understand business performance across regions, product categories, customer segments, and time.
The objective was to identify revenue drivers, profitability issues, and actionable insights using Python-based exploratory data analysis, with SQL used to validate analytical logic.

The focus of this project is **analysis and decision-making**.

---

## Dataset

The dataset contains transactional sales records from a retail superstore.
Each row represents a single order and includes:

* Order and shipping dates
* Customer segment
* Region
* Product category and sub-category
* Sales, profit, discount, and quantity

The raw dataset was cleaned and validated in Excel before analysis.

---

## Tools & Technologies

### Python

* Pandas — data manipulation, aggregation, and analysis
* NumPy — numerical calculations and derived metrics
* Matplotlib — exploratory visualizations
* Seaborn — limited use for statistical visualization

### SQL

* Used to replicate and validate analytical logic
* Focus on aggregation, filtering, and business queries

### Excel

* Initial data cleaning and validation
* Date and numeric formatting
* Text standardization
* Table structuring

---

## Project Structure

```
Python-EDA-Sales/
├── data/
│   ├── raw_data.csv
│   └── cleaned_data.xlsx
├── notebook.ipynb
├── README.md
└── sql/
    └── sales_analysis.sql
```

---

## Data Preparation

Before analysis, the following steps were performed:

* Duplicate record validation
* Date and numeric column standardization
* Text field cleaning
* Missing value checks
* Feature engineering:

  * Order year and month
  * Profit margin

This ensured the dataset was consistent and analysis-ready.

---

## Analysis Performed

The analysis focused on answering practical business questions, including:

* How sales and profit vary across regions
* Performance of product categories and sub-categories
* Identification of loss-making products
* Impact of discounts on profitability
* Sales trends over time
* Contribution of different customer segments

Aggregations and comparisons were performed using Pandas, with insights supported by clear visualizations.

---

## SQL Validation

SQL queries were written assuming the dataset was loaded into a relational table (`sales_data`).
These queries replicate key analytical logic used in Python, including:

* Sales and profit by region and category
* Identification of loss-making categories
* Discount vs average profit analysis
* Monthly sales trends
* Top and bottom performing products

The SQL component demonstrates analytical thinking rather than database setup.

---

## Key Insights

* Some regions generate strong sales but comparatively lower profit, indicating margin pressure.
* A small number of product categories contribute disproportionately to revenue.
* Higher discount levels generally correlate with reduced profitability.
* Sales show variation over time, suggesting seasonal demand patterns.
* A limited set of products drives most profits, while some consistently generate losses.

---

## Business Recommendations

* Prioritize high-performing regions with strong profitability for growth initiatives.
* Review pricing and discount strategies where high sales do not translate into profit.
* Limit aggressive discounting that consistently erodes margins.
* Focus retention and marketing efforts on the most profitable customer segments.
* Reassess loss-making products for repricing, cost optimization, or discontinuation.

---

## How to Run

1. Clone or download the repository
2. Ensure Python is installed with required libraries
3. Open `notebook.ipynb` in Jupyter Notebook
4. Run cells sequentially

The analysis uses the cleaned dataset located in the `data/` directory.

---

## Notes

This project is intentionally focused on **analysis and insight generation**.
A separate Power BI project is used to demonstrate dashboarding and reporting skills.

---

### Why this project

This project reflects how data analysts work in real environments:
clean data, analyze patterns, validate logic, and communicate insights clearly.

---