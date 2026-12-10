<div align="center">

# 🛒 Olist E-Commerce Sales & Customer Analytics

**An interactive Excel dashboard that turns raw e-commerce data into actionable business insights.**

![Microsoft Excel](https://img.shields.io/badge/Tool-Microsoft%20Excel-217346?logo=microsoft-excel&logoColor=white)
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
- [Business Recommendations](#-business-recommendations)
- [Tools & Technologies](#️-tools--technologies)
- [Interactive Features](#-interactive-features)
- [How to Use](#-how-to-use)
- [Project Details](#-project-details)

---

## 🔎 Overview

This project analyzes the **Olist Brazilian E-Commerce dataset** using **Microsoft Excel** to evaluate sales performance, customer behavior, payment trends, and delivery efficiency. The dashboard is organized around three themes:

| Theme | Focus |
|-------|-------|
| 📈 **Sales Intelligence** | Revenue, product categories, and sales trends |
| 👥 **Customer Insights** | Review scores, payment preferences, ordering behavior |
| 💼 **Business Performance** | Delivery efficiency and order volume over time |

---

## 📊 Dashboard Preview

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

## 🚀 Business Recommendations

- 🚚 **Improve delivery speed**: shorter delivery times directly lead to higher review scores. Focus on orders likely to take more than 13 days.
- 📅 **Run weekend campaigns**: only 23% of orders come on weekends, so there is room to grow with weekend-only offers.
- 💳 **Promote credit card offers**: since credit card is the preferred method, instalment plans and card cashback can lift conversions.
- 🏆 **Invest in top categories**: prioritize inventory and advertising for Health & Beauty, Watches & Gifts, and Bed, Bath & Table.
- 🔁 **Increase alternate payment usage**: boleto and voucher are underused compared to credit card, so targeted incentives could widen the customer base.

---

## 🛠️ Tools & Technologies

- **Microsoft Excel**
- **Pivot Tables**
- **Pivot Charts**
- **Slicers**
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
2. Open the Excel workbook in **Microsoft Excel**.
3. Use the slicers on the right side of the dashboard to filter by year, payment type, category, order status, or state.
4. Explore how the KPIs and charts update dynamically.

---

## 📂 Project Details

| | |
|---|---|
| **Project** | Olist E-Commerce Analytics |
| **Tool** | Microsoft Excel |
| **Category** | Data Analytics & Business Intelligence |
| **Dataset** | Olist Brazilian E-Commerce Public Dataset |

This project demonstrates how Excel can be used to transform raw e-commerce data into meaningful business insights through interactive dashboards and clear visualizations.

---

<div align="center">

⭐ If you found this project useful, consider giving it a star!

</div>
