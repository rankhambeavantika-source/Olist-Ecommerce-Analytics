<div align="center">

# 🛒 Olist E-Commerce Sales & Customer Analytics 📊

**✨ End-to-end e-commerce analytics using SQL, Power BI, and Microsoft Excel to turn raw data into actionable business insights ✨**

![SQL](https://img.shields.io/badge/Tool-SQL-4479A1?logo=mysql&logoColor=white)
![Power BI](https://img.shields.io/badge/Tool-Power%20BI-F2C811?logo=powerbi&logoColor=black)
![Microsoft Excel](https://img.shields.io/badge/Tool-Microsoft%20Excel-217346?logo=microsoft-excel&logoColor=white)
![DAX](https://img.shields.io/badge/Language-DAX-F2C811?logo=powerbi&logoColor=black)
![Category](https://img.shields.io/badge/Category-Data%20Analytics-blue)
![Dataset](https://img.shields.io/badge/Dataset-Olist%20Brazilian%20E--Commerce-orange)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen)

</div>

---

## 📑 Table of Contents

- [🔎 Overview](#-overview)
- [📉 Power BI Dashboard](#-power-bi-dashboard)
- [🎯 Key Performance Indicators](#-key-performance-indicators)
- [📊 Dashboard Visuals](#-dashboard-visuals)
- [💡 Key Insights](#-key-insights)
- [❓ Business Questions & Answers](#-business-questions--answers)
- [🧩 Data Model](#-data-model)
- [🧮 DAX Measures](#-dax-measures)
- [🗄️ SQL Analysis](#️-sql-analysis)
- [📗 Excel Dashboard](#-excel-dashboard)
- [🚀 Business Recommendations](#-business-recommendations)
- [🛠️ Tools & Technologies](#️-tools--technologies)
- [▶️ How to Use](#️-how-to-use)
- [📂 Project Details](#-project-details)

---

## 🔎 Overview

This project analyzes the **🇧🇷 Olist Brazilian E-Commerce dataset** to evaluate sales performance, customer behavior, payment trends, and delivery efficiency.

**🔄 Workflow**

| Step | Tool | Purpose |
|:----:|------|---------|
| 1️⃣ | 🗄️ **SQL** | Query the raw tables and answer the core business questions |
| 2️⃣ | 📉 **Power BI** | Main interactive report with a data model, DAX measures, and filterable visuals |
| 3️⃣ | 📗 **Excel** | Pivot-based dashboard for lightweight exploration |

**🧭 Analysis Themes**

| Theme | Focus |
|-------|-------|
| 📈 **Sales Intelligence** | Revenue, product categories, and sales trends |
| 👥 **Customer Insights** | Review scores, payment preferences, ordering behavior |
| 💼 **Business Performance** | Delivery efficiency and order volume over time |

---

## 📉 Power BI Dashboard

![Olist Power BI Dashboard](https://github.com/rankhambeavantika-source/Olist-Ecommerce-Analytics/blob/main/powerbi-dashboard.png?raw=true)

### 📥 Download the Interactive Power BI Dashboard

[![Download .pbix](https://img.shields.io/badge/⬇️%20Download-Dashboard%20(.pbix)-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)](https://github.com/rankhambeavantika-source/Olist-Ecommerce-Analytics/releases/download/v1.0/E-commerce.analysis.pbix)
[![Release Details](https://img.shields.io/badge/🔖%20View-Release%20Details-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/rankhambeavantika-source/Olist-Ecommerce-Analytics/releases/tag/v1.0)

- ⬇️ [**Download Olist E-Commerce Analytics Dashboard (.pbix)**](https://github.com/rankhambeavantika-source/Olist-Ecommerce-Analytics/releases/download/v1.0/E-commerce.analysis.pbix)
- 🔖 [**View Release Details**](https://github.com/rankhambeavantika-source/Olist-Ecommerce-Analytics/releases/tag/v1.0)

> 💡 Open the `.pbix` file in **Power BI Desktop** to explore the interactive report.

> 📅 **Date range covered:** 15 Sep 2016 → 29 Aug 2018
>
> 🎛️ **Slicers:** 🏷️ Product Category · 🗓️ Month · 💳 Payment Type · 📆 Year · 📦 Order Status · ⏳ Order Date Range

---

## 🎯 Key Performance Indicators

| | KPI | Value |
|:-:|-----|-------|
| 🚚 | Avg Delivery Days | **11.31 days** |
| 📦 | Avg Product Price | **R$ 106.87** |
| 💳 | Avg Payment Value | **R$ 134.30** |
| 👥 | Total Customers | **96K** |
| 🛒 | Total Orders | **96K** |
| 💰 | Total Revenue | **R$ 15.42M** |

---

## 📊 Dashboard Visuals

| | Visual | What it shows |
|:-:|--------|---------------|
| 📅 | **Weekday vs Weekend Sales** (pie) | Weekdays: R$ 11.91M (77.21%) · Weekends: R$ 3.51M (22.79%) |
| ⭐ | **5-Star Orders by Payment Method** (column) | 💳 Credit card ~5.1K · 🧾 Boleto ~1.2K · 🎟️ Voucher ~0.2K · 🏧 Debit card ~0.2K |
| 📍 | **São Paulo Spending Analysis** (bar) | Avg payment value R$ 134 vs avg product price R$ 107 |
| 🐾 | **Pet Shop Delivery Performance** (gauge) | Average delivery days, scale 0 → 22.63 |
| 📈 | **Delivery Time vs Customer Satisfaction** (line) | Average review score by shipping days |
| 📦 | **Order Status Distribution** (bar) | Delivered orders dominate; canceled orders are negligible |
| 💹 | **Total Payment Value by Year** (line) | Payment value trend from late 2016 to 2018 |

---

## 💡 Key Insights

- 📅 **Weekdays drive demand**: about **77%** of sales value comes from weekdays vs **23%** from weekends.
- 💳 **Credit cards dominate** the 5-star orders, well ahead of boleto, voucher, and debit card.
- 📍 **São Paulo customers pay more than the product price** (R$ 134 vs R$ 107), likely reflecting shipping and other charges.
- 🚚 **Faster delivery = better reviews** ⭐: the average review score is highest (about **4.4**) for very short shipping times and falls steadily toward **1** as shipping days increase.
- ⚠️ **Beyond ~50 days** the satisfaction line becomes erratic because very few orders take that long.
- ✅ **Almost all orders are delivered**; canceled orders are a tiny fraction.
- 📈 **Steady growth over time**: payment value climbs from early 2017 through 2018, with notable spikes (around R$ 120K and R$ 153K).
- 📉 The drop at the very end of the timeline reflects the end of the dataset's coverage.

---

## ❓ Business Questions & Answers

### 1️⃣ 📅 Weekday vs Weekend payment statistics
✅ Weekdays account for **R$ 11.91M (77.21%)** and weekends **R$ 3.51M (22.79%)**.

### 2️⃣ ⭐💳 Orders with review score 5 and payment type credit card
✅ Credit card is the largest group among 5-star orders (about **5.1K** in the chart).

> ⚠️ `[verify against your SQL result before publishing]`

### 3️⃣ 🐾 Average delivery days for `pet_shop`
👉 **`[add value]` days**. Select *pet_shop* in the Product Category slicer to read it.

> ℹ️ For comparison, the overall average is **11.31 days**.

### 4️⃣ 📍 Average price and payment value for São Paulo customers

| | Metric | Value |
|:-:|--------|-------|
| 🏷️ | Avg Product Price | **R$ 107** |
| 💳 | Avg Payment Value | **R$ 134** |

### 5️⃣ 🚚⭐ Shipping days vs review scores
📉 There is a clear **negative relationship**: the longer the delivery, the lower the review score. The line chart shows the average score dropping from about **4.4** to about **1** as shipping days increase.

---

## 🧩 Data Model

| | Table | Role | Key Relationships |
|:-:|-------|------|-------------------|
| 🧾 | `olist_orders_dataset` | Fact (orders) | `order_id`, `customer_id` |
| 📦 | `olist_order_items_dataset` | Fact (items) | `order_id`, `product_id` |
| 💳 | `olist_order_payments_dataset` | Fact (payments) | `order_id` |
| ⭐ | `olist_order_reviews_dataset` | Fact (reviews) | `order_id` |
| 👥 | `olist_customers_dataset` | Dimension | `customer_id` |
| 🏷️ | `olist_products_dataset` | Dimension | `product_id` |
| 🌐 | `product_category_name_translation` | Dimension | `product_category_name` |

> 💡 **Tip:** use one-to-many relationships with single-direction filtering.

---

## 🧮 DAX Measures

> 🔧 Adjust table and column names to match your data model.

```dax
Total Revenue = SUM ( olist_order_payments_dataset[payment_value] )

Total Orders = DISTINCTCOUNT ( olist_orders_dataset[order_id] )

Total Customers = DISTINCTCOUNT ( olist_customers_dataset[customer_unique_id] )

Avg Product Price = AVERAGE ( olist_order_items_dataset[price] )

Avg Payment Value = AVERAGE ( olist_order_payments_dataset[payment_value] )

Avg Delivery Days =
AVERAGEX (
    FILTER (
        olist_orders_dataset,
        NOT ISBLANK ( olist_orders_dataset[order_delivered_customer_date] )
    ),
    DATEDIFF (
        olist_orders_dataset[order_purchase_timestamp],
        olist_orders_dataset[order_delivered_customer_date],
        DAY
    )
)

Weekend Sales =
CALCULATE (
    [Total Revenue],
    WEEKDAY ( olist_orders_dataset[order_purchase_timestamp], 2 ) >= 6
)

Weekday Sales =
CALCULATE (
    [Total Revenue],
    WEEKDAY ( olist_orders_dataset[order_purchase_timestamp], 2 ) <= 5
)

5-Star Orders =
CALCULATE (
    DISTINCTCOUNT ( olist_orders_dataset[order_id] ),
    olist_order_reviews_dataset[review_score] = 5
)
```

---

## 🗄️ SQL Analysis

SQL (**MySQL**) was used to answer the five main KPI questions directly from the Olist tables.

**1️⃣ 📅 Weekday vs Weekend payment statistics**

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

**2️⃣ ⭐💳 Orders with review score 5 and payment type credit card**

```sql
SELECT COUNT(DISTINCT o.order_id) AS five_star_credit_card_orders
FROM olist_orders_dataset o
JOIN olist_order_payments_dataset p ON o.order_id = p.order_id
JOIN olist_order_reviews_dataset  r ON o.order_id = r.order_id
WHERE r.review_score = 5
  AND p.payment_type = 'credit_card';
```

**3️⃣ 🐾 Average delivery days for `pet_shop`**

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

**4️⃣ 📍 Average price and payment value for customers in São Paulo**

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

**5️⃣ 🚚⭐ Relationship between shipping days and review scores**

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

## 📗 Excel Dashboard

A pivot-based Excel version of the dashboard is also included 🧮.

![Olist E-Commerce Dashboard](https://github.com/rankhambeavantika-source/Olist-Ecommerce-Analytics/blob/main/E-commerce%20analaysis.png?raw=true)

---

## 🚀 Business Recommendations

- 🚚 **Improve delivery speed**: shorter delivery times directly lead to higher review scores ⭐.
- 📅 **Run weekend campaigns**: only about 23% of sales come on weekends, so there is room to grow with weekend-only offers 🎉.
- 💳 **Promote credit card offers**: since credit card is the preferred method, instalment plans and cashback can lift conversions 💸.
- 🔁 **Increase alternate payment usage**: boleto 🧾, voucher 🎟️, and debit card 🏧 are underused, so targeted incentives could widen the customer base.
- 📍 **Review São Paulo pricing and shipping**: customers there pay noticeably more than the product price, so check whether shipping costs are hurting conversion 🔍.

---

## 🛠️ Tools & Technologies

| | Tool | Used for |
|:-:|------|----------|
| 🗄️ | **SQL (MySQL)** | Joins, aggregations, subqueries, date functions |
| 📉 | **Power BI** | Data modeling, DAX measures, interactive visuals, slicers |
| 📗 | **Microsoft Excel** | Pivot tables, pivot charts, slicers |
| 🧹 | **Data Cleaning & Analysis** | Preparing and validating the data |
| 🎨 | **Data Visualization** | Turning numbers into clear stories |

---

## ▶️ How to Use

1. 📥 Clone or download this repository.
2. 📉 [Download the **Power BI** report (`.pbix`)](https://github.com/rankhambeavantika-source/Olist-Ecommerce-Analytics/releases/download/v1.0/E-commerce.analysis.pbix) and open it in **Power BI Desktop**. If prompted, point the data source to your local copy of the Olist CSV files and click **Refresh** 🔄.
3. 🎛️ Use the slicers (Product Category, Month, Payment Type, Year, Order Status) and the date range selector to filter every visual.
4. 🗄️ *(Optional)* Run the [SQL queries](#️-sql-analysis) on your MySQL database to verify the numbers.
5. 📗 *(Optional)* Open the Excel workbook and use its slicers to explore the pivot dashboard.

---

## 📂 Project Details

| | | |
|:-:|---|---|
| 📌 | **Project** | Olist E-Commerce Analytics |
| 🛠️ | **Tools** | SQL, Power BI, Microsoft Excel |
| 🏷️ | **Category** | Data Analytics & Business Intelligence |
| 🗃️ | **Dataset** | Olist Brazilian E-Commerce Public Dataset |

---

<div align="center">

⭐ **If you found this project useful, consider giving it a star!** ⭐

Made with ❤️ using SQL · Power BI · Excel

</div>
