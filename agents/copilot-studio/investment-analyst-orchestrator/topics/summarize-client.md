# Topic: Summarize Client

**Trigger phrases**
- summarize <client>
- give me a recap on <client>
- prep me for my call with <client>

**Flow**
1. Extract `clientName` entity.
2. Call **Portfolio Agent** with: "Give portfolio summary, top 5 holdings, sector exposure, YTD dividend income for {clientName}."
3. Call **Investment Research Agent** with: "What current events present risk to {clientName}'s top sectors and tickers?"
4. (Optional) Search **SharePoint Knowledge** for "{clientName} IPS".
5. Compose answer: portfolio block → research block → IPS guardrail block → cite sources.
6. Offer follow-up button: **"Generate PPTX & email to client"** → triggers the *Generate Recap Deck* topic.
