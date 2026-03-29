---
Date-Created: "[[2026-03-18]]"
tags:
  - "#XResearch"
  - "#Automation"
  - "#ViralScout"
  - "#BlackShark"
---

# X-Research System - Documentation

## 🎯 Overview

**X-Research** is a viral post scout system inspired by BlackShark's XResearch Bot.  
It automatically scans X/Twitter for viral posts (800K+ views) and saves them to a database for further action.

---

## 🏗️ Architecture

```
Cron (ทุก 2 ชม.) → X-Research Scout → Scan X Explore 
→ Filter 800K+ views → Save to SQLite → Alert (ถ้าเจอใหม่)
```

---

## 📁 Components

### 1. Scout Script
**Location:** `~/scripts/x-research-scout.sh`

**What it does:**
1. Load X auth state
2. Open X Explore page
3. Scroll to load posts
4. Extract post data (author, content, views, likes, etc.)
5. Filter for viral posts (800K+ views OR 5K+ likes)
6. Auto-categorize by content (crypto, health, beauty, food, travel, tech, lifestyle)
7. Save to database if new

### 2. Database
**Location:** `~/data/viral-posts.db` (SQLite)

**Schema:**
```sql
viral_posts:
- id: INTEGER PRIMARY KEY
- post_url: TEXT UNIQUE
- author: TEXT
- content: TEXT
- views: INTEGER
- likes: INTEGER
- category: TEXT (crypto/health/beauty/food/travel/tech/lifestyle)
- discovered_at: TIMESTAMP
- status: TEXT (new/quoted/monitoring/linked)
```

### 3. Cron Job
**Schedule:** ทุก 2 ชั่วโมง (0 */2 * * *)
**Timezone:** Asia/Bangkok

---

## 🎯 Viral Threshold

| Metric | Threshold |
|--------|-----------|
| **Views** | 800,000+ |
| **Likes** | 5,000+ |
| **Either** | Trigger save |

---

## 🗂️ Auto-Categorization

The system automatically categorizes posts based on content keywords:

| Category | Keywords |
|----------|----------|
| **crypto** | crypto, bitcoin, ethereum, web3, nft, blockchain |
| **health** | health, fitness, gym, workout, สุขภาพ, ออกกำลังกาย |
| **beauty** | beauty, skincare, makeup, ความงาม, ผิว, แต่งหน้า |
| **food** | food, restaurant, cooking, อาหาร, ทำอาหาร, ร้านอาหาร |
| **travel** | travel, trip, hotel, เที่ยว, ท่องเที่ยว, โรงแรม |
| **tech** | tech, gadget, phone, computer, มือถือ, คอมพิวเตอร์, กล้อง |
| **lifestyle** | lifestyle, life, ชีวิต, ไลฟ์สไตล์ |

---

## 🚀 Workflow Integration

### Phase 1: Scout (Active ✓)
- [x] X-Research scans for viral posts every 2 hours
- [x] Saves to database with category
- [x] Status: 'new'

### Phase 2: Quote (Next)
- [ ] Review 'new' posts in database
- [ ] Select promising posts
- [ ] Quote with valuable insight
- [ ] Update status: 'quoted'

### Phase 3: Monitor (Future)
- [ ] Track engagement on quoted posts
- [ ] Wait for comments/questions
- [ ] Update status: 'monitoring'

### Phase 4: Affiliate (Future)
- [ ] When someone asks → search Shopee
- [ ] Find matching product
- [ ] Reply with affiliate link
- [ ] Update status: 'linked'

---

## 📊 Logs & Monitoring

**Log File:** `~/logs/x-research.log`

**View logs:**
```bash
tail -f ~/logs/x-research.log
```

**Check database:**
```bash
sqlite3 ~/data/viral-posts.db "SELECT * FROM viral_posts WHERE status='new';"
```

---

## 🔧 Manual Run

**Run scout manually:**
```bash
~/scripts/x-research-scout.sh
```

**Force run via cron:**
```bash
openclaw cron run x-research-scout
```

---

## ⚠️ Known Limitations

1. **X Auth Required:** Script needs valid X auth (cookies) to access content
2. **Rate Limiting:** May hit X rate limits if run too frequently
3. **View Counts:** Not all posts show view counts (only author can see sometimes)
4. **Login Walls:** Some content requires login to access

---

## 🎯 Next Steps

1. **Monitor logs** — Check if scout finds viral posts
2. **Build Quote system** — Create interface to review and quote 'new' posts
3. **Add Telegram alerts** — Notify when new viral posts found
4. **Build Shopee matcher** — Auto-search products when someone asks

---

## 📚 Related Files

- `~/scripts/x-research-scout.sh` — Scout script
- `~/data/viral-posts.db` — SQLite database
- `~/logs/x-research.log` — Activity logs
- `SOUL.md` — Core truths (includes workflow correction)
- `X-Monitor System - BlackShark Tracking.md` — BlackShark analysis

---

*Created: 2026-03-18*  
*Inspired by: BlackShark's XResearch Bot*
