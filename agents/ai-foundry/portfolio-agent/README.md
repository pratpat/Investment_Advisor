# Portfolio Agent (Azure AI Foundry)

Single-purpose Foundry agent that answers questions about Jack's clients' portfolios, holdings, transactions, and dividends by calling the **Fabric Data Agent**.

## Files
- `agent.yaml` — Foundry agent definition
- `instructions.md` — system prompt
- `tools/fabric_data_agent.tool.json` — tool spec for the Fabric Data Agent
- `samples/queries.md` — example prompts

## Deploy
```bash
az ai agent create -f agent.yaml --project <foundry-project>
```
