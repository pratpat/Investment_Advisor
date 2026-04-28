# Topic: Generate Recap Deck

**Trigger phrases**
- build a deck for <client>
- generate a recap pptx for <client>
- email <client> a portfolio summary

**Flow**
1. Ensure `clientName`, `clientEmail`.
2. Run *Summarize Client* sub-flow to gather portfolio + research + IPS context.
3. Call **Presentation Generation Agent** with the structured payload.
4. Receive `pptx_url`.
5. Call **send_email** action:
   - to: {clientEmail}
   - subject: "Your portfolio recap — {as_of_date}"
   - body: short note from Jack + summary text
   - attachment: {pptx_url}
6. Confirm to Jack with link to the .pptx and the message-id of the email.
