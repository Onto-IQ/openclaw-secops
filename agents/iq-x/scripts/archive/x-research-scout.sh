#!/bin/bash
# X-Research: Viral Post Scout
# Scans X/Twitter for viral posts (800K+ views)
# Inspired by BlackShark's XResearch Bot

set -e

# Configuration
DB_FILE="/root/.openclaw/workspace/x-affiliate/data/viral-posts.db"
LOG_FILE="/root/.openclaw/workspace/x-affiliate/logs/x-research.log"
VIRAL_THRESHOLD=800000

# Ensure directories
mkdir -p "$(dirname "$DB_FILE")"
mkdir -p "$(dirname "$LOG_FILE")"

# Logging
log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"
}

# Init database
init_db() {
    if [ ! -f "$DB_FILE" ]; then
        sqlite3 "$DB_FILE" "CREATE TABLE IF NOT EXISTS viral_posts (id INTEGER PRIMARY KEY, post_url TEXT UNIQUE, author TEXT, content TEXT, views INTEGER, likes INTEGER, category TEXT, discovered_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, status TEXT DEFAULT 'new');"
        log "Database initialized"
    fi
}

# Check if post exists
post_exists() {
    local url="$1"
    local count=$(sqlite3 "$DB_FILE" "SELECT COUNT(*) FROM viral_posts WHERE post_url = '$url';")
    [ "$count" -gt 0 ]
}

# Save post
save_post() {
    local url="$1"
    local author="$2"
    local content="$3"
    local views="$4"
    local likes="$5"
    local category="$6"
    
    content=$(echo "$content" | sed "s/'/''/g")
    
    sqlite3 "$DB_FILE" "INSERT OR IGNORE INTO viral_posts (post_url, author, content, views, likes, category) VALUES ('$url', '$author', '$content', $views, $likes, '$category');"
}

# Scout viral posts
scout_viral() {
    log "=== X-Research Scout Starting ==="
    
    cd /root/.openclaw/workspace/x-affiliate
    agent-browser state load x-auth.json 2>/dev/null || true
    agent-browser open "https://x.com/explore" 2>/dev/null
    sleep 3
    
    # Scroll
    for i in 1 2 3; do
        agent-browser scroll down 800 2>/dev/null || true
        sleep 1
    done
    
    # Extract posts
    log "Extracting posts..."
    
    POSTS_JSON=$(agent-browser eval '
const posts = [];
document.querySelectorAll("article[data-testid=tweet]").forEach((article, idx) => {
    if (idx > 10) return;
    const textEl = article.querySelector("[data-testid=tweetText]");
    const text = textEl ? textEl.innerText : "";
    const authorEl = article.querySelector("a[href^=/]");
    const author = authorEl ? authorEl.getAttribute("href").split("/")[1] : "";
    const likesEl = article.querySelector("[data-testid=like]");
    const likes = likesEl ? parseInt(likesEl.innerText.replace(/[^0-9]/g, "")) || 0 : 0;
    const viewsEl = article.querySelector("[data-testid=analyticsButton]");
    let views = 0;
    if (viewsEl) {
        const vt = viewsEl.innerText.replace(/[^0-9KMB]/g, "");
        if (vt.includes("K")) views = parseFloat(vt) * 1000;
        else if (vt.includes("M")) views = parseFloat(vt) * 1000000;
        else views = parseInt(vt) || 0;
    }
    const timeEl = article.querySelector("time");
    const url = timeEl && author ? "https://x.com/" + author + "/status/" + timeEl.closest("a").href.split("/").pop() : "";
    posts.push({author, text: text.slice(0,300), likes, views, url});
});
JSON.stringify(posts);
' 2>/dev/null | tail -1)

    # Process
    local found=0
    if echo "$POSTS_JSON" | jq -e '.[0]' > /dev/null 2>&1; then
        local count=$(echo "$POSTS_JSON" | jq 'length')
        log "Analyzing $count posts..."
        
        for i in $(seq 0 $((count - 1))); do
            local post=$(echo "$POSTS_JSON" | jq ".[$i]")
            local url=$(echo "$post" | jq -r '.url // empty')
            local author=$(echo "$post" | jq -r '.author // empty')
            local text=$(echo "$post" | jq -r '.text // empty')
            local views=$(echo "$post" | jq -r '.views // 0')
            local likes=$(echo "$post" | jq -r '.likes // 0')
            
            if [ "$views" -ge "$VIRAL_THRESHOLD" ] 2>/dev/null || [ "$likes" -ge 5000 ] 2>/dev/null; then
                if ! post_exists "$url"; then
                    local category="general"
                    local lt=$(echo "$text" | tr '[:upper:]' '[:lower:]')
                    case "$lt" in
                        *crypto*|*bitcoin*|*ethereum*|*web3*|*nft*) category="crypto" ;;
                        *health*|*fitness*|*gym*|*workout*|*สุขภาพ*) category="health" ;;
                        *beauty*|*skincare*|*makeup*|*ความงาม*) category="beauty" ;;
                        *food*|*restaurant*|*อาหาร*) category="food" ;;
                        *travel*|*hotel*|*เที่ยว*) category="travel" ;;
                        *tech*|*gadget*|*phone*|*มือถือ*|*กล้อง*) category="technology" ;;
                    esac
                    
                    save_post "$url" "$author" "$text" "$views" "$likes" "$category"
                    found=$((found + 1))
                    log "VIRAL: @$author | Views: $views | Category: $category"
                fi
            fi
        done
    fi
    
    log "=== Found $found new viral posts ==="
}

# Main
main() {
    log "=== X-Research Viral Scout ==="
    init_db
    scout_viral
}

main "$@"
