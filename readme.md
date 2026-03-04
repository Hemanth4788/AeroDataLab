# Airline Operations & Passenger Analytics System

End-to-end data analytics project simulating real airline analytics (IndiGo / Emirates / Delta style) using **Excel, SQL, Power Query, Power BI, DAX**, and optional **Generative AI**.

## Project Structure

- `datasets/`: Synthetic CSV datasets for airlines, airports, flights, passengers, bookings, and flight performance.
- `sql_queries/`: SQL scripts for schema creation, bulk loading from CSV, and analysis queries.
- `dax_measures.txt`: DAX measures used in the Power BI model.
- `project_report.md`: Detailed write-up of problem, methodology, KPIs, and insights.
- `powerbi_dashboard.pbix`: Your Power BI report file (to be created in Desktop).
- `dashboard_images/`: Exported PNGs of the Power BI pages (overview, route analytics, delay analytics, revenue analytics).
- `index.html`: Portfolio website for this project.

## How to Use

1. Import the CSV files in `datasets/` into a SQL database (optional, for practicing SQL).
2. Run `sql_queries/01_schema_creation.sql`, then load data from CSV using `02_data_load_from_csv.sql` or your database's import tools.
3. Open Power BI Desktop:
   - Get Data → Text/CSV (for each dataset) *or* Get Data → SQL Server (from your database).
   - Create relationships according to the star schema described in `project_report.md`.
   - Paste DAX from `dax_measures.txt` into a measures table.
4. Build four report pages:
   - Airline Overview
   - Route Analytics
   - Delay Analytics
   - Revenue Analytics
5. Export page screenshots into `dashboard_images/` and optionally host `index.html` as a live portfolio site (GitHub Pages, Netlify, etc.).

## Skills Demonstrated

- **Advanced Excel**: Cleaning, derived columns, SUMIFS-based monthly KPIs.
- **SQL**: Schema design, joins, aggregations, KPI computation.
- **Power Query**: Data ingestion, transformations, delay categorization.
- **Power BI & DAX**: Star schema modeling, KPI measures, interactive dashboards.
- **Business Analytics**: Interpreting airline KPIs and delivering actionable insights.

