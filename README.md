# Retail Sales & Customer Performance Analysis

**Data Analytics Internship – Project 1 (Day 35 Final Submission)**

| | |
|---|---|
| **Intern** | Pradnya Nikam |
| **Organization** | StarCentauri Technologies Pvt Ltd |
| **Date** | 22-10-2026 |
| **Tools** | Python, MySQL, Power BI |

---

## 1. Project Overview

A retail shop sells products in 18 states of India. It has two years of order data (3,000 orders), but nobody clearly knew what earns money and where money is lost.

This project cleans and studies the data to answer:

- Which products, categories and regions sell the most, and which earn the most profit?
- Where is the shop losing profit?
- Who are the best customers, and do customers come back?
- How do sales change over time?

The results are shown in a two-page Power BI dashboard, an 8-slide presentation and a final report.

## 2. Dataset

| Item | Value |
|---|---|
| Raw file | `retail_sales_dataset.csv` (3,000 rows × 22 columns) |
| Final file | `new_sales_data.csv` (3,000 rows × 33 columns) |
| Period | 1 January 2024 – 31 December 2025 |
| Customers | 498 (identified by `Customer_ID`) |
| Products | 30 products, 5 categories, 12 sub-categories |
| Geography | 4 regions, 18 states, 22 cities |

The final file has 11 extra columns created during transformation: `Year`, `Month`, `Month_Name`, `Quarter`, `Profit_Margin`, `Order_Value`, `Customer_Segment`, `Sales_Category`, `Profit_Category`, `Product_Performance` and `Order_Size`. The full data dictionary is in the final report (section 6).

> **Note:** 498 customers share only 330 different names, so customer analysis uses `Customer_ID`, not the name.

## 3. Folder Structure

```
Retail_Analytics_Project/
├── data/
│   ├── raw/                     retail_sales_dataset.csv
│   └── processed/               new_sales_data.csv, transformed_retail_sales.csv
├── python/
│   ├── data_cleaning.py
│   ├── data_transformation.py
│   └── analysis.py
├── notebooks/
│   ├── 01_Data_Understanding.ipynb
│   ├── 02_Data_Cleaning.ipynb
│   ├── 03_Data_Transformation.ipynb
│   ├── 04_Sales_Analysis.ipynb
│   ├── 05_Customer_Analysis.ipynb
│   └── 06_Product_Analysis.ipynb
├── sql/
│   └── retail_analysis.sql      20 queries
├── dashboard/
│   └── Retail_Analytics.pbix    Power BI star-schema model and 2 pages
├── screenshots/                 dashboard and output screenshots
├── reports/
│   └── Final_Report.pdf
├── ppt/
│   └── Project_Presentation.pptx
└── README.md
```

## 4. Workflow

```
Raw CSV  →  Cleaning (Python)  →  Transformation (Python)  →  Processed CSV
   →  Exploratory analysis (Python) + SQL queries (MySQL)  →  KPIs
   →  Power BI model and dashboard  →  Insights, report and presentation
```

| Stage | What was done | Where |
|---|---|---|
| Data understanding | Checked columns, types, size and first rows | Notebook 01 (Day 22) |
| Data cleaning | Checked empty cells, repeats, types, invalid sales, category names and dates | Notebook 02 (Day 23) |
| Data transformation | Created 11 new columns | Notebook 03 (Day 24) |
| Sales analysis | Sales by time, category, region and state | Notebook 04 (Day 25) |
| Customer analysis | Top customers, repeat buying, segments | Notebook 05 (Day 26) |
| Product analysis | Top and bottom products, margins, declining products | Notebook 06 (Day 27) |
| SQL analysis | 20 business queries, including `DENSE_RANK`, `LAG` and CTEs | `sql/retail_analysis.sql` (Day 28) |
| KPI development | Revenue, profit, orders, customers, AOV, margin, growth | Day 29 notebook |
| Data model | Star schema: Fact Sale + Dim_Customer, Dim_Product, Dim_Date | Power BI (Day 30) |
| Dashboard | Page 1 Executive Dashboard, Page 2 Customer & Product Analysis | Power BI (Days 31–32) |
| Insights and submission | Business insights, report, presentation | Days 33–35 |

## 5. Key Results

| KPI | Value |
|---|---|
| Total revenue | ₹10.83 crore (₹108,287,973) |
| Total profit | ₹1.84 crore (₹18,432,963) |
| Total orders | 3,000 |
| Total customers | 498 |
| Average order value | ₹36,096 |
| Profit margin | 17.02% |
| Revenue growth, 2024 → 2025 | 5.9% (₹52.59 M → ₹55.70 M) |

### Main findings

1. **Sales and profit do not match.** Electronics gives 54% of revenue at only a 14.3% margin; laptops and desktops give 24% of revenue at about 10% margin.
2. **High-margin categories are small.** Fashion (33.6%) and Sports & Fitness (37.8%) earn the best margins but are only about 6% of revenue.
3. **Discounts are the biggest profit leak.** Margin falls from 23.8% with no discount to 4.5% at a 20% discount; 41 of the 55 loss-making orders had a 20% discount.
4. **Sales are seasonal.** November is the strongest month and July the weakest; Q4 is the best quarter and Q1 the weakest.
5. **East is the top region** (27% of sales) and **North the weakest** (22%); margins are almost equal everywhere.
6. **Customers are loyal and spread widely.** 491 of 498 customers ordered more than once, and the top 50 customers give about 25% of revenue.
7. **4.6% of orders** were cancelled or returned (₹4.17 million of sales).

### Recommendations

- Set a discount limit and require approval for deep discounts, especially on Electronics.
- Review price and cost of laptops and desktops.
- Promote high-margin products such as Kitchen, Clothing and Accessories.
- Plan stock for the November peak and run offers in weak months (February and July).
- Test growth actions in the North region.
- Start a loyalty programme for repeat customers.

## 6. How to Run

**Requirements:** Python 3.10+, Jupyter Notebook, MySQL 8, Power BI Desktop.

```bash
pip install pandas numpy matplotlib seaborn jupyter
```

1. Put `retail_sales_dataset.csv` in `data/raw/`.
2. Run the notebooks in order (01 to 06). In each notebook, change the file path at the top so it points to your own folder, for example `data/raw/retail_sales_dataset.csv` (relative paths work on any computer).
3. For SQL, load `new_sales_data.csv` into a MySQL table named `new_sales_data`, then run `sql/retail_analysis.sql`.
4. Open `dashboard/Retail_Analytics.pbix` in Power BI Desktop. If the data source path shows an error, use **Transform data → Data source settings** and point it to `data/processed/new_sales_data.csv`.

## 7. Known Notes and Limitations

- **Dates are day-first (DD-MM-YYYY).** Use `dayfirst=True` when reading them, otherwise days and months are swapped.
- **Some created flags are not balanced.** With the first thresholds, 99.6% of orders are "High Value" customers and every product is a "Top Performer". The Day 26 notebook re-cuts customer segments using quantiles (thirds).
- **`Customer_Type`** is New / Repeat in the raw file and New / Returning in the final file.
- The two processed CSV files (`new_sales_data.csv` and `transformed_retail_sales.csv`) contain the same data.

## 8. Future Scope

- Forecast monthly sales with time-series models.
- Build a discount-optimisation model for each product.
- Add customer lifetime value and churn analysis.
- Connect Power BI to a live database with scheduled refresh.
- Add return and cancellation reasons for deeper analysis.

## 9. Author

**Pradnya Nikam** – Data Analytics Intern, StarCentauri Technologies Pvt Ltd