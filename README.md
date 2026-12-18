# Company Sales Data Analysis — Excel Project

An end-to-end Excel project: a messy company sales dataset (414 orders, Jan–Jun 2026) cleaned step by step, then analysed with formulas, PivotTables, a Target vs Actual report and a one-page dashboard — with every fix and every total verified by counts before moving on.

## Dataset

| File | Rows | Description |
|---|---|---|
| `data/company_sales_raw.csv` | 414 | Raw data as received — duplicates, missing values, mixed date formats, prices stored as text |
| `data/company_sales_cleaned.csv` | 397 | Cleaned data after Steps 0–7 |

**Columns:** Order ID, Order Date, Customer, Region, City, Product, Category, Salesperson, Channel, Quantity, Unit Price, Discount %, Unit Cost

## Workbook structure

| Sheet | What it holds |
|---|---|
| `01_Raw_Data` | The raw data, untouched |
| `02_Cleaned_Data` | The cleaned dataset (397 orders) |
| `03_Sales_Analysis` | Revenue / Profit / Status columns, summary tables and the 7-question Answer Block |
| `04_Pivot_Analysis` | Report sheet — Month, Region and Channel tables with a Month-wise Revenue Trend chart |
| `05_Target_Analysis` | Target vs Actual — Variance, Achievement % and Status per month |
| `06_Dashboard` | One-page dashboard — KPI block, Top Performers, and Month / Region charts |

## Cleaning progress

| Step | Task | Status |
|---|---|---|
| 0 | Copy raw data to a working sheet — never edit the raw data | ✅ Done |
| 1 | Understand the structure (rows, columns, data types) | ✅ Done |
| 2 | Remove duplicates — 14 exact duplicate orders removed (414 → 400) | ✅ Done |
| 3 | Fill missing values (30) — Region from City, Discount % = 0, Unit Price = same product's median | ✅ Done |
| 4 | Unify formats — dates in 3 formats → one format, 12 text prices (₹ / commas) → real numbers, Discount % verified | ✅ Done |
| 5 | Clean text — 36 cells fixed: case/space variants in City (10), Product (10, incl. 2 wrong spellings), Salesperson (9), Customer (7 hidden trailing spaces, proved with LEN) | ✅ Done |
| 6 | Fix wrong values — 4 negative quantities fixed with ABS (−3/−3/−2/−3 → 3/3/2/3) and 3 zero-quantity rows removed (400 → 397 orders) | ✅ Done |
| 7 | Final check — totals reconciled against the raw data (Quantity 2,729 · Unit Price ₹75,43,183 · Unit Cost ₹57,57,646 — every difference explained by a documented fix; COUNTBLANK = 0 across all 397 × 13 cells) | ✅ Done |

## Key results (Jan–Jun 2026)

| Metric | Value |
|---|---|
| Total Revenue | ₹5,24,39,865.20 |
| Total Profit | ₹89,54,729.20 |
| Total Orders | 397 |
| Average Order Value | ₹1,32,090.34 |
| Profit Margin | 17.1% |
| Total Discount Given | ₹41,81,208.80 |

## The 7 business questions — answered

| # | Question | Answer |
|---|---|---|
| 1 | Highest-revenue product? | **Laptop Pro 14** — ₹2,11,80,537.66 (≈ 40% of all revenue) |
| 2 | Best region? | **North** — ₹1,45,98,797.89 (East leads on Profit: ₹24,80,612.01) |
| 3 | Best salesperson? | **Rahul Verma** — ₹1,45,98,797.89 |
| 4 | Best month? | **June** — ₹1,21,33,378.57 (weakest: February — ₹58,29,154.60) |
| 5 | Highest-profit product? | **Laptop Pro 14** — ₹34,62,411.66 |
| 6 | Total discount given? | **₹41,81,208.80** (SUMPRODUCT) |
| 7 | Best channel? | **Distributor** — ₹1,79,67,718.49 (Online a close second) |

Only 2 of 397 orders made a loss — both carried the maximum 20% discount.

## Target vs Actual

Half-year target ₹5,30,00,000 vs actual ₹5,24,39,865.20 — **98.9% achieved**, short by just ₹5,60,134.80. January, March and June beat their targets; February, April and May missed.

## Key formulas & tools used

`SUMIF` / `SUMIFS` / `COUNTIFS` / `AVERAGEIFS` · `SUMPRODUCT` · `VLOOKUP` · `INDEX` + `MATCH` · `XLOOKUP` · `IF` / `IFERROR` · `MONTH` · `COUNTA` · `COUNT` / `COUNTBLANK` / `COUNTIF` · `SUBSTITUTE` · `VALUE` · `DATEVALUE` · `ISNUMBER` · `TRIM` · `PROPER` · `LEN` · `ABS` · PivotTables · PivotCharts · Slicers · Line & Column charts · Advanced Filter — always with a helper column + Paste Special (Values), and a re-count after every step to verify the fix.

## Status

✅ **Project complete** — data cleaning, sales analysis, pivot reports, target analysis and dashboard, all built and verified in a spreadsheet (GenOffice Sheets).

## Part of my learning journey

This project is part of my **Data Analytics with GenAI Lab** — a step-by-step roadmap: Excel → SQL → Power BI → Python/Pandas → Statistics → Finance & Business Analytics → GenAI for Analytics.

## Author

**Saurabh Khode** — B.Com graduate, aspiring GenAI Engineer, learning Data Analytics with GenAI (Finance & Business Analytics focus).
Founder — **INDUVYAKAT** (Data • AI • Robots)

- LinkedIn: https://www.linkedin.com/in/saurabh-khode-52bbb7401/
- Email: saurabhkhodevai543@gmail.com

## Project 2 — the same 7 questions in SQL

The 7 business questions above were answered again in SQL (SQLite) on the cleaned
397 orders, and every answer matched the Excel results exactly.
Queries with answers: [`sql/project2_business_questions.sql`](sql/project2_business_questions.sql)

SQL skills used in this phase: filtering, GROUP BY/HAVING, CASE WHEN, INNER/LEFT/multi-table
JOINs, subqueries, CTEs, window functions (RANK, ROW_NUMBER, running total, LAG growth %),
date functions, and data cleaning with UPDATE/TRIM/UPPER.

## Project 3 — Power BI dashboard

The same cleaned 397 orders, loaded into Power BI Desktop: Power Query cleaning
(Applied Steps, custom Revenue column), a many-to-one relationship to a region
managers table, and DAX measures — Total Revenue (SUMX), Total Profit,
Average Order Value, Profit Margin % (17.08%), North Revenue (CALCULATE),
Target Achievement % (97.11%) and June Revenue (CALCULATE + FILTER + MONTH).
Every number matches the Excel and SQL results exactly.

![Company Sales Dashboard](powerbi/company_sales_dashboard.png)
