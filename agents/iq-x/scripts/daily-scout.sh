#!/bin/bash

# Daily Scout Script - TwitterAPI.io
# Usage: ./scripts/daily-scout.sh [niche]

NICHE=${1:-"health-beauty"}
QUERY_TYPE="Top"
LIMIT=20
OUTPUT_DIR="/root/.openclaw/workspace/x-affiliate/logs"
DATE=$(date +%Y-%m-%d)
LOG_FILE="$OUTPUT_DIR/scout-$DATE.log"

# Niche queries
declare -A QUERIES
QUERIES["health-beauty"]="สุขภาพ OR ความงาม OR ผิว OR สิว min_faves:50"
QUERIES["lifestyle"]="เทคนิค OR ไลฟ์สไตล์ OR ทริก OR เคล็ดลับ min_faves:50"
QUERIES["tech"]="เทคโนโลยี OR แก็ตเจ็ต OR มือถือ min_faves:30"
QUERIES["entertainment"]="คอนเสิร์ต OR หนัง OR ซีรีส์ min_faves:100"
QUERIES["food"]="อาหาร OR ทำอาหาร OR สูตร OR ร้านอาหาร min_faves:30"

# Select query
QUERY="${QUERIES[$NICHE]}"

if [ -z "$QUERY" ]; then
  echo "Error: Unknown niche '$NICHE'"
  echo "Available: health-beauty, lifestyle, tech, entertainment, food"
  exit 1
fi

# Encode query for URL
ENCODED_QUERY=$(python3 -c "import urllib.parse; print(urllib.parse.quote('$QUERY'))")

# API call
echo "[$(date)] Starting scout for niche: $NICHE" | tee -a "$LOG_FILE"
echo "[$(date)] Query: $QUERY" | tee -a "$LOG_FILE"

RESPONSE=$(curl -s "https://api.twitterapi.io/twitter/tweet/advanced_search?query=$ENCODED_QUERY&queryType=$QUERY_TYPE" \
  -H "X-API-Key: new1_6a35b7e035724179b58402d268a3ea36")

# Parse results
POST_COUNT=$(echo "$RESPONSE" | python3 -c "import json,sys; data=json.load(sys.stdin); print(len(data.get('tweets', []))")

echo "[$(date)] Found $POST_COUNT posts" | tee -a "$LOG_FILE"

# Save results
RESULTS_FILE="$OUTPUT_DIR/viral-posts-$NICHE-$DATE.json"
echo "$RESPONSE" > "$RESULTS_FILE"

echo "[$(date)] Results saved to: $RESULTS_FILE" | tee -a "$LOG_FILE"

# Extract top posts
echo "" | tee -a "$LOG_FILE"
echo "=== Top Posts ===" | tee -a "$LOG_FILE"
echo "$RESPONSE" | python3 -c "
import json, sys
data = json.load(sys.stdin)
tweets = data.get('tweets', [])
for t in tweets[:5]:
    author = t.get('author', {}).get('userName', 'unknown')
    views = t.get('viewCount', 0)
    likes = t.get('likeCount', 0)
    text = t.get('text', '')[:80]
    print(f'@{author}: views={views:,} likes={likes:,}')
    print(f'  {text}...')
    print('---')
" | tee -a "$LOG_FILE"

echo "" | tee -a "$LOG_FILE"
echo "[$(date)] Scout complete" | tee -a "$LOG_FILE"
