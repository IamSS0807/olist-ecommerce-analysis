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
An end-to-end analysis of 99,441 Olist e-commerce orders (2016–2018) reveals a high-fulfillment marketplace generating R$ 15.42M in gross revenue across 96,478 delivered orders (97.02% fulfillment rate) at an Average Order Value (AOV) of R$ 159.83, heavily supported by multi-installment credit card purchases. While overall operational performance appears strong—with a 93.22% on-time delivery rate and a 4.16 / 5.00 average customer review score—deeper cohort and logistics analysis uncovers two critical threats to long-term growth:

• Shipping Delays Drive Severe Satisfaction Drops: Although only 6.78% of delivered orders arrived past their estimated delivery date, late deliveries cause average customer ratings to plummet from 4.29 stars (on-time) to 2.27 stars (late)—a 2.02-star drop driven primarily by long-haul regional bottlenecks in northern and northeastern states (AL, MA, SE, PI), where late rates reach 18%–22%.

• Critical Customer Retention Gap: Across 96,096 unique buyers, 96.9% purchased only once (a 3.1% repeat purchase rate), demonstrating that while Olist acquires customers effectively, post-purchase engagement and regional delivery reliability must improve to capture recurring lifetime value.




