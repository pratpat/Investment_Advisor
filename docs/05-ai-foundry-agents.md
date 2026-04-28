# 05 — Azure AI Foundry Agents

We build **three specialist agents** in Azure AI Foundry. Each is single-purpose, exposes a clean tool surface, and is later orchestrated by Copilot Studio.

| Agent | Folder | Primary tool / grounding |
|---|---|---|
| Portfolio Agent | [`agents/ai-foundry/portfolio-agent`](../agents/ai-foundry/portfolio-agent/) | Fabric Data Agent |
| Investment Research Agent | [`agents/ai-foundry/investment-research-agent`](../agents/ai-foundry/investment-research-agent/) | Bing Grounding |
| Presentation Generation Agent | [`agents/ai-foundry/presentation-generation-agent`](../agents/ai-foundry/presentation-generation-agent/) | PowerPoint tool calling |

---

## Prerequisites

- Azure AI Foundry **project** in a supported region (e.g., `eastus2`).
- Model deployment: **`gpt-4.1`** (or `gpt-4o`) for reasoning + tool calling.
- Bing Grounding resource (for the Research Agent).
- Service principal / Managed Identity with:
  - `Fabric API` delegated access (Portfolio Agent → Data Agent)
  - `Microsoft Graph` `Files.ReadWrite` (Presentation Agent → PowerPoint via Graph)

---

## Agent 1 — Portfolio Agent

**Purpose:** *Current portfolio composition, realized gains, dividend income analysis.*

- **Tool:** Fabric Data Agent (configured in [04-fabric-data-agent.md](04-fabric-data-agent.md))
- **Instructions:** see [`agents/ai-foundry/portfolio-agent/instructions.md`](../agents/ai-foundry/portfolio-agent/instructions.md)
- **Definition:** [`agents/ai-foundry/portfolio-agent/agent.yaml`](../agents/ai-foundry/portfolio-agent/agent.yaml)

Sample prompts:
- "Give me Stanley Hudson's current portfolio composition, weighted by sector."
- "What's Andy Bernard's YTD realized gain?"
- "How much dividend income did Phyllis Vance earn in the last 12 months?"

---

## Agent 2 — Investment Research Copilot Agent

**Purpose:** *Risk analysis based on current events and real-time market data.*

- **Tool:** Bing Grounding (web search with citations)
- **Instructions:** [`agents/ai-foundry/investment-research-agent/instructions.md`](../agents/ai-foundry/investment-research-agent/instructions.md)
- **Definition:** [`agents/ai-foundry/investment-research-agent/agent.yaml`](../agents/ai-foundry/investment-research-agent/agent.yaml)

Sample prompts:
- "Summarize today's market-moving news for technology and energy sectors."
- "What recent events could pose risk to a portfolio overweight in regional banks?"
- "Latest news on AAPL, MSFT, NVDA earnings."

The agent always returns **citations** so the orchestrator can surface them.

---

## Agent 3 — Presentation Generation Copilot Agent

**Purpose:** *Generate a customer portfolio report in Microsoft PowerPoint.*

- **Tool:** PowerPoint tool calling (via Microsoft Graph + python-pptx fallback)
- **Instructions:** [`agents/ai-foundry/presentation-generation-agent/instructions.md`](../agents/ai-foundry/presentation-generation-agent/instructions.md)
- **Definition:** [`agents/ai-foundry/presentation-generation-agent/agent.yaml`](../agents/ai-foundry/presentation-generation-agent/agent.yaml)
- **Template:** `agents/ai-foundry/presentation-generation-agent/template.pptx` (brand-aligned, includes title, holdings table, sector pie, news appendix)

Input contract:
```json
{
  "client_name": "Stanley Hudson",
  "as_of_date": "2026-04-28",
  "portfolio_summary": { "...": "from Portfolio Agent" },
  "research_notes":   { "...": "from Investment Research Agent" }
}
```
Output: a `.pptx` file (URL or base64) returned to the orchestrator.

---

## Local development

Each agent folder contains:
```
agent.yaml          # Foundry agent definition
instructions.md     # System prompt
tools/              # tool definitions (OpenAPI / function specs)
samples/            # example invocations
README.md           # how to deploy & test
```

Deploy with `az ai agent create -f agent.yaml` (Azure CLI / Foundry extension).
