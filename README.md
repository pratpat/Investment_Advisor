# Investment Advisor — End-to-End Multi-Agent Demo

> **Use case:** *Jack* is an investment advisor with a portfolio of **15 clients who work at Dunder Mifflin in Scranton, PA** (characters from *The Office*). Jack uses an AI-powered Investment Analyst experience — built on **Microsoft Fabric**, **Azure AI Foundry**, and **Copilot Studio** — to answer client questions, run portfolio analysis, ground answers in real-time market events, and generate client-ready PowerPoint reports.

---

## Solution at a Glance

![architecture](docs/images/architecture.png)

The demo is composed of four building blocks:

| # | Layer | Technology | Purpose |
|---|---|---|---|
| 1 | **Data foundation** | Microsoft Fabric Lakehouse | Clients, portfolios, holdings, transactions, stocks, market history, dividends |
| 2 | **Semantic layer** | Fabric Ontology / Semantic Model | Business meaning + relationships over the raw tables |
| 3 | **Specialist agents** | Azure AI Foundry | • Portfolio Agent (Fabric Data Agent tool)  • Investment Research Agent (Bing Grounding)  • Presentation Generation Agent (PowerPoint tool) |
| 4 | **Orchestrator + UX** | Copilot Studio (multi-agent) | "Investment Analyst" agent published to Teams / M365 with SharePoint knowledge & email actions |

---

## Technical Patterns Demonstrated

- **Copilot Studio Agents** for SharePoint document lookup (RAG) and sending emails
- **Foundry agents with Fabric Data Agents** (investment portfolio Q&A) and **Bing Grounding** (current events)
- **Foundry agents with PowerPoint tool calling** (auto-generate client reports)
- **Multi-agent orchestration** in Copilot Studio (Investment Research + Portfolio + Presentation)
- **Published to end-user channels** — Teams and Microsoft 365 Copilot

---

## Fabric Data Set

The Fabric Lakehouse `InvestmentAdvisorLH` is loaded with **8 tables** sourced from the CSVs in [`data/sample/`](data/sample/):

| Table | Rows (sample) | Description |
|---|---|---|
| `clients` | 15 | Investor master (name, age, city, occupation, risk profile) |
| `portfolios` | 15 | One brokerage portfolio per client |
| `holdings` | ~150 | Current positions with market value & unrealized P&L |
| `transactions` | ~500 | Buy / sell history since portfolio inception |
| `stocks` | 25 | Security master (sector, asset type, dividend yield) |
| `market_history` | ~13k | Daily OHLCV per ticker |
| `dividends` | ~400 | Dividend events per portfolio + ticker |
| `benchmarks` | ~600 | Daily S&P 500 and NASDAQ closes for relative performance |

### Ontology (relationships)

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

> See [docs/images/ontology.md](docs/images/ontology.md) for the standalone diagram and [docs/03-ontology.md](docs/03-ontology.md) for measures and synonyms.

---

## Repo Layout

```
Investment_Advisor/
├── README.md
├── docs/
│   ├── 01-architecture.md
│   ├── 02-data-setup-fabric.md
│   ├── 03-ontology.md
│   ├── 04-fabric-data-agent.md
│   ├── 05-ai-foundry-agents.md
│   ├── 06-copilot-studio-orchestrator.md
│   ├── 07-demo-script.md
│   └── images/
├── data/
│   ├── schemas/                 # DDL for each Fabric table
│   └── sample/                  # Synthetic CSVs (15 Scranton clients)
├── fabric/
│   ├── notebooks/               # PySpark ingestion notebooks
│   └── pipelines/               # Data Factory pipelines
├── ontology/
│   └── investment_advisor.ontology.json
├── agents/
│   ├── ai-foundry/
│   │   ├── portfolio-agent/
│   │   ├── investment-research-agent/
│   │   └── presentation-generation-agent/
│   └── copilot-studio/
│       ├── investment-analyst-orchestrator/
│       └── knowledge/
└── .gitignore
```

---

## Cast: Jack's 15 Scranton Clients

| Client | Role | Risk Profile | Demo angle |
|---|---|---|---|
| Michael Scott | Regional Manager | Aggressive | Loves dot-com era nostalgia plays |
| Jim Halpert | Sales | Moderate | Index-heavy, long-term |
| Pam Beesly | Office Admin / Artist | Conservative | College fund focus |
| Dwight Schrute | Sales / Beet Farmer | Aggressive | Agriculture & commodities |
| Andy Bernard | Sales | Moderate | ESG-conscious |
| Stanley Hudson | Sales | Conservative | Pre-retirement, dividend income |
| Phyllis Vance | Sales | Moderate | Balanced 60/40 |
| Kevin Malone | Accounting | Aggressive | Speculative, crypto-curious |
| Angela Martin | Accounting | Conservative | Defensive, healthcare |
| Oscar Martinez | Accounting | Moderate | International exposure |
| Meredith Palmer | Supplier Relations | Moderate | Beverage & consumer staples |
| Creed Bratton | Quality Assurance | Unknown | Mystery portfolio |
| Toby Flenderson | HR | Conservative | Bonds, low-risk |
| Kelly Kapoor | Customer Service | Aggressive | Consumer / retail / fashion |
| Ryan Howard | Temp → VP → Temp | Aggressive | Tech / startup tilt |

---

## Quick Start

1. **Architecture** — [docs/01-architecture.md](docs/01-architecture.md)
2. **Set up data in Fabric** — [docs/02-data-setup-fabric.md](docs/02-data-setup-fabric.md)
3. **Build the ontology** — [docs/03-ontology.md](docs/03-ontology.md)
4. **Stand up the Fabric Data Agent** — [docs/04-fabric-data-agent.md](docs/04-fabric-data-agent.md)
5. **Build AI Foundry agents** — [docs/05-ai-foundry-agents.md](docs/05-ai-foundry-agents.md)
6. **Orchestrate in Copilot Studio** — [docs/06-copilot-studio-orchestrator.md](docs/06-copilot-studio-orchestrator.md)
7. **Run the demo** — [docs/07-demo-script.md](docs/07-demo-script.md)
