# Presentation Generation Agent

Foundry agent that builds a client-ready PowerPoint via a `generate_pptx` function tool. Backed by a Python service using `python-pptx` (or Microsoft Graph create/update presentation APIs).

## Files
- `agent.yaml`
- `instructions.md`
- `tools/generate_pptx.tool.json` — function spec
- `template.pptx` — *(add your branded template here)*

## Local test
```bash
python tools/generate_pptx_local.py --input samples/stanley_hudson.json --out out/Stanley_Hudson_Recap.pptx
```
