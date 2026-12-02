# Netflix Customer & Content Analytics

## Project Overview

The Netflix Customer & Content Analytics project focuses on analyzing customer engagement, viewing behaviour, subscription patterns and content performance.

This project uses MySQL for data cleaning and SQL-based analysis and Tableau Public for developing interactive dashboards.

The objective is to understand customer preferences, evaluate content performance and identify meaningful insights that support data-driven decisions.

## Project Objectives

- Analyze customer engagement and viewing behaviour.
- Understand customer ratings and watch-time patterns.
- Compare Basic, Standard and Premium subscription performance.
- Analyze customer distribution across different countries.
- Evaluate Movies and TV Shows distribution.
- Identify popular genres and content titles.
- Analyze content release-year trends.
- Explore customer engagement and content performance.

## Tools & Technologies

- MySQL – Data cleaning, validation and SQL analysis.
- Tableau Public – Interactive dashboard development and visualization.
- Microsoft Excel – Dataset inspection and preliminary data handling.

## Dataset Description

The project uses two datasets containing 20,000 records each.

### 1. Customers Dataset

Includes:
- Customer ID
- Show ID
- Customer Name
- Age
- Gender
- Country
- Subscription Type
- Watch Time (Minutes)
- Customer Rating

### 2. Content Dataset

Includes:
- Show ID
- Content Type
- Title
- Cast
- Country
- Date Added
- Release Year
- Rating
- Duration
- Genre

**Data Relationship:** The Customers and Content datasets were connected using the common Show ID field.

## Data Cleaning & Preparation

Data preparation was performed using MySQL.

Key activities:
- Checked missing and NULL values.
- Identified duplicate records.
- Verified column data types and formats.
- Validated customer ratings, age and watch-time values.
- Standardized date formats.
- Extracted Added Year, Added Month and Added Quarter.
- Checked relationships between Customers and Content datasets.

## SQL Analysis

SQL queries were used to analyze:

- Customer demographics and distribution.
- Customer ratings and viewing behaviour.
- Subscription type distribution.
- Customer distribution by country.
- Movies and TV Shows distribution.
- Content genre analysis.
- Content release-year trends.
- Content addition trends by year, month and quarter.
- Customer engagement and content performance.

## Tableau Dashboards

## Live Tableau Dashboards

Explore the interactive dashboards published on Tableau Public:

1. [Netflix Analytics Overview](https://public.tableau.com:9443/views/NetflixCustomerContentAnalytics/NETFLIXANALYTICSOVERVIEW)

2. [Netflix Customer & Subscription Insights](https://public.tableau.com:9443/views/NetflixCustomerSubscriptionInsights/NETFLIXCUSTOMERSUBSCRIPTIONINSIGHTS)

3. [Netflix Content Performance Analysis](https://public.tableau.com:9443/views/NetflixContentPerformanceAnalysis_17962250432660/NETFLIXCONTENTPERFORMANCEANALYSIS)

Three interactive dashboards were developed using Tableau Public.

### Dashboard 1 – Netflix Analytics Overview

![Dashboard 1](Tableau/Dashboard_1.png)

Provides an overall view of customer information, content distribution, countries and release-year trends.

### Dashboard 2 – Netflix Customer & Subscription Insights

![Dashboard 2](Tableau/Dashboard_2.png)

Analyzes customer demographics, subscription types, viewing behaviour and engagement patterns.

### Dashboard 3 – Netflix Content Performance Analysis

![Dashboard 3](Tableau/Dashboard_3.png)

Explores Movies vs TV Shows, genre distribution, customer ratings, most-watched titles and content addition trends.

## Key Project Highlights

- Total Customers: 20,000
- Unique Customers: 20,000
- Unique Content Titles: 12,602
- Average Customer Age: 46.63 years
- Average Watch Time: 2,505.63 minutes
- Movies: 10,134
- TV Shows: 9,866
- Countries: 10

## Key Business Insights

- The dataset contains 20,000 unique customers.
- Average customer watch time is approximately 2,505.63 minutes.
- Movies and TV Shows have a relatively balanced distribution.
- Romance, Action and Sci-Fi are among the leading genres.
- Customer ratings are distributed across five rating levels.
- Subscription analysis covers Basic, Standard and Premium plans.

## Business Recommendations

- Monitor viewing patterns to improve customer engagement.
- Analyze subscription preferences to support subscription strategies.
- Use genre and title performance insights to understand content preferences.
- Monitor customer ratings to evaluate content satisfaction.
- Analyze country-level customer distribution to understand market differences.
- Evaluate content addition trends to support content planning.

## Project Files

- **SQL:** MySQL analysis queries.
- **Tableau:** Tableau workbook and dashboard screenshots.
- **Documentation:** Detailed business analysis report.
- **Presentation:** Project presentation.

## Author

**Tharun Kumar M**

Aspiring Data Analyst

Skills: MySQL | Power BI | Tableau | Python | Advanced Excel

GitHub: https://github.com/tharun-kumarm
