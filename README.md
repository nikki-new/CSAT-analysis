# CSAT-analysis

Analyzed **2,000 customer support tickets** to identify what drives CSAT, SLA breaches, repeat contacts, resolution delays, and refund losses (`₹`).

## Tools Used
* **Excel (`csat excel.xlsx`):** Data cleaning, status columns, and report sheet.
* **SQL (`CSAT analysis.sql`):** Aggregations for agent experience, SLA breaches, 7-day repeat contacts, and refund losses.
* **Python (`csat_analysis (1).py`):** Feature engineering, charts, and hypothesis testing (`Mann-Whitney U` and `Chi-Square`).

## Key Findings
* **Refund Loss (`₹9,23,355.88` total):** Highest losses come from **Refund** (`₹2,68,654.97`), **Payment Failure** (`₹2,44,323.19`), and **Damaged Product** (`₹1,99,749.50`).
* **Reopened Tickets (`p = 0.0008`):** Reopened tickets have a higher median resolution time (`12.2 hrs`) than normal tickets (`11.2 hrs`).
* **Priority vs. SLA Breaches (`p < 0.0001`):** **Urgent** (`92.37%`) and **High** (`71.28%`) tickets breach SLA much more often than **Medium** (`8.02%`) and **Low** (`0.00%`) tickets.

