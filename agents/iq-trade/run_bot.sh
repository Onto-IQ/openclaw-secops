#!/bin/bash
# Append iBot scan output to daily log (cron-friendly)
set -euo pipefail

ROOT="/root/.openclaw/workspace/finance"
LOG_BOT="${ROOT}/logs/bot"
mkdir -p "${LOG_BOT}"

cd "${ROOT}/ibot"
export PYTHONPATH="${ROOT}/ibot/src${PYTHONPATH:+:${PYTHONPATH}}"
# Requires: pip install -e . and .env with keys, or set PYTHONPATH as above + deps installed
python3 -m ibot --scan >> "${LOG_BOT}/bot_$(date +%Y%m%d).log" 2>&1
