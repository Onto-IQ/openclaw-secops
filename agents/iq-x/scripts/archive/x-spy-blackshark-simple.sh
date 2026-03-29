#!/bin/bash
# X-Spy: BlackShark Monitor Script

TARGET="blackshark0x"
STATE_FILE="/root/.openclaw/workspace/x-affiliate/.blackshark-last-check"
LOG_FILE="/root/.openclaw/workspace/x-affiliate/logs/x-spy-blackshark.log"

mkdir -p "$(dirname "$LOG_FILE")"

echo "[$(date '+%Y-%m-%d %H:%M:%S')] === X-Spy Check ===" | tee -a "$LOG_FILE"

# Load auth and check
cd /root/.openclaw/workspace/x-affiliate
agent-browser state load x-auth.json 2>/dev/null
agent-browser open "https://x.com/$TARGET" 2>/dev/null
sleep 2

# Get latest post time
LATEST_TIME=$(agent-browser eval 'document.querySelector("article time")?.getAttribute("datetime") || ""' 2>&1 | tail -1)

if [ -z "$LATEST_TIME" ] || [ "$LATEST_TIME" = "" ]; then
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] ⚠️ Could not fetch latest post" | tee -a "$LOG_FILE"
    exit 1
fi

LAST_TIME=$(cat "$STATE_FILE" 2>/dev/null || echo "")

if [ "$LATEST_TIME" != "$LAST_TIME" ]; then
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] 🆕 NEW POST: $LATEST_TIME" | tee -a "$LOG_FILE"
    echo "$LATEST_TIME" > "$STATE_FILE"
    
    # Get basic info
    POST_TEXT=$(agent-browser eval 'document.querySelector("[data-testid=\'tweetText\']")?.innerText?.slice(0, 100) || ""' 2>&1 | tail -1)
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] Preview: $POST_TEXT..." | tee -a "$LOG_FILE"
    
    exit 0  # New post found
else
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] ✓ No new posts" | tee -a "$LOG_FILE"
    exit 0  # No new post
fi
