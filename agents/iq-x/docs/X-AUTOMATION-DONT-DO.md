---
date: "[[2026-03-19]]"
tags:
  - "#X"
  - "#Twitter"
  - "#Automation"
  - "#Compliance"
  - "#RedFlags"
---

# 🚫 X/Twitter Automation - DON'T DO List

_สรุปสิ่งที่ห้ามทำบน X/Twitter จากการ research community (2025-2026)_

**Source:** [OpenTweet Blog](https://opentweet.io/blog/twitter-automation-rules-2026), Reddit r/automation, Dev.to

---

## ❌ RED FLAGS - โดน Ban ทันที

### 1. Automated Following/Unfollowing
| การกระทำ | ผลลัพธ์ |
|---------|---------|
| Auto follow accounts | 🚫 Ban |
| Auto unfollow accounts | 🚫 Ban |
| Follow-unfollow trick (follow รอ follow-back แล้ว unfollow) | 🚫 Ban |
| Follow หลาย account ในเวลาสั้น | 🚫 Ban |

**ไม่สำคัญว่าทำช้าแค่ไหน — ทำอัตโนมัติ = ผิดกฎ**

---

### 2. Automated Engagement (Like/Retweet/Reply)
| การกระทำ | ผลลัพธ์ |
|---------|---------|
| Auto-like tweets ตาม hashtag/account | 🚫 Ban |
| Auto-retweet ตาม keywords | 🚫 Ban |
| Auto-reply ตาม trigger | 🚫 Ban |
| Engagement pods (แลก like กัน) | 🚫 Ban |
| Bookmark automation | ⚠️ ความเสี่ยงสูง |

**X ตรวจจับได้ดีมาก:**
- Timing patterns ไม่เป็นมนุษย์
- Like ทันทีหลังโพสต์ (ยังไม่ทันอ่าน)
- Like 200 tweets ใน 10 นาที

---

### 3. Automated Direct Messages (DM)
| การกระทำ | ผลลัพธ์ |
|---------|---------|
| Auto-DM เมื่อมีคน follow | 🚫 Ban |
| Bulk DMs ส่งโปรโมชัน | 🚫 Ban |
| Cold outreach DMs แบบ automation | 🚫 Ban |

**"Thanks for following! Check out my product" → ผิดกฎทันที**

---

### 4. Scraping Without Authorization
| การกระทำ | ผลลัพธ์ |
|---------|---------|
| Crawl X ดึงข้อมูลโดยไม่ผ่าน API | ⚠️ ToS violation |
| Extract tweets โดยไม่ใช้ official API | ⚠️ X ฟ้องได้ |
| ดึง follower lists โดย automation | ⚠️ ผิดกฎ |
| ใช้ scraper ดึง engagement metrics | ⚠️ เสี่ยงสูง |

**X ฟ้อง scrapers จริงตั้งแต่ 2023**

---

### 5. Coordinated Inauthentic Behavior
| การกระทำ | ผลลัพธ์ |
|---------|---------|
| Post เนื้อหาเดียวกันหลาย account | 🚫 Ban |
| Reply networks (account ตอบกันเอง) | 🚫 Ban |
| Retweet rings | 🚫 Ban |
| ซื้อ followers/likes | 🚫 Ban |
| สร้าง account มา amplify account อื่น | 🚫 Ban |

**แม้เป็นเจ้าของทุก account — ผิดกฎ**

---

### 6. Spam & Manipulation
| การกระทำ | ผลลัพธ์ |
|---------|---------|
| Post link เดียวกันซ้ำๆ | 🚫 Spam flag |
| Mention คนที่ไม่ได้ขอ | 🚫 Spam |
| ใช้ trending hashtag กับเนื้อหาไม่เกี่ยวข้อง | 🚫 Manipulation |
| Evade blocks/mutes ด้วย alt account | 🚫 Ban ถาวร |

---

## ⚠️ GRAY AREA - เสี่ยงสูง

### AI-Generated Content
| ทำได้ ✅ | ห้าม ❌ |
|---------|---------|
| ใช้ AI เขียน tweet | สร้าง AI persona ปลอมตัวเป็นคน |
| Post AI content โดยไม่ต้องบอก | Volume สูงเกิน (50 tweets/วัน) |
| Edit AI output ให้มี voice ตัวเอง | Coordinated AI bot networks |
| 2-5 tweets/วัน (normal) | 30+ tweets/วัน (flagged) |

---

## 📊 Rate Limits - เกินได้ แต่อย่าบ่อย

| Action | Free Account | X Premium | X Premium+ |
|--------|--------------|-----------|------------|
| Tweets/day | 2,400 | 2,400 | 2,400 |
| DMs/day | 500 | 1,000 | 2,000 |
| Follows/day | 400 | 400 | 400 |
| Likes/day | 1,000 | 1,000 | 1,000 |

**Hit rate limit ≠ Ban** (แค่ lockout ชั่วคราว)
**แต่ hammer rate limit บ่อย → trigger manual review**

---

## 🎯 Enforcement Hierarchy (อันดับการลงโทษ)

```
1. Temporary Limitation → สูญเสียบางฟีเจอร์ (follow/DM)
2. Locked Account → ต้อง verify (phone/email)
3. Temporary Suspension → ปิด 7-30 วัน
4. Permanent Suspension → บัญชีหาย อุทธรณ์ยาก
```

**อันดับความเสี่ยงสูง:**
1. Automated engagement → โดน ban บ่อยสุด
2. Coordinated behavior → detect ได้ดีขึ้นมาก
3. Spam → ขึ้นอยู่กับรูปแบบ

---

## ✅ SAFE PRACTICES - ทำได้

| ✅ ทำได้ | หมายเหตุ |
|---------|---------|
| Schedule original content | ใช้ OAuth authorized tool |
| Post ผ่าน app ที่ authorized | Buffer, Hootsuite, OpenTweet |
| Auto-share เนื้อหาตัวเอง | RSS-to-Twitter, blog post |
| API-based posting (within limits) | ใช้ official API |
| Bot account (with disclosure) | ต้อง label ชัดเจนในชีวภาพ |

---

## 🔧 Technical Red Flags

### VPS/Automation Detection
| สัญญาณที่ X ตรวจจับ | ผลลัพธ์ |
|---------------------|---------|
| Data Center IP (ไม่ใช่ Residential) | Session หมดเร็ว, โดน challenge |
| Headless browser 100% | Detect ง่าย |
| No human delays | Bot pattern |
| Same fingerprint ซ้ำๆ | Block ได้ |
| Cookie refresh ไม่สม่ำเสมอ | Redirect ไป login |

---

## 💡 Golden Rule

> **Automate CONTENT CREATION and SCHEDULING — Never ENGAGEMENT**

- ✅ Generate tweets with AI
- ✅ Schedule posts
- ✅ Auto-post from your own content
- ❌ NEVER auto-like, follow, retweet, reply, DM

---

## 📚 References

1. [OpenTweet - Twitter Automation Rules 2026](https://opentweet.io/blog/twitter-automation-rules-2026)
2. Reddit r/automation - "How I automated posting across 4 social media platforms"
3. Dev.to - "From API Access to Automation Blocks: My Twitter (X) Learning Day"
4. [Xpoz - Best Twitter API Alternatives 2026](https://www.xpoz.ai/blog/comparisons/best-twitter-api-alternatives-2026/)

---

*Created: 2026-03-19*
*By: X-Affiliate Agent*
*Purpose: Compliance reference for affiliate marketing automation*
