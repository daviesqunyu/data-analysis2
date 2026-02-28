# DV Tech – Data-Informed Dashboard Project

A simple analytics project for **DV Tech**, a **Kenyan company** selling **hardware and software**. The project follows the STAR format: an automated dashboard to support data-informed decisions using SQL and a web dashboard.

## Situation

A Kenyan hardware and software business is facing challenges to scale in a dynamically changing market and lacks actionable insights.

## Task

To provide an automated dashboard that helps in making data-informed decisions.

## Action

- **SQL**: Analysis scripts for revenue growth, year-over-year (YOY) trends, and region-wise sales performance.
- **Dashboard**: A web-based dashboard that visualizes the same metrics (revenue growth, YOY trends, region-wise sales). All figures in **Kenyan Shillings (KES)**.

## Result

The dashboard provides actionable insights that would lead to a potential revenue increase of **7%** in the next quarter.

---

## Project structure

```
Data analisis projecct 2/
├── README.md
├── sql/
│   ├── schema.sql              # Tables: regions, products, sales
│   ├── queries_revenue_growth.sql
│   ├── queries_yoy_trends.sql
│   └── queries_region_sales.sql
├── data/
│   ├── regions.csv             # Kenyan regions (Nairobi, Mombasa & Coast, etc.)
│   ├── products.csv            # Hardware & software products
│   └── sales_sample.csv        # Sample sales in KES
└── dashboard/
    ├── index.html              # Main dashboard page
    └── data.js                 # Sample data for charts (KES)
```

## Kenyan context

- **Regions**: Nairobi, Mombasa & Coast, Kisumu & Western, Nakuru & Rift Valley, Central & Eastern.
- **Products**: Mix of hardware (laptops, desktops, servers, monitors, printers, POS) and software (POS, accounting, antivirus, cloud backup, licences).
- **Currency**: All revenue and prices in **KES** (Kenyan Shillings).

## How to run the dashboard

1. Open the dashboard in a browser:
   - Double-click `dashboard/index.html`, or  
   - From the project folder run: `start dashboard\index.html` (Windows) or `open dashboard/index.html` (Mac).

2. No server or install is required; the dashboard uses sample data from `data.js` and shows amounts in KES.

## Using the SQL scripts

- **Database**: Use MySQL, MariaDB, or adapt the scripts to your SQL dialect.
- **Schema**: Run `sql/schema.sql` to create `regions`, `products`, and `sales` tables.
- **Data**: Import the CSV files in `data/` into those tables (or use your ETL/Power BI/DB tools).
- **Queries**: Run the query files to get revenue by month, YOY comparison, and revenue by Kenyan region.

## Connecting to Power BI

1. Connect to your database (or to the CSV files as a data source).
2. Build measures for revenue (KES), YOY growth, and region-wise metrics.
3. Create reports with line/bar charts for revenue growth, YOY comparison, and region performance.

---

**DV Tech** · Kenyan company · Hardware & Software · Data-informed decisions · Nairobi, Kenya
