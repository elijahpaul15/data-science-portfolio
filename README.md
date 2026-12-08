# data-science-portfolio

Data Science portfolio by a Mapúa University graduate | Showcasing ML models, end-to-end analytics, and data-driven solutions.

Welcome to my portfolio repository. This collection highlights end-to-end data capabilities, ranging from raw data extraction and analytics engineering with dbt to advanced statistical analysis and business performance tracking.

**Core Stack:** `SQL` • `Python (Pandas, NumPy, Scikit-Learn)` • `DuckDB` • `dbt` • `Power BI` • `Tableau` • `Git`

---

### Featured Projects
1. **[End-to-End Data Analysis: E-Commerce Revenue, Logistics SLA & Retention (Olist)](#1-end-to-end-data-analysis-e-commerce-revenue-logistics-sla--retention-olist)** *(Completed)*
2. **Analytics Engineering with dbt** *(In Progress)*
3. **Advanced Analysis: A/B Testing & Cohort Retention** *(Upcoming)*

---

## 1. End-to-End Data Analysis: E-Commerce Revenue, Logistics SLA & Retention (Olist)

![Olist Dashboard Preview](01-end-to-end-data-analysis/assets/dashboard_overview.png)

📂 **[Explore Full Case Study, SQL Pipeline & Code](./01-end-to-end-data-analysis)** | 📊 **[View Interactive Dashboard](#)**

* **Business Objective:** Diagnose revenue concentration, delivery SLA bottlenecks, and customer churn drivers across ~100,000 orders and 9 relational tables.
* **Approach:** Ingested raw CSVs into **DuckDB**, resolved schema traps (deduplicating zip-code coordinates, isolating `customer_unique_id`, and filtering incomplete trailing months), and modeled a 6-table **Star Schema** for **Power BI**.
* **Key Findings:**
  * Late deliveries dropped average review scores from **4.29 to 2.27**, driven primarily by interstate carrier transit delays outside São Paulo.
  * True repeat purchase rate sat at **3.1%**, pinpointing a major post-purchase retention gap among high-value first-time buyers.
* **Tools:** `SQL`, `DuckDB`, `Python`, `Power BI (DAX)`

---

## Upcoming Portfolio Additions
* **02. Analytics Engineering with dbt:** Transforming raw e-commerce tables into a tested `Staging → Intermediate → Marts` warehouse with automated schema tests and documentation.
* **03. Advanced Analysis (A/B Testing & Cohort Retention):** Hypothesis testing, sample ratio mismatch (SRM) validation, and monthly retention matrices in Python and SQL.
