# 02 — Data Setup in Microsoft Fabric

## Goal
Stand up a Fabric **Lakehouse** named `InvestmentAdvisorLH` containing 7 tables that power the Investment Advisor demo.

## Tables (entity ↔ purpose)

| Table | Grain | Key columns |
|---|---|---|
| `clients` | one row per client | `client_id` (PK), `name`, `email`, `city`, `risk_profile`, `kyc_status` |
| `portfolios` | one row per portfolio | `portfolio_id` (PK), `client_id` (FK), `name`, `inception_date`, `base_currency` |
| `holdings` | current positions | `holding_id` (PK), `portfolio_id` (FK), `ticker` (FK), `quantity`, `avg_cost`, `as_of_date` |
| `transactions` | trade history | `txn_id` (PK), `portfolio_id` (FK), `ticker` (FK), `type` (BUY/SELL/DIV), `quantity`, `price`, `txn_date` |
| `stocks` | security master | `ticker` (PK), `name`, `sector`, `industry`, `currency`, `exchange` |
| `market_history` | daily OHLCV | `ticker` (FK), `trade_date`, `open`, `high`, `low`, `close`, `volume` |
| `dividends` | dividend events | `ticker` (FK), `ex_date`, `pay_date`, `amount_per_share`, `currency` |

DDL is in [`data/schemas/`](../data/schemas/). Sample CSVs (15 Scranton clients) are in [`data/sample/`](../data/sample/).

## Step-by-step

### 1. Create the workspace & lakehouse
1. In Fabric, create a workspace **`Investment Advisor`** (Premium / F-SKU capacity).
2. Add a **Lakehouse** → `InvestmentAdvisorLH`.

### 2. Land raw CSVs
Upload the files from [`data/sample/`](../data/sample/) to `Files/raw/` in the lakehouse:
- `clients.csv`
- `portfolios.csv`
- `holdings.csv`
- `transactions.csv`
- `stocks.csv`
- `market_history.csv`
- `dividends.csv`

### 3. Convert to Delta tables
Run the notebook [`fabric/notebooks/01_ingest_raw_to_delta.py`](../fabric/notebooks/01_ingest_raw_to_delta.py) which:
- Reads each CSV from `Files/raw/`
- Applies the schemas from `data/schemas/`
- Writes Delta tables under `Tables/`

### 4. (Optional) Refresh from external sources
| Source | Loader |
|---|---|
| Yahoo Finance / Alpha Vantage (real prices for ~25 tickers) | `fabric/notebooks/02_refresh_market_history.py` |
| GLEIF (issuer LEIs) | `fabric/notebooks/03_enrich_security_master.py` |
| SEC EDGAR (fundamentals) | optional |

### 5. Validate
Use the SQL endpoint to run:
```sql
SELECT c.name AS client, COUNT(DISTINCT p.portfolio_id) AS portfolios,
       COUNT(h.holding_id) AS positions
FROM clients c
LEFT JOIN portfolios p ON p.client_id = c.client_id
LEFT JOIN holdings h   ON h.portfolio_id = p.portfolio_id
GROUP BY c.name
ORDER BY c.name;
```
You should see 15 clients (Michael Scott … Ryan Howard) with 1–2 portfolios each.
