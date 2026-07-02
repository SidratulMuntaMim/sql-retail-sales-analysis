# 🛍️ Retail Sales Analysis (SQL)

A SQL project analyzing 6 months of retail sales data to uncover revenue trends, top-performing products, and customer behavior.

## 📂 Dataset

`retail_sales.csv` — 150 orders from Jan 2025 to Jun 2025, with columns:

| Column | Description |
|---|---|
| order_id | Unique order identifier |
| order_date | Date of order |
| customer_name | Customer name |
| product | Product purchased |
| category | Product category |
| quantity | Units purchased |
| unit_price | Price per unit ($) |
| region | Sales region (North/South/East/West) |

## 🎯 Objective

Answer key business questions using SQL:
- What's our total revenue and average order value?
- Which products and categories drive the most revenue?
- How do sales differ by region and over time?
- Who are our top customers?

## 🛠️ Tools Used
- SQL (SQLite syntax, portable to MySQL/PostgreSQL with minor tweaks)
- `schema.sql` — table structure
- `queries.sql` — all analysis queries

## 📊 Key Findings

**Overall performance**
- Total revenue: **$12,726.14** across **150 orders**
- Average order value: **$84.84**

**Top 5 products by revenue**
| Product | Units Sold | Revenue |
|---|---|---|
| Office Chair | 32 | $2,879.68 |
| Mechanical Keyboard | 58 | $2,639.00 |
| Bluetooth Speaker | 40 | $1,599.60 |
| Desk Lamp | 66 | $1,471.80 |
| Monitor Stand | 39 | $1,092.00 |

**Revenue by category**
| Category | Revenue | % of Total |
|---|---|---|
| Electronics | $6,130.10 | 48.2% |
| Furniture | $4,351.48 | 34.2% |
| Accessories | $1,434.74 | 11.3% |
| Stationery | $809.82 | 6.4% |

> 💡 Electronics and Furniture together make up **82%** of total revenue — the business is heavily reliant on just two categories.

**Revenue by region**
| Region | Orders | Revenue |
|---|---|---|
| East | 40 | $3,699.11 |
| South | 49 | $3,691.40 |
| North | 37 | $3,420.76 |
| West | 24 | $1,914.87 |

> 💡 The West region has the fewest orders and lowest revenue — a potential area for targeted marketing.

**Monthly trend**
| Month | Orders | Revenue |
|---|---|---|
| Jan 2025 | 24 | $1,479.79 |
| Feb 2025 | 25 | $2,010.62 |
| Mar 2025 | 25 | $3,005.56 |
| Apr 2025 | 20 | $1,484.49 |
| May 2025 | 28 | $2,655.21 |
| Jun 2025 | 28 | $2,090.47 |

> 💡 March had the strongest month for revenue despite average order volume — likely driven by higher-value purchases.

## 🧠 SQL Concepts Practiced
- `GROUP BY` and aggregate functions (`SUM`, `AVG`, `COUNT`)
- Subqueries (comparing rows against an average)
- Date functions (`strftime` for monthly trends)
- Calculated fields (revenue = quantity × unit_price)
- `ORDER BY` + `LIMIT` for top-N analysis

## 🚀 How to Run
1. Load `retail_sales.csv` into any SQL database (SQLite, MySQL, PostgreSQL)
2. Run `schema.sql` to create the table
3. Import the CSV data
4. Run queries from `queries.sql`

---
*Part of my data analyst portfolio — see more on my [GitHub profile](https://github.com/SidratulMuntaMim).*
