# SQL Directory Notes

Current folder split is well organized and should be kept as-is:

- `01_schema`
- `02_raw_load`
- `03_staging`
- `04_marts`
- `05_quality_checks`
- `06_analysis`

Use the following short header comment block in SQL files for consistency:

```sql
/*
Purpose: <short purpose>
Inputs: <source tables or files>
Outputs: <target tables or views>
Notes: <assumptions, filters, grain>
*/
```

Folder-level guidance:

## 01_schema

```sql
/* Purpose: Create schemas and base database objects. */
```

## 02_raw_load

```sql
/* Purpose: Create and load raw tables from source CSV files. */
```

## 03_staging

```sql
/* Purpose: Clean and standardize raw tables into staging models. */
```

## 04_marts

```sql
/* Purpose: Build analytics-ready marts and fact tables. */
```

## 05_quality_checks

```sql
/* Purpose: Validate row counts, nulls, keys, and business logic checks. */
```

## 06_analysis

```sql
/* Purpose: Query marts for EDA and dashboard-serving analysis. */
```
