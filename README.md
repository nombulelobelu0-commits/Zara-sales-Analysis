# Zara-Sales-Analysis
End-to-end data analytics project using SQL, Excel, and Power BI to analyse Zara sales performance.

## Zara Sales Analysis ##

## Objective

The purpose of this project is to analyse Zara's sales data collected on 19 February 2024. The dashboard explores how product placement, pricing, promotions, seasonality, and product categories relate to sales performance. The goal is to identify patterns in the data and provide insights that can support business decision-making.

## Tools Used

- **SQL (MySQL Workbench)** – cleaned and prepared the data.
- **Microsoft Excel** – created pivot tables, performed calculations, built a dashboard, and analysed the data.
- **Power BI** – built an interactive dashboard to present the findings.


## Data Preparation (SQL)
The original dataset was copied into a new table (zara2) so that the data could be cleaned without changing the raw data.

**The following steps were completed:**
Created a working copy of the original dataset.
Removed columns that were not needed for the analysis (url, sku, and description).
Checked the dataset for duplicate records using a window function.
Reviewed categorical columns to make sure values were consistent.
Created a Price Range  column to group products into Cheap, Medium, and Expensive categories.
Created a Sales Category column to classify products as High, Medium, or Low sales.

## SQL Analysis
After cleaning the data, a new table (zara3) was used to create SQL views that Power BI could connect to.

Using SQL views meant most of the calculations were completed before the data was imported into Power BI. This kept the dashboard simple and reduced the amount of DAX required.

**Example of analysis performed**
-Sales volume by product position
-Sales volume by section
-Sales volume by promotion status
-Sales volume by seasonality
-Sales volume by price range
-price by product terms and price range
-Revenue by term
-Total revenue
-Total price
-Total sales
-Total products

## Excel Analysis ##
Excel was used alongside SQL to explore the data and compare the results.

The analysis included:

Converting the Price column into a numeric format.
Creating a Price Range, sales category using an IFS formula.
Building Pivot Tables to summarise sales by product position, promotion, seasonality, section, and price range.
Calculating revenue for each product using Sales Volume × Clean Price.
Creating an Insights worksheet to record the main findings.
Designing an Excel dashboard with charts and KPI cards.

## Power BI Dashboard ##
The Power BI dashboard connects directly to the SQL views and includes:

KPI cards for Total Products, Total Sales Volume, Total Price, and Revenue
Sales by Product Position
Sales by Promotion
Sales by Seasonality
Sales by Price Range
Sales by Section
Price by Product Type and Price Range
terms by Revenue

## Key Findings ##
*Product Position*:
Products displayed in the aisle recorded the highest sales volume, followed by end-cap displays. Products placed at the front of the store had the lowest sales volume, suggesting that items positioned inside the store received more customer attention.

*Section*:
The Men's section recorded much higher sales than the Women's section. Based on this dataset, men's products accounted for most of the total sales volume.

*Price Range*:
Lower-priced products accounted for the largest share of sales, while expensive products made up only a small portion. This suggests that customers purchased more affordable products more frequently.

*Seasonality*:
Sales of seasonal and non-seasonal products were very similar. Seasonal products sold slightly more units, but demand remained fairly consistent across both groups.

*Product Performance*:
Jackets generated the highest revenue and also recorded the largest sales volume. Jeans had the lowest sales volume of all product categories.

*Promotions*:
Products sold without promotions recorded slightly higher sales than promoted products. This suggests that promotions were not the main factor influencing purchasing behaviour in this dataset.

*Terms(product type)*:
Jackets generated the highest revenue of all product types, with medium-priced jackets contributing the largest share. Sweaters, T-shirts, and shoes recorded lower revenue, while jeans generated the least. This suggests that jackets were the store's strongest-performing product category, particularly within the medium price range.

## Conclusion ##:
Product placement and pricing appear to have the greatest influence on sales performance, while promotions and seasonality have a relatively smaller impact. Lower-priced products consistently recorded the highest sales volumes, and products displayed in aisle locations outperformed those placed elsewhere in the store. The Men's section accounted for the majority of sales, while jackets emerged as the highest revenue-generating product category. Overall, the findings suggest that focusing on affordable products, strategic product placement, and high-performing product categories can help maximise sales and support more informed merchandising decisions.

**Repository Contents**
ZARA_SALES_DATA_CLEANING.sql – SQL scripts used for data cleaning
ZARA_PORTFOLIO.sql – SQL queries and views created for analysis
N_BELU_ZARA_SALE_PORTFOLIO.xlsx – Excel workbook containing pivot tables, calculations, and dashboard
ZARA_PORTFOLIO.pbix – Interactive Power BI dashboard

## 👤 Author

**Nombulelo Belu**
BCom Economic Science with Econometrics Graduate

Aspiring Data Analyst

### Technical Skills
- SQL
- Power BI
- Excel
- Data Cleaning
- Data Visualisation
