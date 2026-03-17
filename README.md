# 📊 Olist Marketplace Performance Report (SQL + Power BI)

![SQL](https://img.shields.io/badge/SQL-Data%20Extraction-blue)
![Power BI](https://img.shields.io/badge/Power%20BI-Visualization-yellow)
![DAX](https://img.shields.io/badge/DAX-Calculations-orange)
![Data Modeling](https://img.shields.io/badge/Data%20Modeling-Relational%20Model-purple)
---

## 📌 Project Overview

This project presents an end-to-end data analytics workflow combining **SQL for data extraction and transformation** with **Power BI for visualization and reporting**.

The goal is to analyze the performance of an e-commerce marketplace (Olist) and uncover actionable insights across:

* Revenue trends
* Customer behavior
* Product performance
* Delivery efficiency

This project simulates a **real-world business intelligence pipeline**, where raw data is processed using SQL and transformed into an interactive Power BI report for decision-making.

---

## 🧠 Project Workflow

```text
Raw Data → SQL (Data Cleaning & Joins) → Power BI (Modeling & Visualization) → Business Insights
```

---

## 🗄️ SQL Data Preparation

SQL was used to:

* Join multiple datasets (orders, customers, payments, products)
* Clean and structure raw data
* Create derived fields such as delivery time
* Aggregate key metrics (revenue, orders, customer activity)

### Key SQL Operations:

* INNER JOIN / LEFT JOIN
* Aggregations (SUM, COUNT)
* Date calculations
* Data filtering and grouping

---

## 🎯 Key Objectives

* Track overall business performance
* Identify revenue drivers
* Analyze customer purchasing patterns
* Evaluate delivery efficiency and its impact on satisfaction

---

## 📈 Report Pages (Power BI)

### 1️⃣ Executive Summary

* Total Revenue: **$16.01M**
* Total Orders: **~99K**
* Late Deliveries: **7.87%**

Provides a high-level overview of business performance.

---

### 2️⃣ Performance Overview

* Monthly revenue trends
* Revenue by state
* Order distribution by status

📌 Insight:

* Revenue peaks mid-year and drops significantly around September.

---

### 3️⃣ Product & Revenue Analysis

* Top customers by revenue
* Top-selling products
* Revenue by product category
* Geographic distribution

📌 Insight:

* A small number of customers and products contribute significantly to revenue.

---

### 4️⃣ Delivery & Customer Experience

* Average delivery time by state
* Late vs on-time deliveries
* Review score vs delivery time

📌 Insight:

* Customer satisfaction drops sharply when delivery exceeds ~20 days.

---

## 🔍 Key Insights

* São Paulo generates the highest revenue among all states
* Late deliveries are relatively low (~7.9%) but have a strong negative impact on reviews
* Revenue is unevenly distributed across customers and products
* Delivery time is a critical driver of customer satisfaction

---

## 💡 Business Recommendations

### 🚚 Improve Delivery Speed

* Optimize logistics in high-delay regions
* Prioritize orders exceeding 15–20 days

👉 Expected impact:

* Higher customer satisfaction
* Improved retention

---

### 🎯 Focus on High-Value Customers

* Identify top customers and create loyalty programs
* Offer personalized promotions

👉 Expected impact:

* Increased repeat purchases

---

### 📦 Optimize Product Strategy

* Promote top-performing product categories
* Bundle slow-moving products with best sellers

👉 Expected impact:

* Increased average order value

---

### 📊 Address Seasonal Revenue Drops

* Investigate causes of September decline
* Run targeted promotions during low-performing months

👉 Expected impact:

* Stabilized revenue trends

---

## 🛠️ Tools & Technologies

* SQL (Data extraction & transformation)
* Power BI (Data modeling & visualization)
* DAX (Measures & calculations)

---

## 📂 Files Included

* `olist_powerbi_report.pbix` → Power BI report file
* `olist_report.pdf` → Exported report
* `/exports` → Dashboard screenshots
* `/sql` → SQL queries used for data preparation

---

## 🚀 Conclusion

This project demonstrates the full data analytics pipeline:

* Extracting and transforming raw data using SQL
* Building interactive dashboards in Power BI
* Generating actionable business insights

It highlights how data-driven approaches can improve operational efficiency, customer satisfaction, and revenue growth.

---

## 👤 Author

**Benny Adenugba-Omonubi**
AI/ML Developer | Data Analyst
