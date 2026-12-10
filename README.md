<div align="center">

# 🛒 Olist E-Commerce Sales & Customer Analytics

**End-to-end e-commerce analytics using SQL, Microsoft Excel, and Power BI to turn raw data into actionable business insights.**

![SQL](https://img.shields.io/badge/Tool-SQL-4479A1?logo=mysql&logoColor=white)
![Microsoft Excel](https://img.shields.io/badge/Tool-Microsoft%20Excel-217346?logo=microsoft-excel&logoColor=white)
![Power BI](https://img.shields.io/badge/Tool-Power%20BI-F2C811?logo=powerbi&logoColor=black)
![Category](https://img.shields.io/badge/Category-Data%20Analytics-blue)
![Dataset](https://img.shields.io/badge/Dataset-Olist%20Brazilian%20E--Commerce-orange)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen)

</div>

---

## 📑 Table of Contents

- [Overview](#-overview)
- [Dashboard Preview](#-dashboard-preview)
- [Key Performance Indicators](#-key-performance-indicators)
- [Key Analysis](#-key-analysis)
- [Key Insights](#-key-insights)
- [Business Questions & Answers](#-business-questions--answers)
- [SQL Analysis](#-sql-analysis)
- [Power BI Dashboard](#-power-bi-dashboard)
- [Business Recommendations](#-business-recommendations)
- [Tools & Technologies](#️-tools--technologies)
- [Interactive Features](#-interactive-features)
- [How to Use](#-how-to-use)
- [Project Details](#-project-details)

---

## 🔎 Overview

This project analyzes the **Olist Brazilian E-Commerce dataset** using **SQL**, **Microsoft Excel**, and **Power BI** to evaluate sales performance, customer behavior, payment trends, and delivery efficiency. The workflow runs in three stages: **SQL** for querying and answering the core business questions, **Excel** for the interactive pivot-based dashboard, and **Power BI** for an additional visual report. The analysis is organized around three themes:

| Theme | Focus |
|-------|-------|
| 📈 **Sales Intelligence** | Revenue, product categories, and sales trends |
| 👥 **Customer Insights** | Review scores, payment preferences, ordering behavior |
| 💼 **Business Performance** | Delivery efficiency and order volume over time |

---

## 📊 Dashboard Preview

### Excel Dashboard

![Olist E-Commerce Dashboard](https://github.com/rankhambeavantika-source/Olist-Ecommerce-Analytics/blob/main/E-commerce%20analaysis.png?raw=true)

---

## 🎯 Key Performance Indicators

| KPI | Value |
|-----|-------|
| 💰 Total Payment Value | **R$ 16.0M** |
| 🧾 Total Paid Orders | **99.44K** |
| 👥 Total Customers | **96,096** |
| 🏷️ Total Item Sales | **R$ 13.6M** |
| ⭐ Average Review Score | **4.09** |
| 💳 5-Star Credit Card Orders | **43,981** |
| 🚚 Average Delivery Days | **11.37** |

---

## 📈 Key Analysis

1. **Weekday vs Weekend Orders**: order distribution across the week
2. **São Paulo Average Item Price vs Payment Value**: price and payment comparison for the top city
3. **Top 5 Product Categories by Sales**: best-performing categories
4. **Payment Type Distribution**: customer payment preferences
5. **Delivery Days vs Review Scores**: how delivery speed affects satisfaction
6. **Monthly Payment Value & Paid Orders Trend**: growth over time

---

## 💡 Key Insights

- 📅 **Weekdays drive demand**: 77% of orders are placed on weekdays vs 23% on weekends.
- 💳 **Credit cards dominate payments**: about R$ 12.54M, far ahead of boleto (R$ 2.87M), voucher (R$ 379K), and debit card (R$ 218K).
- 🏆 **Health & Beauty leads sales** at R$ 1.3M, followed by Watches & Gifts (R$ 1.2M) and Bed, Bath & Table (R$ 1.0M).
- ⭐ **Customers are largely satisfied**, with an average review score of 4.09 and 5-star reviews as the largest group.
- 🚚 **Faster delivery means better reviews**: average delivery time falls from ~20.9 days for 1-star orders to ~10.2 days for 5-star orders.
- 📉 **Steady growth over time**: monthly payment value and order volume climb from late 2016 through 2018. The sharp drop at the end of the timeline reflects the end of the dataset's coverage.

---

## ❓ Business Questions & Answers

### 🎯 Main KPI Questions

**1. Weekday vs Weekend (`order_purchase_timestamp`): payment statistics**
Orders are heavily weighted toward the working week: **77% of orders are placed on weekdays** and **23% on weekends**. Marketing and promotions are best timed around weekdays, while weekend-only offers could help lift the smaller share.

**2. Number of orders with review score 5 and payment type as credit card**
**43,981 orders** received a 5-star review and were paid by credit card.

**3. Average number of days taken for `order_delivered_customer_date` for `pet_shop`**
**`[add value]` days** for the *pet_shop* category (see the Category slicer in the dashboard). For comparison, the overall average delivery time is **11.37 days**.

**4. Average price and payment values from customers of São Paulo city**

| Metric | Value |
|--------|-------|
| Average Item Price | **R$ 107.53** |
| Average Payment Value | **R$ 135.83** |
| Payment Total per Order | **R$ 141.79** |

The gap between item price and payment value likely reflects shipping and other charges on top of the product price.

**5. Relationship between shipping days (`order_delivered_customer_date` − `order_purchase_timestamp`) vs review scores**
There is a clear **negative relationship**: the longer the delivery, the lower the review score.

| Review Score | Avg Delivery Days | Review Records |
|:-----------:|:-----------------:|:--------------:|
| ⭐ 1 | 20.85 | 11,424 |
| ⭐⭐ 2 | 16.19 | 3,151 |
| ⭐⭐⭐ 3 | 13.80 | 8,179 |
| ⭐⭐⭐⭐ 4 | 11.85 | 19,142 |
| ⭐⭐⭐⭐⭐ 5 | 10.22 | 57,328 |

Customers who gave 1 star waited about **twice as long** as those who gave 5 stars.

---

### 📌 Additional Business Questions

**How big is the business?**
**R$ 16.0M** in total payment value from **99.44K paid orders** and **96,096 customers**. Item sales alone account for **R$ 13.6M**.

**Which payment method do customers prefer?**
**Credit card**, with about **R$ 12.54M** (roughly **78%** of total payment value). Boleto follows at R$ 2.87M, then voucher (R$ 379K) and debit card (R$ 218K).

**Which product categories generate the most sales?**

| Rank | Category | Sales |
|------|----------|-------|
| 1 | Health & Beauty | R$ 1.3M |
| 2 | Watches & Gifts | R$ 1.2M |
| 3 | Bed, Bath & Table | R$ 1.0M |
| 4 | Sports & Leisure | R$ 1.0M |
| 5 | Computers & Accessories | R$ 0.9M |

**How satisfied are customers?**
The average review score is **4.09 / 5**. About **58%** of reviews are 5-star, while 1 and 2-star reviews make up roughly **15%**.

**How has the business grown over time?**
Monthly payment value and paid orders rose steadily from **late 2016** through **2018**, peaking in the second half of 2017 and staying high through mid-2018. The sharp drop at the end of the timeline reflects the end of the dataset's coverage.

---

## 🗄️ SQL Analysis

SQL was used to answer the five main KPI questions directly from the Olist tables. The queries below are written in **MySQL** syntax and use the standard Olist table names (`olist_orders_dataset`, `olist_order_payments_dataset`, `olist_order_reviews_dataset`, `olist_order_items_dataset`, `olist_products_dataset`, `olist_customers_dataset`).

**1. Weekday vs Weekend payment statistics**

```sql
SELECT
    CASE WHEN DAYOFWEEK(o.order_purchase_timestamp) IN (1, 7)
         THEN 'Weekend' ELSE 'Weekday' END     AS day_type,
    COUNT(DISTINCT o.order_id)                 AS total_orders,
    ROUND(SUM(p.payment_value), 2)             AS total_payment_value,
    ROUND(AVG(p.payment_value), 2)             AS avg_payment_value
FROM olist_orders_dataset o
JOIN olist_order_payments_dataset p ON o.order_id = p.order_id
GROUP BY day_type;
```

**2. Number of orders with review score 5 and payment type as credit card**

```sql
SELECT COUNT(DISTINCT o.order_id) AS five_star_credit_card_orders
FROM olist_orders_dataset o
JOIN olist_order_payments_dataset p ON o.order_id = p.order_id
JOIN olist_order_reviews_dataset  r ON o.order_id = r.order_id
WHERE r.review_score = 5
  AND p.payment_type = 'credit_card';
```

**3. Average delivery days for `pet_shop`**

```sql
SELECT ROUND(AVG(delivery_days), 2) AS avg_delivery_days_pet_shop
FROM (
    SELECT DISTINCT
        o.order_id,
        DATEDIFF(o.order_delivered_customer_date,
                 o.order_purchase_timestamp) AS delivery_days
    FROM olist_orders_dataset o
    JOIN olist_order_items_dataset i ON o.order_id = i.order_id
    JOIN olist_products_dataset    pr ON i.product_id = pr.product_id
    WHERE pr.product_category_name = 'pet_shop'
      AND o.order_delivered_customer_date IS NOT NULL
) AS t;
```

**4. Average price and payment value for customers in São Paulo**

```sql
SELECT
    (SELECT ROUND(AVG(i.price), 2)
       FROM olist_order_items_dataset i
       JOIN olist_orders_dataset    o ON i.order_id = o.order_id
       JOIN olist_customers_dataset c ON o.customer_id = c.customer_id
      WHERE c.customer_city = 'sao paulo')   AS avg_item_price,
    (SELECT ROUND(AVG(p.payment_value), 2)
       FROM olist_order_payments_dataset p
       JOIN olist_orders_dataset    o ON p.order_id = o.order_id
       JOIN olist_customers_dataset c ON o.customer_id = c.customer_id
      WHERE c.customer_city = 'sao paulo')   AS avg_payment_value;
```

**5. Relationship between shipping days and review scores**

```sql
SELECT
    r.review_score,
    ROUND(AVG(DATEDIFF(o.order_delivered_customer_date,
                       o.order_purchase_timestamp)), 2) AS avg_delivery_days,
    COUNT(*)                                            AS review_records
FROM olist_orders_dataset o
JOIN olist_order_reviews_dataset r ON o.order_id = r.order_id
WHERE o.order_delivered_customer_date IS NOT NULL
GROUP BY r.review_score
ORDER BY r.review_score;
```

---

## 📉 Power BI Dashboard

A **Power BI** report was also built on the same dataset to explore sales, customer, and delivery performance with interactive visuals and filters.

<!-- Add your Power BI screenshot to the repo, then uncomment and fix the link below:
![Power BI Dashboard](https://github.com/rankhambeavantika-source/Olist-Ecommerce-Analytics/blob/main/YOUR-POWERBI-IMAGE.png?raw=true)
-->

**Sample DAX measures** (adjust table and column names to match your data model):

```dax
Total Payment Value = SUM ( olist_order_payments_dataset[payment_value] )

Total Paid Orders = DISTINCTCOUNT ( olist_order_payments_dataset[order_id] )

Average Review Score = AVERAGE ( olist_order_reviews_dataset[review_score] )

Average Delivery Days =
AVERAGEX (
    olist_orders_dataset,
    DATEDIFF (
        olist_orders_dataset[order_purchase_timestamp],
        olist_orders_dataset[order_delivered_customer_date],
        DAY
    )
)
```

---

## 🚀 Business Recommendations

- 🚚 **Improve delivery speed**: shorter delivery times directly lead to higher review scores. Focus on orders likely to take more than 13 days.
- 📅 **Run weekend campaigns**: only 23% of orders come on weekends, so there is room to grow with weekend-only offers.
- 💳 **Promote credit card offers**: since credit card is the preferred method, instalment plans and card cashback can lift conversions.
- 🏆 **Invest in top categories**: prioritize inventory and advertising for Health & Beauty, Watches & Gifts, and Bed, Bath & Table.
- 🔁 **Increase alternate payment usage**: boleto and voucher are underused compared to credit card, so targeted incentives could widen the customer base.

---

## 🛠️ Tools & Technologies

- **SQL (MySQL)**: joins, aggregations, subqueries, date functions
- **Microsoft Excel**
- **Pivot Tables**
- **Pivot Charts**
- **Slicers**
- **Power BI**: data modeling and DAX measures
- **Data Cleaning & Analysis**
- **Data Visualization**

---

## 🎛️ Interactive Features

The dashboard includes slicers so you can filter every chart and KPI instantly:

- 📆 **Year**
- 💳 **Payment type**
- 🗂️ **Product category (English)**
- 📦 **Order status**
- 🌎 **Customer state**

---

## 🚀 How to Use

1. Clone or download this repository.
2. Run the queries from the [SQL Analysis](#-sql-analysis) section on the Olist tables in your MySQL database.
3. Open the Excel workbook in **Microsoft Excel** and use the slicers on the right side of the dashboard to filter by year, payment type, category, order status, or state.
4. Open the **Power BI** report (`.pbix`) in Power BI Desktop to explore the interactive visuals.

---

## 📂 Project Details

| | |
|---|---|
| **Project** | Olist E-Commerce Analytics |
| **Tools** | SQL, Microsoft Excel, Power BI |
| **Category** | Data Analytics & Business Intelligence |
| **Dataset** | Olist Brazilian E-Commerce Public Dataset |

This project demonstrates how Excel can be used to transform raw e-commerce data into meaningful business insights through interactive dashboards and clear visualizations.

---

<div align="center">

⭐ If you found this project useful, consider giving it a star!

</div>
