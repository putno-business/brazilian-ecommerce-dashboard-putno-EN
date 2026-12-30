# 🛒 Olist Brazilian E-Commerce: Data Analysis & Executive Dashboard

<img src="assets/E-Commerce%20(1)_page-0001.jpg" width="400">

## 📌 Project Overview
This project aims to analyze the business performance, logistics efficiency, and customer satisfaction levels of **Olist**, one of the largest e-commerce platforms in Brazil. The analysis is visualized in an interactive dashboard using Looker Studio, designed for executive-level (C-Level) decision-making.

**Link to Interactive Dashboard:** [Click here to open Looker Studio](https://datastudio.google.com/s/gpyaVY5IbTM)

## 🛠️ Tools & Technologies Used
*   **Data Visualization & BI:** Looker Studio (Google Data Studio)
*   **Data Preparation/Cleaning:** SQL, Python
*   **Dataset:** Olist E-Commerce Public Dataset (Kaggle)

## 📊 Dashboard Previews & Key Insights

### 1. Executive Summary & Sales Performance
<img src="assets/E-Commerce%20(1)_page-0002.jpg" width="400">

*   **Insight:** Total revenue (price + freight) from 96,478 delivered orders was R$ 15.42 million. Sales grew through 2017, peaked in November 2017 (R$ 1.15 million), then held at around R$ 1 million per month during 2018.
*   **Top Categories:** `health_beauty` (R$ 1.41 million), `watches_gifts` (R$ 1.26 million), and `bed_bath_table` (R$ 1.23 million) contributed the most. Sales are widely spread: even the top category makes up only 9.2% of the total.
*   **Geographical Gap:** São Paulo accounts for 37.4% of revenue. Together with Rio de Janeiro and Minas Gerais it reaches 62.5%, so the North and West of Brazil still contribute little.

### 2. Logistics & Delivery Efficiency
<img src="assets/E-Commerce%20(1)_page-0004.jpg" width="400">

*   **Insight:** Average delivery time was 12.5 days. It rose to about 17 days in February 2018, then fell to about 8 days by August 2018.
*   **Performance:** Only 6.8% of orders arrived after the estimated date. The highest late-delivery rates are in the Northeast: AL (21.4%), MA (17.4%), and SE (15.2%).

### 3. Customer Satisfaction
<img src="assets/E-Commerce%20(1)_page-0005.jpg" width="400">

*   **Insight:** Most customers are satisfied: 59% of reviews are 5-Star and 20% are 4-Star. About 10% are 1-Star.
*   **Actionable Recommendation:** Among categories with at least 100 orders, the lowest ratings are in `office_furniture` (3.52), `fixed_telephony` (3.76), and `fashion_male_clothing` (3.76). `bed_bath_table` (3.92) also deserves priority because of its volume, at more than 9,000 orders.

## 🚀 Conclusions & Recommendations
1.  **Regional Expansion:** Study the feasibility of fulfillment centers outside São Paulo, starting with the Northeast, where late-delivery rates are highest.
2.  **Quality Audit:** Run regular reviews of seller partners in low-rated categories, especially `office_furniture` and `bed_bath_table`.

## 🧪 Data Quality Notes
*   Each row represents one item in a `delivered` order (110,197 items).
*   Payments and reviews are reduced to one row per order before joining, so orders with several payments are not counted twice.
*   1.3% of revenue comes from products with no category in the original dataset, labeled `unknown`.

---
*Created by Dian Nova Harial Putra - 2026* | *Let's connect on [LinkedIn](https://www.linkedin.com/in/nova-putra/)!*
