# Notebooks (PySpark / Fabric)

| Notebook | Purpose |
|---|---|
| `00_generate_sample_holdings.py` | Seeded synthetic holdings for the 15 clients |
| `00_generate_sample_transactions.py` | Seeded synthetic 2-year transaction history |
| `01_ingest_raw_to_delta.py` | Read CSVs from `Files/raw/` → Delta tables in `Tables/` |
| `02_refresh_market_history.py` | Pull daily OHLCV from Yahoo Finance / Alpha Vantage |
| `03_enrich_security_master.py` | Add LEIs (GLEIF) and ESG scores |

Run inside the `Investment Advisor` Fabric workspace, attached to `InvestmentAdvisorLH`.
