# Olist E-commerce Analytics Dashboard

## Project Overview

This project analyzes e-commerce performance using the Olist Brazilian E-commerce Public Dataset.
The analytics pipeline was built in PostgreSQL, validated in pgAdmin, and visualized in Tableau for stakeholder-friendly reporting.

## Business Objective

Build a reliable analytics workflow that transforms raw transactional data into a clean analytical model and dashboard for monitoring revenue, orders, and geographic sales performance.

## Tools Used

- PostgreSQL
- pgAdmin
- Tableau
- GitHub
- VS Code

## Dataset

- Source: Olist Brazilian E-commerce Public Dataset
- Database: `olist_analytics`
- Schemas: `raw`, `staging`, `marts`, `analytics`

## Data Pipeline

1. Load source CSV files into `raw` schema tables.
2. Transform and standardize records into `staging` schema.
3. Build analytical marts in `marts` schema.
4. Publish dashboard-ready outputs from `marts.fact_order_master`.

## Data Model

- Final fact table: `marts.fact_order_master`

### Confirmed Row Counts

| Table                     | Row Count |
| ------------------------- | --------: |
| `staging.orders`          |    99,441 |
| `staging.order_items`     |   112,650 |
| `staging.order_payments`  |   103,886 |
| `staging.order_reviews`   |    99,224 |
| `staging.customers`       |    99,441 |
| `staging.products`        |    32,951 |
| `staging.sellers`         |     3,095 |
| `staging.geolocation`     | 1,000,163 |
| `marts.fact_order_master` |    99,441 |

### ERD Placeholder

![ERD Placeholder](docs/erd.png)

## Dashboard Features

- KPI cards (Total Revenue, Total Orders, Average Order Value)
- Revenue trend over time
- Top states by revenue
- Brazil sales map
- Interactive filters and clickable visuals

### Dashboard Screenshot Placeholder

![Dashboard Placeholder](docs/dashboard_screenshot.png)

## Key Insights

- Revenue is concentrated in Sao Paulo, Rio de Janeiro, and Minas Gerais.
- Confirmed KPI values:
  - Total Revenue: `R16.01M`
  - Total Orders: `99,441`
  - Average Order Value: implemented in Tableau

## Repository Structure

```text
.
|-- README.md
|-- .gitignore
|-- data/
|   |-- README.md
|   |-- raw/
|   |-- processed/
|   `-- archive/
|-- docs/
|   |-- insights.md
|   |-- dashboard_notes.md
|   |-- erd_dbdiagram.txt
|   `-- erd_layout_guide.md
|-- sql/
|   |-- 01_schema/
|   |-- 02_raw_load/
|   |-- 03_staging/
|   |-- 04_marts/
|   |-- 05_quality_checks/
|   |-- 06_analysis/
|   `-- README.md
`-- Tableau/
```

## Environment Setup

1. Create and activate a Python virtual environment.
2. Install dependencies:
   - `pip install -r requirements.txt`
3. Start Jupyter:
   - `jupyter notebook`
4. Open notebooks in `notebooks/` and select your Python kernel.

## How to Reproduce

1. Create PostgreSQL database: `olist_analytics`.
2. Run scripts in sequence:
   - `sql/01_schema`
   - `sql/02_raw_load`
   - `sql/03_staging`
   - `sql/04_marts`
   - `sql/05_quality_checks`
   - `sql/06_analysis`
3. Open Tableau workbook in `Tableau/` and connect to `olist_analytics`.
4. Validate dashboard KPIs:
   - Total Revenue: `R16.01M`
   - Total Orders: `99,441`

## Publishing Checklist

- Add final dashboard image to `docs/dashboard_screenshot.png`.
- Add ERD image export to `docs/erd.png`.
- Verify README image and path links.
- Commit and push to GitHub.
