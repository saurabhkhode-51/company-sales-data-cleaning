# Company Sales Data Cleaning — Excel Project

A hands-on data cleaning project: a messy company sales dataset (414 orders, Jan–Jun 2026) cleaned step by step in a spreadsheet, with every fix verified by counts before moving on.

## Dataset

| File | Rows | Description |
|---|---|---|
| `data/company_sales_raw.csv` | 414 | Raw data as received — duplicates, missing values, mixed date formats, prices stored as text |
| `data/company_sales_cleaned.csv` | 397 | Cleaned data after Steps 0–6 (updated as the project progresses) |

**Columns:** Order ID, Order Date, Customer, Region, City, Product, Category, Salesperson, Channel, Quantity, Unit Price, Discount %, Unit Cost

## Cleaning progress

| Step | Task | Status |
|---|---|---|
| 0 | Copy raw data to a working sheet — never edit the raw data | ✅ Done |
| 1 | Understand the structure (rows, columns, data types) | ✅ Done |
| 2 | Remove duplicates — 14 exact duplicate orders removed (414 → 400) | ✅ Done |
| 3 | Fill missing values (30) — Region from City, Discount % = 0, Unit Price = same product's median | ✅ Done |
| 4 | Unify formats — dates in 3 formats → one format, 12 text prices (₹ / commas) → real numbers, Discount % verified | ✅ Done |
| 5 | Clean text — 36 cells fixed: case/space variants in City (10), Product (10, incl. 2 wrong spellings), Salesperson (9), Customer (7 hidden trailing spaces, proved with LEN) | ✅ Done |
| 6 | Fix wrong values — 4 negative quantities fixed with ABS (−3/−3/−2/−3 → 3/3/2/3) and 3 zero-quantity rows removed with Advanced Filter (400 → 397 orders) | ✅ Done |
| 7 | Final check — totals reconciled against the raw data (Quantity 2,729 · Unit Price ₹75,43,183 · Unit Cost ₹57,57,646 — every difference explained by a documented fix; COUNTBLANK = 0 across all 397 × 13 cells) | ✅ Done |

## Key formulas used

`VLOOKUP` · `IF` (incl. nested IF) · `COUNT` / `COUNTBLANK` / `COUNTIF` · `SUBSTITUTE` · `VALUE` · `DATEVALUE` · `ISNUMBER` · `TRIM` · `PROPER` · `LEN` · `ABS` · Advanced Filter — always with a helper column + Paste Special (Values), and a re-count after every step to verify the fix.

## What comes next

After cleaning: a Sales Analysis sheet answering 7 business questions (top product by revenue, best region, best salesperson, best month, most profitable product, total discount given, best channel), then Pivot analysis and a dashboard.

## Part of my learning journey

This project is part of my **Data Analytics with GenAI Lab** — a step-by-step roadmap: Excel → SQL → Power BI → Python/Pandas → Statistics → Finance & Business Analytics → GenAI for Analytics.

## Author

**Saurabh Khode** — B.Com graduate, aspiring GenAI Engineer, learning Data Analytics with GenAI (Finance & Business Analytics focus).
Founder — **INDUVYAKAT** (Data • AI • Robots)

- LinkedIn: https://www.linkedin.com/in/saurabh-khode-52bbb7401/
- Email: saurabhkhodevai543@gmail.com
