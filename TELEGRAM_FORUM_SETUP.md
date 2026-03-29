# Telegram Forum Command Center

Use one forum group (with the **main** bot invited) and map each forum topic thread ID to an agent.

## Steps

1. Create forum topics: IQ-Radar, Content-Studio, Money-Hub, TikTok-Lab (and optionally IQ-Deep-Dive for `iq-analyst`).
2. Get the group chat id (negative, e.g. `-1001234567890`) and each topic `message_thread_id` (from Telegram / OpenClaw directory tools).
3. Merge the following under `channels.telegram` in `~/.openclaw/openclaw.json` (replace placeholders):

```json
"groups": {
  "YOUR_GROUP_CHAT_ID": {
    "topics": {
      "THREAD_ID_IQ_RADAR": { "agentId": "iq-scout" },
      "THREAD_ID_CONTENT_STUDIO": { "agentId": "iq-editor" },
      "THREAD_ID_MONEY_HUB": { "agentId": "iq-x" },
      "THREAD_ID_TIKTOK_LAB": { "agentId": "iq-social" }
    }
  }
}
```

4. `iq-analyst` is not in the four default rooms; either add a fifth topic with `"agentId": "iq-analyst"` or reach it only via `iq-editor` (agent-to-agent).

5. Restart the gateway: `openclaw gateway restart`
