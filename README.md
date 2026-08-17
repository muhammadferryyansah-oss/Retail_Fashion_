# Retail Fashion Sales & Performance Analytics

## Project Background
This repository serves as a hands-on learning project focused on end-to-end data analytics within the retail and fashion commerce domain. The primary objective is to practice and demonstrate fundamental analytics workflows, ranging from raw data preprocessing and SQL querying to dimensional data modeling and interactive business intelligence dashboard design.

![Retail Fashion Dashboard](images/Retail_fashion_dhasboard.png)

## Learning Objectives & Scope
* **Data Cleaning & Exploratory Data Analysis (EDA):** Ingesting raw multi-table retail data, inspecting schema distributions, and handling inconsistencies using Python.
* **SQL Query Formulation:** Writing structured queries to extract key performance indicators (KPIs), category rankings, and time-based sales metrics.
* **Data Modeling & Architecture:** Building a normalized Star-Schema model connecting transactional fact tables with dimensional tables.
* **DAX & BI Implementation:** Developing explicit DAX measures (filtering logic, profitability margin formulas, and return rates) and presenting them through an executive dashboard in Power BI.

## Repository Structure

retail_fashion_dataset/
│
├── Data/                      # Raw and processed datasets (CSVs/Excel)
├── images/                    # Project visual assets and dashboard previews
│   └── Retail_fashion_dhasboard.png
├── powerBI_report/            # Power BI report files (.pbix)
├── analysis.sql               # SQL scripts for data exploration and aggregation
├── exploratory_analysis.ipynb # Jupyter Notebook for preliminary data cleaning and EDA
└── README.md                  # Project documentation

## Tools & Technologies Used
* **Python (Pandas, NumPy):** Data ingestion, validation, and exploratory data analysis.
* **SQL:** Data manipulation, metric extraction, and business logic validation.
* **Power BI & DAX:** Star-Schema data modeling, custom measure calculations, and UI/UX report layout design.

## Key Metrics & Analytical Concepts Explored
* **Total Net Revenue:** Filtered sales revenue excluding returned transactions.
* **Total Gross Profit & Gross Margin %:** Monitoring margin health across varying retail product categories.
* **Return Rate %:** Tracking return frequency across store formats (Physical vs. Online).
* **Regional & Seasonal Breakdown:** Evaluating sales performance across regional outlets and product lines.

## How to Explore This Project
1. **Explore Data Cleaning:** Open `exploratory_analysis.ipynb` in Jupyter Notebook or VS Code to review data preparation steps.
2. **Review SQL Scripts:** Check `analysis.sql` for analytical queries and performance aggregations.
3. **Open Power BI Dashboard:** Open the `.pbix` file inside the `powerBI_report/` directory using Power BI Desktop to interact with the slicers and visual charts.

---
*Note: This is an active learning portfolio project created to document continuous progress in data analytics and business intelligence workflows.*
