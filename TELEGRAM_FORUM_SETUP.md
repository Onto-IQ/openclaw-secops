# Telegram Forum Command Center (EN)

**Full Thai guide:** [`docs/TELEGRAM_COMMAND_CENTER_TH.md`](docs/TELEGRAM_COMMAND_CENTER_TH.md)

## Quick steps

1. Create a **Forum** supergroup; add topics: IQ-Radar, Content-Studio, Money-Hub, TikTok-Lab (optional: IQ-Deep-Dive → `iq-analyst`).
2. Invite only the **`main`** Telegram bot into that group (recommended).
3. Read group chat id (negative) and each topic `message_thread_id` (via logs or Bot API).
4. Merge the `groups` block from [`config-snippets/telegram-forum-groups.json`](config-snippets/telegram-forum-groups.json) into `channels.telegram` in `~/.openclaw/openclaw.json` (replace all `REPLACE_*` placeholders with string ids).
5. **Multi-account setups:** if `channels.telegram.accounts` has more than one entry, OpenClaw uses per-account `groups` only — duplicate the same `groups` object under **`channels.telegram.accounts.main.groups`** (see Thai recovery guide: [`docs/TELEGRAM_FORUM_RECOVERY_TH.md`](docs/TELEGRAM_FORUM_RECOVERY_TH.md)).
6. `openclaw gateway restart` and test one message per topic.

## Reference

- OpenClaw Telegram docs: [Forum topics & `topics.<id>.agentId`](https://docs.openclaw.ai/channels/telegram)
- Obsidian headless sync + CLI: [Headless Sync](https://obsidian.md/help/sync/headless), [Obsidian CLI](https://obsidian.md/help/cli)
