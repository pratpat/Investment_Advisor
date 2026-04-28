# Sample Data

Synthetic CSVs to seed the Fabric Lakehouse.

| File | Rows | Notes |
|---|---|---|
| `clients.csv` | 15 | The Office cast |
| `portfolios.csv` | 15 | One portfolio per client (extend to multiple as needed) |
| `stocks.csv` | 25 | Mix of equities, ETFs, bonds across sectors |
| `holdings.csv` | *generate* | Use `fabric/notebooks/00_generate_sample_holdings.py` |
| `transactions.csv` | *generate* | Use `fabric/notebooks/00_generate_sample_transactions.py` |
| `market_history.csv` | *generate* | Pull last 2 years of daily prices from Yahoo Finance for tickers in `stocks.csv` |
| `dividends.csv` | *generate* | Pull dividend history from Yahoo Finance |

> Holdings/transactions/market_history/dividends are generated rather than checked in to keep the repo light. The notebooks under `fabric/notebooks/` produce them deterministically (seeded RNG) so every demo gets the same numbers.
