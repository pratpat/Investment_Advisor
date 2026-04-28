# 03 — Ontology (Semantic Model)

The ontology gives the Data Agent business meaning over the raw Delta tables. It mirrors the relationship diagram:

```
clients ──have──▶ portfolios ──consist of──▶ holdings ──▶ stocks ──contains──▶ dividends
                       │                                       └──has──▶ market_history
                       └──consists of──▶ transactions ──contain──▶ stocks
```

## Entities (logical names)

| Logical entity | Source table | Description |
|---|---|---|
| Client | `clients` | An investor advised by Jack |
| Portfolio | `portfolios` | A managed account belonging to one client |
| Holding | `holdings` | A current position in a portfolio |
| Transaction | `transactions` | A buy / sell / dividend event |
| Stock | `stocks` | A tradable security |
| Market History | `market_history` | Daily price series for a stock |
| Dividend | `dividends` | A dividend payment per stock |

## Relationships

| From | To | Cardinality | Verb |
|---|---|---|---|
| Client | Portfolio | 1 : N | *have* |
| Portfolio | Holding | 1 : N | *consists of* |
| Portfolio | Transaction | 1 : N | *consists of* |
| Transaction | Stock | N : 1 | *contain* |
| Holding | Stock | N : 1 | *references* |
| Stock | Market History | 1 : N | *has* |
| Stock | Dividend | 1 : N | *contains* |

## Calculated Measures (recommended)

| Measure | Definition |
|---|---|
| `Market Value` | `holdings.quantity * latest market_history.close` |
| `Unrealized P&L` | `(latest close − avg_cost) * quantity` |
| `Realized Gain (YTD)` | `Σ (sell_price − avg_cost) * qty` for SELL txns this year |
| `Dividend Income (YTD)` | `Σ dividends.amount_per_share * holdings.quantity` (YTD) |
| `Portfolio Weight %` | `holding Market Value / portfolio total Market Value` |
| `Sector Exposure` | sum of Market Value grouped by `stocks.sector` |

## Build steps in Fabric
1. Open the **SQL Endpoint** of `InvestmentAdvisorLH` → **Model view**.
2. Confirm the auto-detected relationships; add any missing ones using the table above.
3. Mark date columns as **Date** (`trade_date`, `txn_date`, `ex_date`).
4. Create the measures above (Power BI / DAX or via the semantic model editor).
5. Add **synonyms** so the Data Agent understands business language:
   - Client → "investor", "customer", "account holder"
   - Portfolio → "account", "book"
   - Holding → "position"
   - Transaction → "trade", "order", "execution"
6. Save / publish the semantic model as **`InvestmentAdvisorOntology`**.

A starter JSON description is in [`ontology/investment_advisor.ontology.json`](../ontology/investment_advisor.ontology.json).
