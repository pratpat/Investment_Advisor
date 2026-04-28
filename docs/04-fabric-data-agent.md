# 04 — Fabric Data Agent

The **Fabric Data Agent** turns the `InvestmentAdvisorOntology` semantic model into a natural-language Q&A endpoint that the **Foundry Portfolio Agent** consumes as a tool.

## Create the Data Agent

1. In the Fabric workspace **Investment Advisor**, choose **+ New → Data Agent**.
2. Name it **`Portfolio Data Agent`**.
3. **Add data source** → select the lakehouse `InvestmentAdvisorLH` *and* its semantic model `InvestmentAdvisorOntology`.
4. Pick the 7 tables: `clients`, `portfolios`, `holdings`, `transactions`, `stocks`, `market_history`, `dividends`.

## Instructions (system prompt for the Data Agent)

Paste into the agent's **Instructions** field:

```
You are the Portfolio Data Agent for an investment advisor named Jack.
You answer questions about Jack's 15 clients (employees of Dunder Mifflin in Scranton, PA),
their portfolios, current holdings, transactions, dividends, and market performance.

RULES:
- Always filter by client name when a client is mentioned (e.g., "Stanley Hudson").
- When asked for "performance", default to YTD using `Realized Gain (YTD)` and `Unrealized P&L`.
- Use the semantic model's measures rather than recomputing from raw tables.
- Return concise tables with currency formatted as USD.
- Never expose PII other than name and city.
- If a question requires current news or market events, say it is out of scope and
  recommend the Investment Research Agent.
```

## Few-shot example questions
Add these as **Example queries** so the agent learns the patterns:

- *"What is Stanley Hudson's current portfolio market value?"*
- *"Show Kevin Malone's top 5 holdings by weight."*
- *"How much dividend income did Phyllis Vance earn YTD?"*
- *"What is Dwight Schrute's sector exposure?"*
- *"List all SELL transactions for Michael Scott in the last 90 days."*
- *"Compare realized gains YTD across all 15 clients."*

## Test
Run the questions above in the Data Agent chat pane. Confirm:
- Correct client filtering.
- Measures used (not raw sums).
- Response under 5 seconds for typical queries.

## Expose to Foundry
1. In the Data Agent, copy the **Endpoint URL** and the **Tenant / Workspace IDs**.
2. Configure an Entra ID app registration with delegated permission to the Fabric API.
3. These are consumed by the Portfolio Agent in [05-ai-foundry-agents.md](05-ai-foundry-agents.md).
