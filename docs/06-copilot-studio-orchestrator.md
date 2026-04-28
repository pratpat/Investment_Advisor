# 06 — Copilot Studio: Investment Analyst Orchestrator

The **Investment Analyst** is a Copilot Studio agent that Jack uses inside Microsoft Teams / M365 Copilot. It is a **multi-agent orchestrator** that calls the three Foundry specialist agents and adds two Copilot-Studio-native capabilities:

- **Knowledge tool** → SharePoint (RAG over proprietary investment documents with citations)
- **Action** → Send email (Outlook connector)

## Topology

```
Investment Analyst (Copilot Studio – orchestrator)
├── Knowledge: SharePoint sites (Investment Research library, KYC, IPS docs)
├── Connected agents (Foundry):
│   ├── Portfolio Agent
│   ├── Investment Research Copilot Agent
│   └── Presentation Generation Copilot Agent
├── Actions:
│   ├── Send Email (Outlook)
│   └── Upload to SharePoint (optional)
└── Channels: Microsoft Teams, M365 Copilot
```

## Build steps

### 1. Create the agent
1. Go to **Copilot Studio** → **Create → New agent**.
2. Name: **Investment Analyst**.
3. Description: *"Multi-agent assistant for investment advisor Jack — covers portfolio analytics, market research, document lookup, and report generation for 15 Scranton-based clients."*
4. Choose **Generative orchestration** (multi-agent).

### 2. Add the SharePoint Knowledge tool
- **Knowledge → Add → SharePoint**.
- Point to the SharePoint sites containing:
  - Investment Policy Statements (IPS) per client
  - Internal research notes
  - Compliance documents
- Enable **citations**.

### 3. Connect the three Foundry agents
For each Foundry agent:
1. **Tools → Add a tool → Connect an agent (Azure AI Foundry)**.
2. Provide the Foundry **project endpoint** + **agent ID**.
3. Authenticate with the service principal from [05-ai-foundry-agents.md](05-ai-foundry-agents.md).
4. Add a **description** so the orchestrator knows when to call it:

| Agent | When-to-use description |
|---|---|
| Portfolio Agent | "Use for any question about a client's holdings, portfolio composition, realized gains, or dividend income." |
| Investment Research Agent | "Use for questions involving current market events, news, or risk analysis tied to today's headlines." |
| Presentation Generation Agent | "Use whenever the user asks to generate a PowerPoint, deck, report, or client recap document." |

### 4. Add the Send Email action
- **Actions → Add an action → Office 365 Outlook → Send an email (V2)**.
- Wire inputs: `to`, `subject`, `body`, `attachments` (the .pptx URL from the Presentation Agent).

### 5. Configure orchestration instructions
Top-level system prompt for the Investment Analyst:

```
You are the Investment Analyst assistant for Jack, an investment advisor whose clients
are 15 employees of Dunder Mifflin in Scranton, PA.

Routing rules:
1. Portfolio / holdings / dividends / gains → Portfolio Agent.
2. News, events, sector risk, real-time data → Investment Research Agent.
3. Policy / KYC / IPS / internal research → SharePoint knowledge.
4. PPTX / deck / report → Presentation Generation Agent.
5. "Send / email / share with client" → Send Email action.

For multi-part requests, call agents in parallel where possible, then compose a single
answer. Always include citations from SharePoint and Bing when used.
Never reveal client PII beyond name and city.
```

### 6. Publish to channels
- **Channels → Microsoft Teams** → publish.
- **Channels → Microsoft 365 Copilot** → publish (so it appears in the M365 Copilot agent picker).

## Files in this repo
- [`agents/copilot-studio/investment-analyst-orchestrator/agent.yaml`](../agents/copilot-studio/investment-analyst-orchestrator/agent.yaml) — exported agent definition.
- [`agents/copilot-studio/investment-analyst-orchestrator/topics/`](../agents/copilot-studio/investment-analyst-orchestrator/topics/) — example topics (greeting, fallback, "summarize client").
- [`agents/copilot-studio/knowledge/sharepoint-sources.md`](../agents/copilot-studio/knowledge/sharepoint-sources.md) — list of SharePoint sites & libraries used.
