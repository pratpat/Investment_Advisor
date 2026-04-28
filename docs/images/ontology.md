# Investment Advisor Ontology

The semantic model below mirrors the 8 tables loaded into the Fabric Lakehouse `InvestmentAdvisorLH`. Relationships are derived from the actual data contracts in [`data/sample/`](../data/sample/).

```mermaid
erDiagram
    CLIENTS ||--o{ PORTFOLIOS : "have"
    PORTFOLIOS ||--o{ HOLDINGS : "consist of"
    PORTFOLIOS ||--o{ TRANSACTIONS : "consist of"
    PORTFOLIOS ||--o{ DIVIDENDS : "receive"
    STOCKS ||--o{ HOLDINGS : "referenced by"
    STOCKS ||--o{ TRANSACTIONS : "traded in"
    STOCKS ||--o{ MARKET_HISTORY : "has"
    STOCKS ||--o{ DIVIDENDS : "pays"
    BENCHMARKS ||..|| MARKET_HISTORY : "compared to"

    CLIENTS {
        int client_id PK
        string name
        int age
        string city
        string state
        string occupation
        string employer
        string risk_profile
        date client_since
    }
    PORTFOLIOS {
        int portfolio_id PK
        int client_id FK
        string portfolio_name
        string portfolio_type
        date created_date
        string status
        string risk_profile
    }
    HOLDINGS {
        int portfolio_id FK
        string ticker FK
        float shares
        float avg_cost_basis
        float current_price
        float market_value
        float unrealized_gain
        float unrealized_gain_pct
        date last_updated
    }
    TRANSACTIONS {
        int portfolio_id FK
        date date
        string ticker FK
        string action
        float shares
        float price
        float cost_basis
        string gain_type
    }
    STOCKS {
        string ticker PK
        string name
        string sector
        float expense_ratio
        float dividend_yield
        string asset_type
    }
    MARKET_HISTORY {
        string ticker FK
        date date
        float open
        float high
        float low
        float close
        bigint volume
    }
    DIVIDENDS {
        int portfolio_id FK
        string ticker FK
        date ex_date
        date pay_date
        float dividend_per_share
        float shares_held
        float total_dividend
    }
    BENCHMARKS {
        date date PK
        float sp500_close
        float nasdaq_close
    }
```

## Relationship summary

| From | Verb | To | Cardinality | Join keys |
|---|---|---|---|---|
| Clients | have | Portfolios | 1 : N | `client_id` |
| Portfolios | consist of | Holdings | 1 : N | `portfolio_id` |
| Portfolios | consist of | Transactions | 1 : N | `portfolio_id` |
| Portfolios | receive | Dividends | 1 : N | `portfolio_id` |
| Stocks | referenced by | Holdings | 1 : N | `ticker` |
| Stocks | traded in | Transactions | 1 : N | `ticker` |
| Stocks | has | Market History | 1 : N | `ticker` |
| Stocks | pays | Dividends | 1 : N | `ticker` |
| Benchmarks | compared to | Market History | by date | `date` |

> Source: Mermaid file at [`ontology.mmd`](ontology.mmd). Replace with a rendered PNG (`ontology.png`) for slides.
