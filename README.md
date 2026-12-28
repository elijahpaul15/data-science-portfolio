# data-science-portfolio

Data Science portfolio by a Mapúa University graduate | Showcasing ML models, end-to-end analytics, and data-driven solutions.

Welcome to my portfolio repository. This collection highlights end-to-end data capabilities, ranging from raw data extraction and analytics engineering with dbt to advanced statistical analysis and business performance tracking.

**Core Stack:** `SQL` • `Python (Pandas, NumPy, Scikit-Learn)` • `DuckDB` • `dbt` • `Power BI` • `Tableau` • `Git`

---

### Featured Projects
1. **[End-to-End Data Analysis: E-Commerce Revenue, Logistics SLA & Retention (Olist)](#1-end-to-end-data-analysis-e-commerce-revenue-logistics-sla--retention-olist)** *(Completed)*
2. **[Analytics Engineering with dbt (TheLook eCommerce)](#2-analytics-engineering-with-dbt-thelook-ecommerce) *(Completed)*
3. **Advanced Analysis: A/B Testing & Cohort Retention** *(Upcoming)*

---

## 1. End-to-End Data Analysis: E-Commerce Revenue, Logistics SLA & Retention (Olist)

![Olist Dashboard Preview](01-end-to-end-data-analysis/assets/dashboard_overview.png)

📂 **[Explore Project Folder](https://drive.google.com/drive/folders/1UHFLnpaASWAmfAlVcaDYA3XbtlzBUIcf?usp=drive_link)** | 📓 **[View EDA & Validation Notebook](./01-end-to-end-data-analysis/notebooks/01_eda_and_validation.ipynb)** | 📊 **[View Interactive Dashboard](#)**

* **Business Objective:** Diagnose revenue concentration, delivery SLA bottlenecks, payment installment behavior, and customer churn drivers across ~100,000 orders and 9 relational tables.
* **Data Engineering & Validation:**
  * Built an in-memory **DuckDB** and **Pandas** validation pipeline (`01_eda_and_validation.ipynb`) verifying primary-key uniqueness, referential integrity, and Star Schema grain (`fact_orders`, `fact_order_items`, `dim_customers`, `dim_sellers`, `dim_products`, `dim_date`).
  * Resolved key schema traps: isolated `customer_unique_id` for true retention metrics, deduplicated ZIP-prefix geolocation via median coordinates, separated **GMV** from **Net Realized Revenue** (excluding `canceled`/`unavailable` orders), and flagged incomplete trailing export months (Sept–Oct 2018).
  * Exported 14 BI-ready marts and analytical views (`v_monthly_growth`, `v_logistics_by_seller_state`, `v_review_delay_score`, `customer_rfm_segments`) in **CSV and ZSTD Parquet** formats.
* **Analytical Scope & Findings:**
  * Quantified how interstate carrier transit times and `delivery_delay_days` degrade customer `review_score` across delay bands.
  * Measured true repeat purchase behavior at the `customer_unique_id` grain and segmented buyers into **Champions, Loyal, At Risk, and Hibernating** tiers via quintile RFM scoring.
* **Tools:** `SQL`, `DuckDB`, `Python (Pandas, NumPy, Seaborn)`, `Power BI (DAX)`

---

## Upcoming Portfolio Additions
* **02. Analytics Engineering with dbt:** Transforming raw e-commerce tables into a tested `Staging → Intermediate → Marts` warehouse with automated schema tests and documentation.
* **03. Advanced Analysis (A/B Testing & Cohort Retention):** Hypothesis testing, sample ratio mismatch (SRM) validation, and monthly retention matrices in Python and SQL.
