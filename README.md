# NYC Airbnb Data Analysis – End-to-End Project

## Project Overview
This project analyzes Airbnb listings across New York City to understand pricing patterns, room types, host distribution, neighbourhood trends and listing availability using Python, MySQL and Power BI.

## Project Objectives
- Analyze Airbnb listing distribution across five boroughs.
- Compare average prices across locations and room types.
- Identify the top 10 neighbourhoods by listing count.
- Analyze listing availability and customer reviews.
- Develop an interactive Power BI dashboard.

## Tools and Technologies
- Python
- Pandas and NumPy
- Jupyter Notebook
- MySQL Workbench
- Power BI
- Power Query
- DAX

## Dataset Information
- Source: [Inside Airbnb](https://insideairbnb.com/get-the-data/)
- Data License: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)
- Location: New York City, USA
- Original records: 29,918
- Cleaned records: 25,440
- Original columns: 19
- Final columns: 21
- Data cleaned and transformed using Python and Pandas.

## Project Workflow

### 1. Data Cleaning Using Python
- Handled missing values.
- Checked duplicate records.
- Corrected data types.
- Removed price outliers using the IQR method.
- Created price and host categories.
- Exported the cleaned dataset into CSV format.

### 2. Data Analysis Using MySQL
- Created a database and imported the cleaned dataset.
- Validated listing IDs and record counts.
- Used SQL queries to analyze listing distribution, pricing, reviews and availability.

### 3. Data Visualization Using Power BI
- Connected Power BI to MySQL.
- Created DAX measures and KPI cards.
- Developed six analytical charts.
- Added three interactive slicers.
- Implemented a Reset Filters button.

## Key Performance Indicators

| Metric | Value |
|---|---:|
| Total Listings | 25,440 |
| Total Hosts | 14,763 |
| Average Price | $167.66 |
| Total Reviews | 817,853 |
| Average Availability | 177 days |

## Key Business Insights
- Manhattan has the highest number of listings, with 10,338 properties.
- Manhattan has the highest average listing price of $183.60 among the five boroughs.
- Entire homes and apartments represent 54.5% of listings.
- Hotel rooms have the highest average price of $240.29.
- Bedford-Stuyvesant has the highest neighbourhood listing count, with 1,879 listings.
- Staten Island has the highest average availability of 262 days.

## Dashboard Preview

![NYC Airbnb Dashboard](NYC_Airbnb_Dashboard.png)

## Limitations
Missing prices were filled using the median, and extreme price outliers were removed. Therefore, pricing results represent the cleaned dataset rather than the complete original market. Availability does not directly represent occupancy.

## Conclusion
This project demonstrates an end-to-end data analytics workflow, including data cleaning, database management, SQL analysis, data visualization and business insight generation. The interactive dashboard helps users explore Airbnb listing patterns across New York City.
