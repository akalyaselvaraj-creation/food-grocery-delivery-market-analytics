# Online Food & Grocery Delivery Market Analytics (GoMart Case Study)

A 7-day competitor analytics project completed during a Data Analytics internship (July 2026). The team benchmarked five major Indian delivery platforms and recommended a launch strategy for **GoMart**, a hypothetical food and grocery delivery platform aimed at Tier 2/3 cities.

**Platforms analysed:** Swiggy, Zomato, Blinkit, Zepto, BigBasket
**Tools:** Excel, SQL (SQLite / MySQL syntax), Python (pandas, VADER, TextBlob), Power BI

## My Role

This was a **team project of five interns**, with each member assigned one platform. I was the primary analyst for **Swiggy** and authored the SQL analysis and the Python sentiment analysis scripts in this repository.

## Business Question

Where can a new entrant like GoMart compete against established players in Tier 2/3 cities, and with what pricing and service strategy?

## What Was Analysed

| # | Analysis | Tool |
|---|----------|------|
| 1 | Market share and position of each platform | Excel |
| 2 | Effective cost per order (platform fee, subscription breakeven) | Excel, SQL |
| 3 | App ratings (Play Store and App Store) | Excel |
| 4 | Promised vs actual delivery time, on-time % | Excel, SQL |
| 5 | Discount strategy comparison | Excel |
| 6 | Customer review sentiment (VADER + TextBlob) | Python |
| 7 | Product range / SKU depth | Excel |
| 8 | Growth and dark-store footprint | Excel |
| 9 | Interactive dashboard (3 pages, slicers for platform, segment, city tier, service type) | Power BI |
| 10 | SWOT per platform and market-gap summary | Excel / Slides |

## Dashboard Preview

![Market Overview](dashboard/screenshots/Market_Overview.png)
![Pricing and Delivery](dashboard/screenshots/Pricing_and_Delivery.png)
![GoMart Strategy](dashboard/screenshots/GoMart_Strategy.png)

## Key Findings

- **Fees:** Platform fees ranged from about ₹3 (BigBasket) to about ₹17.58 (Swiggy Food), so there is room for a low-fee entrant.
- **Customer complaints:** Late delivery, missing items and refunds were the most common themes across platforms.
- **Expansion gap:** In the data collected, Zepto was metro-focused and Blinkit's presence in smaller cities was limited, which suggests an opening in Tier 2/3 cities.
- **Recommendation:** Launch grocery-first in selected Tier 2/3 cities with a low flat fee, a fast refund process and regional-language support.

> **Data note:** Market share, order volumes and some cost figures are indicative values gathered from public sources (company websites, app stores, Google Trends, news articles). Collection details are in `data/GoMart_Source_Log.xlsx`.

## Sentiment Analysis (Python)

Reviews were scored with two lexicon-based tools, VADER and TextBlob, and combined into a single sentiment label. The review set is a **small sample (about 20 reviews per platform)**, so the percentages are indicative, not statistically conclusive. A larger scraped dataset would be the natural next step. Output: `python/GoMart_Sentiment_Results.csv`, plus word clouds in `charts/wordcloud/`.

## Repository Structure

```
├── README.md
├── data/
│   ├── raw/                      # Platform-wise raw data (swiggy, zomato, zepto, bigbasket)
│   ├── cleaned/                  # Cleaned competitor analytics workbook
│   ├── GoMart_Competitor_Analytics.xlsx
│   └── GoMart_Source_Log.xlsx
├── sql/                          # Queries (.sql), Colab/SQLite version (.py), notebook
├── python/                       # Sentiment analysis script, notebook, results CSV
├── dashboard/                    # Power BI file + screenshots
└── charts/                       # Excel charts, word clouds, SQL and sentiment outputs
```

## How to Run

1. Install dependencies: `pip install pandas numpy textblob vaderSentiment`
2. Sentiment analysis: run `python/GoMart_Sentiment_Analysis.py` or open the notebook in Google Colab.
3. SQL: run `sql/GoMart_SQL_Analysis_Colab.py` (SQLite) or `sql/GoMart_Analytics_Queries.sql` (MySQL).
4. Dashboard: open `dashboard/GoMart_Dashboard_powerbi.pbix` in Power BI Desktop.

## What I Learned

- Cleaning and structuring data collected from multiple public sources
- Writing SQL queries for competitive benchmarking
- Basic NLP with lexicon-based sentiment analysis
- Turning analysis into business recommendations and a dashboard
- Working in a team with a shared dataset and split responsibilities

## Author

**Akalya Selvaraj**, M.Sc. Data Science, Periyar Maniammai University, Thanjavur
LinkedIn: linkedin.com/in/akalyaselvaraj366044
