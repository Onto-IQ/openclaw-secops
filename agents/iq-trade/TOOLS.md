# TOOLS.md - Finance Workspace

## Trading Bot (ibot)

| รายการ | Path / Command |
|--------|----------------|
| Package root | `/root/.openclaw/workspace/finance/ibot/` |
| Env file | `ibot/.env` (จาก `.env.example`) |
| Install | `cd ibot && pip install -e ".[dev]"` |
| Scan | `cd ibot && PYTHONPATH=src python -m ibot --scan` |
| Daily report | `python ibot/scripts/daily_report.py` |

## Scripts

| Script | หน้าที่ |
|--------|--------|
| `run_bot.sh` | รัน scan + append ลง `logs/bot/bot_YYYYMMDD.log` |
| `run_report.sh` | รัน report → `logs/reports/report_YYYYMMDD.txt` |

## Logs

| Folder | ใช้เก็บ |
|--------|---------|
| `logs/bot/` | ผลสแกนรายวัน |
| `logs/reports/` | รายงานสรุป |
| `logs/alerts/` | แจ้งเตือนสัญญาณ |

## Obsidian

| รายการ | Path |
|--------|------|
| Vault | `/root/.openclaw/obsidian/Onto-IQ` |
| Journal (Obsidian) | `03 Spaces/Multi-Agent/openclaw/iq-trade/journal/` |
| Thoughts (พี่เอก) | `05 Journal/Thoughts/` |

## OpenClaw

| รายการ | Command |
|--------|---------|
| Config | `~/.openclaw/openclaw.json` |
| Cron list | `openclaw cron list` |
| Doctor | `openclaw doctor --fix` |
