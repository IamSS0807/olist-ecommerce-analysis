# Olist-ecommerce-analysis
 Olist Brazilian E-Commerce Operations &amp; Customer Retention Analysis  An end-to-end data analytics portfolio project evaluating how shipping delays, regional logistics bottlenecks, and payment methods impact customer review scores and repeat purchase behavior across 99,441 e-commerce orders (2016–2018).
 
Tech Stack: Excel (Data Profiling & Audit) • Python / pandas (ETL & Feature Engineering) • MySQL (Relational Modeling & Business Queries) • Power BI (DAX & Interactive Storytelling)


# 1. Business Problem
Olist connects small businesses across Brazil to major marketplaces. Leadership sought to understand key drivers behind customer satisfaction fluctuations and low repeat purchase rates:
1. How severely do late deliveries impact customer review scores?
2. Which Brazilian states and product categories experience the worst shipping delays?
3. How do payment methods and credit card installments influence Average Order Value (AOV)?
4. What is the true repeat-buyer retention rate across the platform?

# 2. End-to-End Analytics Architecture
<img width="620" height="238" alt="image" src="https://github.com/user-attachments/assets/8578bc12-4512-42bc-8409-11f02ea96a22" />


# 3. Data Profiling & Cleaning Decisions
• Scope Optimization (Excel Audit): Scoped analysis to the 7 core tables required for operations and satisfaction. Deliberately excluded olist_geolocation_dataset (1M+ rows with duplicate zip codes that cause many-to-many join inflation) and olist_sellers_dataset.
• Deduplication & Grain Control (Python):
	• Deduplicated order_reviews from 99,224 to 98,673 rows (retaining the latest review per order_id) to prevent revenue double-counting during SQL joins.
	• Used customer_unique_id (96,096 unique buyers) rather than customer_id (99,441 order-specific IDs) to accurately measure repeat purchases.
• Feature Engineering: Created delivery_days, delay_days (actual vs. estimated delivery), and delivery_status (On-Time vs. Late), and mapped 610 null categories plus 2 untranslated Portuguese categories (pc_gamer, portateis_cozinha_e_preparadores_de_alimentos)


# 4. Key Findings & Executive Summary

<img width="492" height="196" alt="image" src="https://github.com/user-attachments/assets/006ceb23-25b8-424f-a596-5392c3d3623f" />


# 5. Deep-Dive Insights

1. Shipping Delays Destroy Customer Satisfaction: On-time orders average 4.29 stars, whereas late orders plummet to 2.27 stars—a 2.02-star drop that accounts for the vast majority of 1-star reviews.
2. Severe Regional Logistics Bottlenecks: While southeastern hubs like São Paulo (SP) achieve ~94%+ on-time delivery in under 9 days, northern and northeastern states (AL, MA, SE, PI) suffer 18%–22% late-delivery rates and average transit times exceeding 20 days.
3. Low Repeat Purchase Retention (~3.1%): Out of 96,096 unique customers, roughly 96.9% are one-time buyers, indicating minimal post-purchase retention marketing.
4. Installment Payments Drive Higher Basket Sizes: Credit cards account for ~74% of transaction volume, with multi-installment orders yielding significantly higher AOV than single-payment boleto or voucher transactions.


