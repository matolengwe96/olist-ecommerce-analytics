# Data Directory

Dataset: Olist Brazilian E-commerce Public Dataset.

## Folder Purpose

- `raw/`: source CSV files used for initial PostgreSQL loads
- `processed/`: optional derived exports
- `archive/`: optional compressed backups

## Raw Files Expected in `data/raw/`

- `olist_orders_dataset.csv`
- `olist_order_items_dataset.csv`
- `olist_order_payments_dataset.csv`
- `olist_order_reviews_dataset.csv`
- `olist_customers_dataset.csv`
- `olist_products_dataset.csv`
- `olist_sellers_dataset.csv`
- `olist_geolocation_dataset.csv`
- `product_category_name_translation.csv`

## Notes

- Raw CSV files are intentionally excluded from version control.
- Do not alter original source files; treat `raw/` as immutable input.
