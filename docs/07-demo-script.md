# 07 — Demo Script

> **Setting:** Jack opens Microsoft Teams on Monday morning. His "Investment Analyst" Copilot is pinned. He has 15 client review calls this week.

## Act 1 — Quick portfolio question (Portfolio Agent)

**Jack:** *"What is Stanley Hudson's current portfolio market value and top 5 holdings by weight?"*

✅ Investment Analyst → **Portfolio Agent** → Fabric Data Agent → returns a clean table.

Talking points:
- One question, no SQL, grounded in the **ontology** so business terms work.
- Same data, governed by Fabric.

---

## Act 2 — Risk in context (Investment Research Agent)

**Jack:** *"Stanley is overweight in regional banks. Are there any current events I should worry about before our 11am call?"*

✅ Investment Analyst → **Investment Research Agent** (Bing Grounding) → news bullets with citations.

Talking points:
- Real-time grounding via Bing.
- Citations preserved for compliance.

---

## Act 3 — Internal policy lookup (Copilot Studio Knowledge)

**Jack:** *"Remind me — what's the maximum single-issuer exposure allowed under our conservative IPS template?"*

✅ Investment Analyst → **SharePoint Knowledge** → cites the IPS PDF in the firm's SharePoint.

Talking points:
- Same agent, now using **internal documents** with RAG and citations.

---

## Act 4 — Multi-agent orchestration (the wow)

**Jack:** *"Build me a one-page recap deck for Stanley summarizing his portfolio, the regional-bank risk, and our IPS guardrails. Then email it to him."*

✅ Investment Analyst orchestrates **in parallel**:
1. **Portfolio Agent** — composition + dividend income.
2. **Investment Research Agent** — regional-bank risk summary.
3. **SharePoint Knowledge** — IPS guardrail snippet.

Then sequentially:
4. **Presentation Generation Agent** → builds `Stanley_Hudson_Recap_2026-04-28.pptx`.
5. **Send Email action** → emails Stanley with the deck attached.

Talking points:
- One natural-language ask → 5 systems coordinated.
- Output: **PowerPoint** + **email**, no copy-paste.

---

## Act 5 — Scale across the book

**Jack:** *"Generate the same recap for all 15 clients and drop the decks in our SharePoint review folder."*

✅ Orchestrator iterates across the client list, runs the same flow per client, uploads .pptx files.

Talking points:
- The same demo scales from **1 → 15 → 1,500** clients.
- All grounded in Fabric, all governed by Copilot Studio policies.

---

## Closing message

> *Jack didn't change his data, his SharePoint, his email, or his PowerPoint templates. We just put a multi-agent layer on top — Copilot Studio orchestrating Foundry agents, grounded in Fabric — and gave him back his mornings.*

---

## Suggested run order (≈ 12 min)

| Min | Segment |
|---|---|
| 0–1 | Persona + architecture slide |
| 1–3 | Act 1 — Portfolio question |
| 3–5 | Act 2 — Bing-grounded research |
| 5–6 | Act 3 — SharePoint knowledge |
| 6–10 | Act 4 — Multi-agent + PPTX + email |
| 10–11 | Act 5 — Scale to 15 clients |
| 11–12 | Recap & call to action |
