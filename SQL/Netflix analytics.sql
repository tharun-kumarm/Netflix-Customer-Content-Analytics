-- database creation
create database Netflix_Analytics;

-- using the databases
use Netflix_Analytics;

-- creating tables
create table customers (
Customer_id INT,
    Show_id VARCHAR(20),
    Customer_name VARCHAR(100),
    Age INT,
    Gender VARCHAR(20),
    Country VARCHAR(100),
    Subscription_type VARCHAR(50),
    Watch_time_minutes INT,
    Rating DECIMAL(3,1)
);

create table content(
 Show_id VARCHAR(20),
    Type VARCHAR(20),
    Title VARCHAR(255),
    Cast TEXT,
    Country VARCHAR(255),
    Date_added VARCHAR(50),
    Release_year INT,
    Rating VARCHAR(20),
    Duration VARCHAR(50),
    Genre VARCHAR(255)
);

SHOW VARIABLES LIKE 'local_infile';
set global local_infile = 1;

-- import datas into tables customers
load data local infile 'D:/data_analyst/own project/mysql 2/Netflix customer analytics-project/Dataset/customers.csv'
into table customers
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows;

-- delete rows 
truncate table customers;


-- alter field data types

ALTER TABLE CUSTOMERS
MODIFY Customer_id varchar(20);

select * from customers;

 -- import data into table content 
 
load data local infile 'D:/data_analyst/own project/mysql 2/Netflix customer analytics-project/Dataset/Content.csv'
into table content
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows;

-- customer_rows
select count(*) as customer_rows from customers;
-- content rows
select count(*) as content_rows from content;

select * from customers limit 10;
select * from content limit 10;

-- check the misssing values from customer table fields
-- validation  
SELECT
    SUM(Customer_id IS NULL) AS missing_customer_id,
    SUM(Show_id IS NULL) AS missing_show_id,
    SUM(Customer_name IS NULL) AS missing_customer_name,
    SUM(Age IS NULL) AS missing_age,
    SUM(Gender IS NULL) AS missing_gender,
    SUM(Country IS NULL) AS missing_country,
    SUM(Subscription_type IS NULL) AS missing_subscription,
    SUM(Watch_time_minutes IS NULL) AS missing_watch_time,
    SUM(Rating IS NULL) AS missing_rating
FROM customers;

-- check the misssing values from content table fields

SELECT
    SUM(Show_id IS NULL) AS missing_show_id,
    SUM(Type IS NULL) AS missing_type,
    SUM(Title IS NULL) AS missing_title,
    SUM(Country IS NULL) AS missing_country,
    SUM(Date_added IS NULL) AS missing_date_added,
    SUM(Release_year IS NULL) AS missing_release_year,
    SUM(Rating IS NULL) AS missing_rating,
    SUM(Duration IS NULL) AS missing_duration,
    SUM(Genre IS NULL) AS missing_genre
FROM content;

-- check dupilcate values from customer table
select
customer_id,show_id,count(*) as record_count
from customers
group by customer_id,show_id
having 	count(*) > 1;

-- check duplicated from content table
select 
show_id,count(*) as record_count
from content
group by show_id
having count(*) > 1;

-- checking relationships 

select count(*) as unmatched_shows
from customers c
left join content ct
on c.show_id = ct.show_id
where ct.show_id is null;

-- phase 1 
--  unique customers
select count(distinct customer_id) as unique_customers from customers;

-- uniques titles
select count(distinct title) as uniques_title from content;

-- section 2
-- minimum , maximum, average age
select 
max(age) as maximum_age,
min(age) as minimum_age,
avg(age) as average_age from customers;

-- gender represents
select distinct gender from customers;

-- subscription types
select distinct subscription_type from customers;

-- no of countries
select count(distinct country) as total_countries
from customers;

-- min,max,avg watching time

select
min(watch_time_minutes) as min_watch_time,
max(watch_time_minutes) as max_watch_time,
avg(watch_time_minutes) as avg_watch_time
from customers;

-- min,max,avg rating
select
min(rating) as min_rating,
max(rating) as max_rating,
avg(rating) as avg_rating
from customers;

-- section 	3
-- How many Movies and TV Shows are available?
select 
type,count(*) as content_count
from content
group  by type;

-- What is the earliest release year?
select
min(release_year) as earlieast_release_year
from content;

-- What is the latest release year?
select
max(release_year) as latest_release_year
from content;

--  What content ratings are available?

select distinct rating from content 
order by rating;

-- 5. How many different genres are available?

select 
count(distinct genre) as total_genre
from content;

-- How many countries are represented in the content data?

select count(distinct country) as total_countries
from content;

-- Phase 1 — D. Data Structure
-- Check the customer table columns
describe customers;

-- 2. Check the content table columns
describe content;

-- Identify the customer identifier
select count(*) as total_records,
count(distinct customer_id) as uniques_customers
from customers;

-- identify the content identifier
select
count(*) as total_records,
count(distinct show_id) as unique_show_id
from content;

-- Check whether Show_id is repeated in customer viewing data
select
show_id,
count(*) as viewing_records
from customers
group by show_id
having count(*) > 1
order by viewing_records desc ;


select count(*) as unmatched_shows
from customers c
left join content ct
on c.show_id = ct.show_id
where ct.show_id is null;


-- PHASE 2
SELECT
Customer_id,
show_id,
customer_name,
age,
gender,
country,
subscription_type,
watch_time_minutes,
rating
from customers
group by 
Customer_id,
show_id,
customer_name,
age,
gender,
country,
subscription_type,
watch_time_minutes,
rating
having count(*) >1;

-- Are there duplicate Customer_id values?

select
customer_id,
count(*) as customer_records
from customers
group by customer_id
having count(*) >1;

-- Are there duplicate Customer_id + Show_id combinations?
select
customer_id,show_id,
count(*) as customer_records
from customers
group by customer_id,show_id
having count(*) > 1;

-- Are there NULL or blank values?
select
sum(customer_id is null or trim(customer_id)='') as customer_id_missing,
SUM(Show_id IS NULL OR TRIM(Show_id) = '') AS Show_id_missing,
    SUM(Customer_name IS NULL OR TRIM(Customer_name) = '') AS Customer_name_missing,
    SUM(Age IS NULL) AS Age_missing,
    SUM(Gender IS NULL OR TRIM(Gender) = '') AS Gender_missing,
    SUM(Country IS NULL OR TRIM(Country) = '') AS Country_missing,
    SUM(Subscription_type IS NULL OR TRIM(Subscription_type) = '') AS Subscription_missing,
    SUM(Watch_time_minutes IS NULL) AS Watch_time_missing,
    SUM(Rating IS NULL) AS Rating_missing
    from customers;
    
-- Are there invalid ages?

select 
customer_id,age
from customers
where age < 13 or age >100;    

-- Are there invalid gender values?
select distinct gender from customers
where gender not in ('male','female','others');

-- Are there invalid subscription types?
select distinct subscription_type 
from 
customers
where subscription_type not in ('basic','standard','premium');

-- Are there invalid watch-time values?
select
customer_id,watch_time_minutes
from customers
where watch_time_minutes < 0;

-- Are there invalid customer ratings?
select
customer_id,
rating
from customers
where rating < 0 or rating > 5;

-- phase 2 section b
-- Are there duplicate Show_id values?
select 
show_id,
count(*) as total_records
from content
group by show_id
having count(*) > 1;

-- Are there NULL or blank values in the content table?
SELECT
    SUM(Show_id IS NULL OR TRIM(Show_id) = '') AS Show_id_missing,
    SUM(Type IS NULL OR TRIM(Type) = '') AS Type_missing,
    SUM(Title IS NULL OR TRIM(Title) = '') AS Title_missing,
    SUM(Cast IS NULL OR TRIM(Cast) = '') AS Cast_missing,
    SUM(Country IS NULL OR TRIM(Country) = '') AS Country_missing,
    SUM(Date_added IS NULL OR TRIM(Date_added) = '') AS Date_added_missing,
    SUM(Release_year IS NULL) AS Release_year_missing,
    SUM(Rating IS NULL OR TRIM(Rating) = '') AS Rating_missing,
    SUM(Duration IS NULL OR TRIM(Duration) = '') AS Duration_missing,
    SUM(Genre IS NULL OR TRIM(Genre) = '') AS Genre_missing
FROM content;

-- Are there invalid content types?

select distinct type from content 
where type not in  ('movie','tv show'); 

-- Invalid Release Years
SELECT
    Show_id,
    Title,
    Release_year
FROM content
WHERE Release_year < 1900
   OR Release_year > YEAR(CURDATE());

-- Are there invalid content ratings?
SELECT DISTINCT Rating
FROM content
WHERE Rating NOT IN (
    'G', 'PG', 'PG-13', 'R',
    'TV-14', 'TV-G', 'TV-MA',
    'TV-PG', 'TV-Y', 'TV-Y7'
);

-- Are there invalid genres?
select 
genre,
count(*) as content_count
from content
group by genre
order by content_count desc;

-- Are there invalid countries?
select
country,
count(*) as country_count
from content
group by country
order by country_count;

-- section c
-- Are there customer records with no matching content?
select count(*) as unmatched_customer_records
from customers c
left join content ct
on c.show_id=ct.show_id
where ct.show_id is null;

-- Are there content records with no customer viewing records?
select
count(*) as content_without_viewing
from content ct 
left join customers c on ct.show_id = c.show_id
where c.show_id is null; 

-- phase 3
-- Date Transformation
-- 1. Date_added stored in a proper date format?

select * from content;
select date_added from content;

select
date_added,
count(*) as content_date_count
from content
group by date_added
order by date_added
limit 20;

select count(*) as invalid_dates
from content
where str_to_date(date_added,'%M %d,%Y') is null;

-- addd column
alter table content
add column date_added_clean date;

update content
set date_added_clean = str_to_date(date_added,'%M %d,%Y');

select
date_added,date_added_clean
from content
limit 10;

-- Are there any invalid date values after the transformation?
select count(*) as invalid_date
from content
where date_added_clean is null;
describe content;

-- alter table ctreate new columns
ALTER TABLE content
ADD COLUMN Added_Year INT,
ADD COLUMN Added_Month VARCHAR(20),
ADD COLUMN Added_Quarter VARCHAR(10);

update content
set 
added_year = year(date_added_clean),
added_month = month(date_added_clean),
added_quarter =concat('Q',quarter(date_added_clean));

select
date_added_clean,
added_year,
added_month,
added_quarter
from content
limit 10;

select 
count(*) as total_records,
sum(date_added_clean is null) as missing_dates,
sum(added_year is null) as missing_years,
sum(added_month is null ) as missing_month,
sum(added_quarter is null) as missing_quarter
from content; 


select
added_month,
count(*) as content_count
from content
group by added_month
order by added_month;

select
count(*) as total_rows,
sum(added_year <> year(date_added_clean)) as incorrect_years,
sum(added_month <> month(date_added_clean)) as incorrect_years,
sum(added_quarter <> concat('Q',quarter(date_added_clean))) as incorrect_quarter
from content;

select
added_quarter,
count(*) as total_records
from content
group by added_quarter
order by added_quarter;

describe content;

-- Write a MySQL query to count records for each type in the content table, sorted by count descending.

select
type,
count(*) as total_count
from content
group by type
order by total_count desc;

-- Find the top 5 genres by content count.
select
genre,
count(*) as total_records
from content
group by genre
order by total_records desc
limit 5;

-- Find the number of records with missing values in genre, rating, and duration in the content table.
select 
count(*) as ttoal_records,
sum(genre is null ) as missing_genre,
sum(rating is null) as missing_rating,
sum(duration is null) as missing_duration
from 
content;

-- Check whether release_year contains values outside 1950–2024.

select
count(*) as invalid_release_year
from content
where release_year < 1950 or release_year > 2024;

-- Check whether duration has empty strings ('') in the content table.
select count(*) as empty_duration
from content
where duration = '';

-- Count customer records where customers.rating is outside the expected range of 0–5.
select
count(*) as invalid_rating
from customers
where rating < 0 or rating > 5;

-- Check for customer records with missing Customer_name or Country values.
select
count(*) as missing_records
from customers
where customer_name is null or country is null;

-- Check for empty strings in Customer_name or Country in the customers table. Count the affected records.
select
count(*) as empty_strings
from customers
where customer_name='' or country = '';

-- phase 4
-- Section A — Customer Engagement Analysis

-- What is the total number of customer records, unique customers, and shows watched?

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT customer_id) AS unique_customers,
    COUNT(DISTINCT show_id) AS unique_shows
FROM customers;

-- What are the average, minimum, and maximum watch times?
SELECT
    round(avg(watch_time_minutes),2) AS avg_watch_time,
    MIN(watch_time_minutes) AS min_watch_time,
    MAX(watch_time_minutes) AS max_watch_time
FROM customers;

-- Which customers have the highest watch times?
select 
customer_id,
customer_name,
country,
subscription_type,
watch_time_minutes
from customers
order by watch_time_minutes desc
limit 10;

-- How are customer ratings distributed?
select
rating,
count(*) as rating_count
from customers
group by rating
order by rating desc;


-- Section B — Subscription Analysis
-- How many customers belong to each subscription type?

select 
subscription_type,
count(*) as customers_count
from customers
group by subscription_type
order by customers_count desc;

-- What is the average watch time for each subscription type?
select
subscription_type,
count(*) as total_records,
round(avg(watch_time_minutes),2) as avg_watch_time
from customers
group by subscription_type
order by avg_watch_time desc;

-- What is the average customer rating for each subscription type?
SELECT
    subscription_type,
    ROUND(AVG(rating), 2) AS avg_customer_rating,
    COUNT(*) AS total_records
FROM customers
GROUP BY subscription_type
ORDER BY avg_customer_rating DESC;


-- Section C — Geographic Analysis
-- Question 8: Which countries have the highest number of customer records?

SELECT
    country,
    COUNT(*) AS total_records
FROM customers
GROUP BY country
ORDER BY total_records DESC
LIMIT 10;

-- Which countries have the highest average watch time?
SELECT
    country,
    COUNT(*) AS total_records,
    ROUND(AVG(watch_time_minutes), 2) AS avg_watch_time
FROM customers
GROUP BY country
ORDER BY avg_watch_time DESC;


-- Which countries have the highest average customer ratings?
SELECT
    country,
    COUNT(*) AS total_records,
    ROUND(AVG(rating), 2) AS avg_customer_rating
FROM customers
GROUP BY country
ORDER BY avg_customer_rating DESC;

-- Section D — Content Library Analysis
-- How many movies and TV shows are in the content library?

SELECT
    type,
    COUNT(*) AS total_titles
FROM content
GROUP BY type
ORDER BY total_titles DESC;

-- Which five genres have the most titles?
SELECT GENRE FROM CONTENT;

SELECT 
GENRE,
COUNT(*) AS TOTAL_TITLES
FROM CONTENT
group by GENRE
ORDER BY TOTAL_TITLES DESC LIMIT 5 ;

-- How many titles were released in each year?
SELECT
    release_year,
    COUNT(*) AS total_titles
FROM content
GROUP BY release_year
ORDER BY release_year DESC;

-- How many titles were added to the platform in each year?
SELECT
ADDED_YEAR,
count(*) AS TOTAL_TITLES
FROM CONTENT
GROUP BY  ADDED_YEAR
ORDER BY ADDED_YEAR;


-- How many movies and TV shows were added in each year?
SELECT
    added_year,
    type,
    COUNT(*) AS total_titles
FROM content
GROUP BY added_year, type
ORDER BY added_year, type;

-- Which maturity classifications appear most frequently?
SELECT
RATING,
count(*) AS TOTAL_RECORDS
FROM CONTENT
GROUP BY RATING
order by TOTAL_RECORDS DESC;

-- Section E — Customer and Content Relationship Analysis
-- Which titles have the highest average customer ratings?
SELECT
CT.SHOW_ID,
CT.TYPE,
CT.TITLE,
ROUND(AVG(C.RATING),2) AS AVG_CUSTOMER_RATING,
COUNT(*) AS TOTAL_RECORDS
FROM CONTENT CT
JOIN CUSTOMERS C
ON CT.SHOW_ID=C.SHOW_ID
GROUP BY 
CT.SHOW_ID,
CT.TYPE,
CT.TITLE
HAVING COUNT(*) >= 2
ORDER BY AVG_CUSTOMER_RATING DESC, TOTAL_RECORDS DESC
LIMIT 10;


-- Which titles have the highest total watch time?
SELECT
CT.SHOW_ID,
CT.TYPE,
CT.TITLE,
SUM(C.WATCH_TIME_MINUTES) AS TOTAL_WATCH_TIME,
COUNT(*) AS TOTAL_RECORDS
FROM CONTENT CT
JOIN CUSTOMERS C 
ON CT.SHOW_ID =C.SHOW_ID
GROUP BY 
CT.SHOW_ID,
CT.TYPE,
CT.TITLE
ORDER BY TOTAL_WATCH_TIME DESC
LIMIT 10;

-- Which genres have the highest average customer ratings?
SELECT
CT.GENRE,
ROUND(AVG(C.RATING),2) AS AVG_CUSTOMER_RATING,
COUNT(*) AS TOTAL_RECORDS
FROM CONTENT CT
JOIN CUSTOMERS C
ON CT.SHOW_ID=C.SHOW_ID
GROUP BY CT.GENRE
ORDER BY AVG_CUSTOMER_RATING DESC;


-- Which genres have the highest total watch time?
SELECT
    c.genre,
    SUM(cu.watch_time_minutes) AS total_watch_time,
    ROUND(AVG(cu.watch_time_minutes), 2) AS avg_watch_time,
    COUNT(*) AS total_records
FROM content AS c
JOIN customers AS cu
    ON c.show_id = cu.show_id
GROUP BY c.genre
ORDER BY total_watch_time DESC;

-- Section F — Viewing Behavior and Customer Preferences
-- How does average watch time vary by customer gender?

SELECT
    gender,
    COUNT(*) AS total_records,
    ROUND(AVG(watch_time_minutes), 2) AS avg_watch_time,
    ROUND(AVG(rating), 2) AS avg_customer_rating
FROM customers
GROUP BY gender
ORDER BY avg_watch_time DESC;


-- How does average watch time vary by age group?
SELECT
CASE
WHEN AGE < 18 THEN 'BELWO 18'
WHEN AGE BETWEEN 18 AND 25 THEN '18-25'
WHEN AGE BETWEEN 26 AND 35 THEN '26-35'
WHEN AGE BETWEEN 36 AND 45 THEN '36-45'
WHEN AGE BETWEEN 46 AND 60 THEN '46-60'
ELSE 'ABOVE 60'
END AS AGE_GROUP,
ROUND(AVG(WATCH_TIME_MINUTES),2) AS AVG_WATCH_TIME,
ROUND(AVG(RATING),2) AS AVG_CUSTOMER_RATING
FROM CUSTOMERS
GROUP BY AGE_GROUP
ORDER BY AVG_WATCH_TIME DESC;


-- Which genres have the most titles in each content type?
SELECT
    type,
    genre,
    COUNT(*) AS total_titles
FROM content
GROUP BY type, genre
ORDER BY type, total_titles DESC;

select * from customers;
select * from content;

describe customers;