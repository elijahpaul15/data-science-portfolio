# data-science-portfolio

Data Science portfolio by a Mapúa University graduate | Showcasing ML models, end-to-end analytics, and data-driven solutions.

Welcome to my portfolio repository. This collection highlights end-to-end data capabilities, ranging from raw data extraction and analytics engineering with dbt to advanced statistical analysis and business performance tracking.

**Core Stack:** `SQL` • `Python (Pandas, NumPy, Scikit-Learn)` • `DuckDB` • `dbt` • `Power BI` • `Tableau` • `Git`

---

### Featured Projects
1. [End-to-End Data Analysis: E-Commerce Revenue, Logistics SLA & Retention (Olist)](#1-end-to-end-data-analysis-e-commerce-revenue-logistics-sla--retention-olist)
2. [Analytics Engineering with dbt: Modular E-Commerce Data Warehouse](#2-analytics-engineering-with-dbt-modular-e-commerce-data-warehouse)
3. [Advanced Analysis: A/B Testing & Cohort Retention](#3-advanced-analysis-ab-testing--cohort-retention)

---

## 1. End-to-End Data Analysis: E-Commerce Revenue, Logistics SLA & Retention (Olist)

![Olist Dashboard Preview](01-end-to-end-data-analysis/assets/dashboard_overview.png)

📂 **[Explore Code & SQL Pipeline](./01-end-to-end-data-analysis)** | 📊 **[View Interactive Dashboard](#)**

* **Business Objective:** Diagnose revenue concentration, delivery SLA bottlenecks, and customer churn drivers across ~100,000 orders and 9 relational tables.
* **Approach:** Ingested raw CSVs into **DuckDB**, resolved schema traps (deduplicating zip-code coordinates, isolating `customer_unique_id`, and filtering incomplete trailing months), and modeled a 6-table **Star Schema** for **Power BI**.
* **Key Findings:**
  * Late deliveries dropped average review scores from **4.29 to 2.27**, driven primarily by interstate carrier transit delays outside São Paulo.
  * True repeat purchase rate sat at **3.1%**, pinpointing a major post-purchase retention gap among high-value first-time buyers.
* **Tools:** `SQL`, `DuckDB`, `Python`, `Power BI (DAX)`

---

## 2. Analytics Engineering with dbt: Modular E-Commerce Data Warehouse

![dbt Lineage Graph](02-analytics-engineering-dbt/assets/dbt_lineage.png)

📂 **[Explore dbt Models & Tests](./02-analytics-engineering-dbt)** | 📖 **[View dbt Docs](#)**

* **Business Objective:** Transform raw, unstandardized transactional tables into a tested, documented, analytics-ready warehouse layer following modern analytics engineering standards.
* **Approach:** Built a layered **Staging → Intermediate → Marts** transformation pipeline in **dbt**, enforcing automated schema tests (`unique`, `not_null`, `accepted_values`, and referential integrity) alongside freshness checks.
* **Key Deliverables:**
  * Materialized clean `dim_customers`, `dim_products`, and `fct_orders` marts ready for self-service BI reporting.
  * Reduced ad-hoc query complexity by centralizing business logic (Net Realized Revenue, Freight-to-Price Ratio, and SLA flags) in version-controlled SQL models.
* **Tools:** `dbt Core`, `SQL`, `DuckDB / BigQuery`, `Git`

---

## 3. Advanced Analysis: A/B Testing & Cohort Retention

![Cohort Retention Heatmap](03-ab-testing-cohort-retention/assets/cohort_heatmap.png)

📂 **[Explore Notebooks & Statistical Tests](./03-ab-testing-cohort-retention)**

* **Business Objective:** Evaluate whether product/checkout changes generate statistically significant conversion lifts and track long-term user retention across monthly acquisition cohorts.
* **Approach:** Conducted power analysis, sample ratio mismatch (SRM) checks, and two-proportion z-tests / Mann-Whitney U tests in **Python**, paired with SQL-generated monthly cohort retention matrices.
* **Key Findings:**
  * Quantified conversion rate lift, confidence intervals, and practical business impact before recommending rollout.
  * Identified steep Month-1 to Month-2 drop-off cohorts to prioritize early lifecycle onboarding interventions.
* **Tools:** `Python (SciPy, Statsmodels, Pandas)`, `SQL`, `Seaborn / Matplotlib`
