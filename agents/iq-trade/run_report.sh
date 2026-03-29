#!/bin/bash
# Daily report file for yesterday's logs
set -euo pipefail

ROOT="/root/.openclaw/workspace/finance"
LOG_REPORTS="${ROOT}/logs/reports"
mkdir -p "${LOG_REPORTS}"

DATE="$(date +%Y%m%d)"
python3 "${ROOT}/ibot/scripts/daily_report.py" > "${LOG_REPORTS}/report_${DATE}.txt" 2>&1
