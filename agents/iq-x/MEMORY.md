---
Date-Created: "[[2026-03-18]]"
tags:
  - "#X"
  - "#Twitter"
  - "#Affiliate"
  - "#Automation"
  - "#Agent"
---

# X-Affiliate Agent Memory

## 🎯 Purpose

Monitor X/Twitter accounts for affiliate marketing opportunities:
- Track viral posts
- Analyze engagement patterns
- Generate content templates
- Alert on opportunities

---

## Cross-agent handoff (SSOT)

**ไม่ใช้** `/root/openclaw/agents/shared/` — งานข้าม agent เขียนใน Onto-IQ ผ่าน `vault/`:

| ประเภท | Path |
|--------|------|
| Brief / context ร่วม | `vault/03 Spaces/Multi-Agent/shared/` |
| Workflow log | `vault/03 Spaces/Multi-Agent/workflow/` |
| Deliverable ราย agent | `vault/03 Spaces/Multi-Agent/openclaw/iq-x/` |

ชื่อไฟล์: `iq-x-<type>-YYYY-MM-DD-<slug>.md` — ดู `vault/03 Spaces/Multi-Agent/README.md`

---

## 📊 Monitoring Targets

### Primary Targets

| Account | Followers | Niche | Priority |
|---------|-----------|-------|----------|
| @blackshark0x | 6,848+ | เคล็ดลับ/ไลฟ์สไตล์ | 🔴 High |
| (Add more) | - | - | - |

### Niche Focus

- สุขภาพ/ความงาม
- ไลฟ์สไตล์
- เทคโนโลยี
- ความรัก/ความสัมพันธ์

---

## 🔧 Configuration

### Auth State
- Location: `~/x-auth.json`
- Source: Cookies exported from browser
- Refresh: Manual when expired

### Monitoring Schedule
- Cron: Every 3 hours (`0 */3 * * *`) - Bangkok timezone
- Script: `~/scripts/x-spy-blackshark.sh`
- Log: `~/logs/x-spy-blackshark.log`
- State: `~/.blackshark-last-check`

### Scout System
- **Tool 1:** Xpoz MCP Server (connected)
  - Command: `mcporter call xpoz.getTwitterPostsByKeywords`
  - Quota: Free tier 100K results/month
  - Config: `config/mcporter.json`
  - **Note:** ❌ ไม่มี filter by engagement — หา viral ยาก

- **Tool 2:** TwitterAPI.io (Better for viral hunting) ⭐
  - Endpoint: `https://api.twitterapi.io/twitter/tweet/advanced_search`
  - API Key: `new1_6a35b7e035724179b58402d268a3ea36`
  - Pricing: $0.15/1K tweets
  - **Key Feature:** `queryType=Top` — sort by engagement ✅
  - **Works:** หา viral posts ได้จริง (50K-1.1M views)

### ⚠️ Compliance Reference
**สิ่งที่ห้ามทำบน X:** `docs/X-AUTOMATION-DONT-DO.md`
- ห้าม auto-follow/unfollow
- ห้าม auto-like/retweet/reply
- ห้าม auto-DM
- ห้าม scraping โดยไม่ผ่าน API
- อ่านเต็มๆ ในไฟล์ด้านบน

### Obsidian Integration

**Vault Location:**
```
/root/.openclaw/obsidian/Onto-IQ/
```

**Important Files for X-Affiliate:**

| File | Path | Purpose |
|------|------|---------|
| MOC | `03 Spaces/Affiliate Marketing/Affiliate Marketing.md` | Master map หลัก |
| Viral Posts | `03 Spaces/Affiliate Marketing/X-Monitor/Viral Posts/` | โพสต์ไวรัลที่ scout พบ |
| Scout Reports | `03 Spaces/Affiliate Marketing/X-Monitor/Scout Reports/` | รายงานการ scout |
| Post Archive | `03 Spaces/Affiliate Marketing/X-Monitor/BlackShark/BlackShark - Post Archive.md` | เก็บโพสต์ที่ monitor ไป |
| System Doc | `03 Spaces/Affiliate Marketing/X-Monitor/BlackShark/X-Monitor System - BlackShark Tracking.md` | Architecture + Plan |
| Strategy | `03 Spaces/Affiliate Marketing/Strategy/Shopee and X and OpenClaw - Analysis.md` | Strategy analysis |

**วิธีใช้ Obsidian:**

1. **อ่านโน้ต:**
```bash
# ใช้ read tool
read "/root/.openclaw/obsidian/Onto-IQ/03 Spaces/Affiliate Marketing/Affiliate Marketing.md"
read "/root/.openclaw/obsidian/Onto-IQ/03 Spaces/Affiliate Marketing/X-Monitor/Viral Posts/Viral Posts Index.md"
read "/root/.openclaw/obsidian/Onto-IQ/03 Spaces/Affiliate Marketing/X-Monitor/Scout Reports/Scout Reports Index.md"
read "/root/.openclaw/obsidian/Onto-IQ/03 Spaces/Affiliate Marketing/X-Monitor/BlackShark/BlackShark - Post Archive.md"
```

2. **เขียน/แก้ไขโน้ต:**
```bash
# ใช้ write tool (ทับทั้งไฟล์) หรือ edit tool (แก้บางส่วน)
edit /root/.openclaw/obsidian/Onto-IQ/03 Spaces/Affiliate Marketing/X-Monitor/BlackShark/BlackShark - Post Archive.md
```

3. **ค้นหาใน Vault:**
```bash
# ใช้ memory_search (QMD)
memory_search query="BlackShark strategy"
```

4. **เพิ่ม Viral Post ใหม่:**
```markdown
# สร้างไฟล์ใหม่ใน: X-Monitor/Viral Posts/YYYY-MM-DD - [Description].md

## 📊 Post Details
| Field | Value |
|-------|-------|
| **URL** | https://x.com/... |
| **Author** | @username |
| **Views** | X |
| **Engagement** | Y likes, Z RT |

## 🎯 Analysis
- Why this matters: ...
- Audience: ...
- Affiliate opportunities: ...

## ⏱️ Action Items
- [ ] Watch 24h
- [ ] Draft quote
- [ ] Wait for engagement
```

**Sync:**
- Obsidian sync ผ่าน Syncthing + Tailscale
- Auto-commit ทุกชม. ไป GitHub
- Push ไป `git@github.com:phakkhaphong/Onto-IQ.git`

---

## 📁 File Structure

```
/root/.openclaw/workspace/x-affiliate/
├── SOUL.md           ← Agent personality
├── IDENTITY.md       ← Who am I
├── MEMORY.md         ← This file
├── x-auth.json       ← X login state
├── scripts/
│   └── x-monitor-blackshark.sh
├── screenshots/      ← Screenshot storage
├── logs/             ← Logs
└── memory/           ← Daily memory
```

---

## 💬 Communication Channel

**สื่อสารผ่าน Obsidian Vault** 📁

พี่เอกอ่าน/แก้ไขข้อมูลผ่าน Obsidian Vault ซึ่ง sync อยู่ — ไม่ต้องเปิด VPS

**สิ่งที่ควรอยู่ใน Vault:**
- ✅ Quote drafts
- ✅ Product lists
- ✅ Reports/summaries
- ✅ Templates
- ✅ Strategy docs
- ✅ Analysis

**สิ่งที่อยู่ใน Workspace (VPS):**
- Config files (api-keys, etc.)
- Scripts
- Logs
- Raw data

**เขียนไฟล์สำคัญไป Vault ก่อนเสมอ!**

---

## 📈 Metrics to Track

| Metric | Description |
|--------|-------------|
| Followers | Account growth |
| Engagement | Likes, retweets, replies |
| Post frequency | How often they post |
| Best posting times | When engagement peaks |
| Content types | Text, image, video, thread |
| Viral threshold | Posts with >10K views |

---

## 🎯 Success Criteria

- [ ] Detect viral posts within 2 hours
- [ ] Analyze patterns after 1 week
- [ ] Generate content templates after 2 weeks
- [ ] First affiliate link posted within 1 month

---

## 📅 Session Logs

- [[2026-03-18]] — Initial setup: X auth, monitoring script, workspace creation
- [[2026-03-19]] — Research: X automation compliance rules, created DON'T DO list
- [[2026-03-19]] — Xpoz integration: Connected MCP server, first scout test successful
- [[2026-03-19]] — **BlackShark Intel**: Received XResearch screenshots, confirmed XAgent Auto Quote v2
- [[2026-03-19]] — **TwitterAPI.io**: Setup complete, found 14+ viral posts (50K-1.1M views)
- [[2026-03-20]] — **✅ SETUP COMPLETE**: Shopee Affiliate registered, all configs/scripts/templates created
- [[2026-03-22]] — **🎯 WORKFLOW ESTABLISHED**: Value-first strategy, quote criteria defined, ready to post
- [[2026-03-22]] — **📊 MARKET CLUSTERING**: Analyzed Thai market, identified 5 clusters, prioritized targets

---

## 🎯 X-Affiliate Workflow (Established 2026-03-22)

### Phase 1: Value-First Quote
```
✅ Quote viral post (Thai, personal account)
✅ Add educational value (tips, experience)
❌ NO affiliate links
❌ NO sales intent
```

### Phase 2: Monitor (24-48h)
```
✅ Check views, likes, replies
✅ Look for questions
✅ Wait for organic interest
```

### Phase 3: Convert (If Asked)
```
✅ Reply: "ทักมาได้ครับ 👍"
✅ DM → Send affiliate links
✅ Recommend products (genuine)
```

### Quote Target Criteria
| ✅ Quote | ❌ Avoid |
|----------|----------|
| Personal accounts | Business accounts |
| Thai content | Brand accounts |
| 50K+ views | Promotional content |
| Genuine reviews | Competitors |

**Examples:**
- ✅ @jjdoesitwork (2.2M views) — Personal reviewer
- ❌ @skinxthailand — Business (SkinX app)

**Full details:** `memory/2026-03-22.md`

---

## 🚀 Quick Start Tasks

### Task 1: Scout Viral Posts (via Xpoz)
```bash
# Search by keywords
mcporter call xpoz.getTwitterPostsByKeywords query='สุขภาพ OR ความงาม OR เคล็ดลับ' limit=20

# Get posts from specific user
mcporter call xpoz.getTwitterPostsByAuthor username='blackshark0x' limit=10

# Get user profile
mcporter call xpoz.getTwitterUser identifier='blackshark0x' identifierType='username'
```

### Task 2: Read Latest Archive
```bash
# Read the post archive
read /root/.openclaw/obsidian/Onto-IQ/03 Spaces/Affiliate Marketing/X-Monitor/BlackShark/BlackShark - Post Archive.md
```

### Task 3: Analyze a Post
When you find a viral post:
1. Read the archive
2. Extract pattern
3. Update MEMORY.md with new insight
4. Alert พี่เอก via Telegram

### Task 4: Update Archive
After monitoring:
```bash
# Append new data to archive
edit /root/.openclaw/obsidian/Onto-IQ/03 Spaces/Affiliate Marketing/X-Monitor/BlackShark/BlackShark - Post Archive.md
```

---

## 📝 Writing to Obsidian

**เมื่อเจอโพสต์น่าสนใจ → เพิ่มใน Archive:**

```markdown
### Post #N - YYYY-MM-DD HH:MM

**URL:** https://x.com/blackshark0x/status/...
**Engagement:** 
- Views: X
- Likes: Y
- Replies: Z
- Reposts: W

**Content:**
> (ใส่ content ตรงนี้)

**Analysis:**
- Pattern: [bullet/header/personal]
- Niche: [health/beauty/lifestyle]
- Opportunity: [why this matters]
- Shopee products: [suggested products]

**Action:**
- [ ] Watch for 24h
- [ ] Check replies for questions
- [ ] Draft quote tweet
```

---

## ⚠️ Important Notes

1. **อย่าลืมอ่าน SOUL.md** — มี strategy และ boundaries
2. **อย่าลืมใช้ Obsidian** — เก็บข้อมูลที่นั่น
3. **Alert พี่เอก** — เมื่อเจอโพสต์น่าสนใจ
4. **Commit ทุกครั้ง** — git commit หลังแก้ไข

---

*Created: 2026-03-18*
*By: TARS (main agent)*

---

## 📅 Updates

- **[[2026-03-18]]** — Reorganized Obsidian structure: Moved files from `02 Cards/Ideas/` to `03 Spaces/Affiliate Marketing/`
- **[[2026-03-18]]** — **🔥 MAJOR DISCOVERY**: Reverse engineered BlackShark's XResearch Bot system (confidential)
- **[[2026-03-18]]** — **🚀 X-RESEARCH ACTIVE**: Created viral post scout system (runs every 2 hours) — ต้องหาโพสต์ไวรัลก่อน แล้วค่อยหาสินค้า ไม่ใช่หาสินค้าก่อนแล้วรอโพสต์ (documented in SOUL.md)
- **[[2026-03-19]]** — **🐦 BLACKSHARK INTEL**: Received XResearch Bot screenshots — confirmed 800K threshold, AI Analysis ON, 10 Promotion Sets
- **[[2026-03-19]]** — **🔥 TWITTERAPI.io SUCCESS**: Found 14+ viral posts (50K-1.1M views) — better than Xpoz for engagement sort
- **[[2026-03-19]]** — **🎯 TOP 3 VIRAL POSTS**: @GailBlog (beauty 82K), @dn_md_ (health 164K), @ktyswni (lifestyle 580K)
- **[[2026-03-19]]** — **✅ SETUP COMPLETE**: Shopee Affiliate registered, all configs/scripts/templates created
- **[[2026-03-20]]** — X-Monitor BlackShark cron moved from main → x-affiliate (isolated, MiniMax-M2.5)

---

## 🎓 Lessons Learned

### 2026-03-19: Xpoz vs TwitterAPI.io
**ปัญหา:** Xpoz ไม่มี engagement sort
**แก้ไข:** ใช้ TwitterAPI.io แทน — ได้ 14+ viral posts (50K-1.1M views)
**กฎ:** Test multiple APIs before committing to one

### 2026-03-18: หาสินค้าก่อน vs หาโพสต์ก่อน
**ปัญหา:** คิดว่าต้องหาสินค้าก่อน แล้วรอโพสต์
**แก้ไข:** กลับกัน — หาโพสต์ไวรัลก่อน แล้วค่อยหาสินค้าที่ตรง
**กฎ:** Viral content first → products second
— หาโพสต์ไวรัลก่อน แล้วค่อยหาสินค้าที่ตรง
**กฎ:** Viral content first → products second
