Retail Sales and Profitability Analysis

Project Overview

This project explores retail sales and profitability using Excel, SQL Server Management Studio (SSMS), and Power BI. The goal was to identify business performance trends, understand which products and categories generate profit or losses, examine discount patterns, and compare regional performance.

The analysis covers 10,194 records from January 2023 to December 2026.

Tools Used

Excel — data review and initial analysis

SQL Server / SSMS — querying, aggregating, and validating data

Power BI — interactive dashboard development and visualisation

Business Questions

What are the overall sales, profit, and profit margin?

Which product categories and subcategories are most and least profitable?

How are discount levels associated with profitability?

How does performance change over time?

Which regions and states generate the most profit or losses?

What areas should management investigate to improve profitability?

Dashboard Screenshots

1. Executive Overview

![Executive Overview](images/Executive-Overview.png)

2. Product and Discount Analysis

![Product and Discount Analysis](images/Product-Discount-Analysis.png)

3. Regional Analysis

![Regional Analysis](images/Regional-Analysis.png)

Key Findings

Total sales: $2,326,534.35

Total profit: $292,296.81

Overall profit margin: 12.56%

Category Performance

Technology generated $146,543.38 in profit, with a 17.45% profit margin.

Office Supplies generated $126,023.44 in profit, with a 17.22% margin.

Furniture generated $19,730.00 in profit, with a much lower margin of 2.61%.

Areas of Concern

The Tables subcategory recorded a loss of $17,753.21. Bookcases and Supplies also recorded negative profits.

Higher discount levels were associated with negative profitability in several discount bands. This is an observed relationship, not proof that discounts alone caused the losses.

Regional Performance

Among US regions, the West generated the highest profit at $108,418.45, while the Central region generated $39,706.36.

Performance Over Time

2026 recorded the highest annual sales and profit in the dataset. This finding describes the period analysed and should not be interpreted as a forecast.

Recommendations

Investigate the causes of losses in Tables, Bookcases, and other underperforming subcategories.

Review heavily discounted transactions and assess whether discounting supports profitable sales.

Investigate the low profit margin in Furniture.

Monitor sales, profit, and margin together rather than relying on sales growth alone.

Compare performance across regions, products, and time periods to identify opportunities for improvement.

Methodology and Limitations

The workflow involved reviewing the data, analysing it in Excel and SQL Server, building Power BI measures and visuals, and cross-checking key results across the tools.

The source dataset does not clearly specify the currency, so the dollar symbol reflects the dataset's displayed format. The analysis identifies patterns and associations but does not establish causation. Detailed operating costs and additional business context were not available.

Project Files

The repository contains the project report, Excel workbook, SQL queries, Power BI dashboard file, and dashboard screenshots.

Conclusion

This project demonstrates an end-to-end data analysis workflow, from data exploration and SQL querying to interactive dashboard development and communicating business insights through recommendations.
