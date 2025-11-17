Coffee Shop Sales Analytics – SQL + Excel + Power BI

This project explores sales data from a coffee shop chain with more than 149,000 transactions.
I used SQL for cleaning and analysis, Excel for deeper exploration and pivots, and Power BI to build an interactive dashboard.

1. Dataset

The dataset contains 149,117 rows and the following fields:

Transaction_Id

Transaction_Date

Transaction_Time

Transaction_Qty

Store_Id

Store_Location

Product_Id

Unit_Price

Product_Category

Product_Type

Product_Detail

Revenue

Peak_Hour

Revenue and Peak_Hour were added during the cleaning phase.

2. SQL Work

SQL was used for:

fixing data types

handling date and time columns

removing duplicates

adding calculated fields (Revenue, Hour, Peak_Hour)

answering questions like:

hourly revenue

daily revenue trend

top products

top categories

store-wise performance

All cleaned SQL scripts are included in the /sql/ folder.

3. Excel Analysis

After cleaning the data, I imported it into Excel and created analysis sheets using Pivot Tables and charts:

revenue by day of week

top categories

best-selling products

hour-wise performance

store performance

summary insights sheet

The Excel file is included in the /excel/ folder.

4. Power BI Dashboard

I built a dashboard to make the analysis interactive.
Key visuals include:

total revenue card

revenue by date

best-selling products

category performance

hourly sales

store-wise comparison

The Power BI report is included as .pbix and exported .pdf.

5. Tools Used

PostgreSQL

Excel

Power BI Desktop

6. Key Insights (Summary)

The first week of each month showed strong sales

Morning hours contributed the most revenue

Coffee and Tea categories dominated the product mix

Lower Manhattan store generated the highest revenue

A small group of product types drove a large share of sales

7. How to Reproduce

Import the SQL file into PostgreSQL

Run the cleaning and transformation scripts

Export the cleaned table to Excel

Use the Excel file for pivot-based analysis

Load the same Excel file into Power BI

Rebuild or explore the dashboard
