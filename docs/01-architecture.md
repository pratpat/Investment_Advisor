# 01 — Architecture

## Logical Architecture

```
                ┌────────────────────────────────────────────────┐
                │           End Users (Jack & team)              │
                │     Microsoft Teams  |  M365 Copilot           │
                └───────────────────────┬────────────────────────┘
                                        │
                            ┌───────────▼────────────┐
                            │  Investment Analyst    │
                            │  (Copilot Studio –     │
                            │   Multi-Agent Orchestr)│
                            └───┬─────────┬──────┬───┘
                                │         │      │
       ┌────────────────────────┘         │      └─────────────────────┐
       │                                  │                            │
┌──────▼──────────┐         ┌─────────────▼────────────┐    ┌──────────▼──────────┐
│  Knowledge:     │         │  Investment Research     │    │  Portfolio Agent    │
│  SharePoint     │         │  Copilot Agent           │    │  (Foundry)          │
│  (RAG / cite)   │         │  (Foundry + Bing         │    │  → Fabric Data Agent│
└─────────────────┘         │   Grounding)             │    │  → Ontology         │
                            └──────────────────────────┘    │  → Lakehouse        │
                                                            └──────────┬──────────┘
                                                                       │
                            ┌──────────────────────────┐               │
                            │ Presentation Generation  │               │
                            │ Copilot Agent (Foundry)  │◀──────────────┘
                            │ → PowerPoint tool        │
                            └──────────────────────────┘
                                        │
                                        ▼
                              📊 Client Portfolio Report (.pptx)
```

## Components

### 1. Microsoft Fabric (data foundation)
- **Lakehouse** with 7 tables: `clients`, `portfolios`, `holdings`, `transactions`, `stocks`, `market_history`, `dividends`.
- Ingestion via Data Factory pipelines + PySpark notebooks from synthetic CSV sources.
- Surfaced via a **Semantic Model (Ontology)** that adds business names, measures, and relationships.

### 2. Fabric Data Agent
- Conversational interface over the semantic model.
- Exposed as a **tool** to the Foundry Portfolio Agent.

### 3. Azure AI Foundry — Specialist Agents
| Agent | Purpose | Tools / Grounding |
|---|---|---|
| **Portfolio Agent** | Composition, realized gains, dividend income | Fabric Data Agent |
| **Investment Research Agent** | Risk analysis with current events & live market data | Bing Grounding |
| **Presentation Generation Agent** | Build client-ready PPTX | PowerPoint tool calling |

### 4. Copilot Studio — Investment Analyst (Orchestrator)
- **Multi-agent workflow** that routes user intent across the three Foundry agents.
- **Knowledge tool**: SharePoint sites (proprietary research, KYC, IPS docs) — RAG with citations.
- **Action**: send email summaries via Outlook connector.
- **Channels**: Microsoft Teams, M365 Copilot.

## Data Flow (typical query)

> *"Summarize Stanley Hudson's portfolio, flag risks given this week's market events, and email him a PPTX recap."*

1. **Copilot Studio** receives the prompt in Teams.
2. Routes "portfolio summary" → **Portfolio Agent** → Fabric Data Agent → Lakehouse.
3. Routes "risks given current events" → **Investment Research Agent** → Bing Grounding.
4. Routes "PPTX recap" → **Presentation Generation Agent** → PowerPoint tool.
5. Copilot Studio composes final response, attaches the .pptx, and triggers the **Send Email** action.
