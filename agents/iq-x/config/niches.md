# X-Affiliate Niches Configuration

## 📊 Niches to Monitor (10 Focus Areas)

Based on BlackShark's 10 Promotion Sets + our strengths:

---

### 🥇 Tier 1: High Priority (Monitor Daily)

| # | Niche | Keywords (Thai) | Keywords (English) | Shopee Categories |
|---|-------|-----------------|-------------------|-------------------|
| **1** | **Health/Beauty** | สุขภาพ, ความงาม, ผิว, สิว, ผม, อาการณ์ | health, beauty, skin, acne, hair | สุขภาพและความงาม, สกินแคร์ |
| **2** | **Lifestyle** | ไลฟ์สไตล์, เทคนิค, เคล็ดลับ, ทริค | lifestyle, tips, tricks, hack | หมวดหมู่ทั่วไป, เครื่องใช้ไฟฟ้า |
| **3** | **Tech/Gadgets** | เทคโนโลยี, แก็ตเจ็ต, มือถือ, คอม | tech, gadgets, phone, laptop | เทคโนโลยี, อุปกรณ์อิเล็กทรอนิกส์ |
| **4** | **Food/Cooking** | อาหาร, ทำอาหาร, สูตร, ร้านอาหาร | food, cooking, recipe, restaurant | อาหารและเครื่องดื่ม, ขนมขบเคี้ยว |
| **5** | **Travel** | ท่องเที่ยว, โรงแรม, สายการบิน, เดินทาง | travel, hotel, airline, trip | ท่องเที่ยว, กระเป๋า, อุปกรณ์เดินทาง |

---

### 🥈 Tier 2: Medium Priority (Monitor 2-3x/week)

| # | Niche | Keywords (Thai) | Keywords (English) | Shopee Categories |
|---|-------|-----------------|-------------------|-------------------|
| **6** | **Entertainment** | คอนเสิร์ต, ดนตรี, หนัง, ซีรีส์, แฟนคลับ | concert, music, movie, series, fan | บันเทิง, ของสะสม, ของที่ระลึก |
| **7** | **Fashion** | แฟชั่น, เสื้อผ้า, สไตล์, ชุด | fashion, clothes, style, outfit | แฟชั่น, เสื้อผ้า, รองเท้า |
| **8** | **Fitness** | ออกกำลังกาย, ฟิตเนส, ลดน้ำหนัก, กล้าม | fitness, workout, weight loss, muscle | กีฬาและกิจกรรมกลางแจ้ง, อุปกรณ์ออกกำลังกาย |

---

### 🥉 Tier 3: Niche Specific (Monitor Weekly)

| # | Niche | Keywords (Thai) | Keywords (English) | Shopee Categories |
|---|-------|-----------------|-------------------|-------------------|
| **9** | **Pet Care** | สัตว์เลี้ยง, สุนัข, แมว, อาหารสัตว์ | pet, dog, cat, pet food | สัตว์เลี้ยง, อาหารสัตว์ |
| **10** | **Home/Living** | บ้าน, ตกแต่ง, ออกแบบ, พักผ่อน | home, decor, design, relax | บ้านและสวน, เฟอร์นิเจอร์, ของตกแต่งบ้าน |

---

## 🎯 Xpoz Query Templates

### Tier 1 (Daily)
```bash
# Health/Beauty
mcporter call xpoz.getTwitterPostsByKeywords query='สุขภาพ OR ความงาม OR ผิว OR สิว' limit=50

# Lifestyle
mcporter call xpoz.getTwitterPostsByKeywords query='ไลฟ์สไตล์ OR เทคนิค OR เคล็ดลับ OR ทริค' limit=50

# Tech
mcporter call xpoz.getTwitterPostsByKeywords query='เทคโนโลยี OR แก็ตเจ็ต OR มือถือ OR คอม' limit=50

# Food
mcporter call xpoz.getTwitterPostsByKeywords query='อาหาร OR ทำอาหาร OR สูตร OR ร้านอาหาร' limit=50

# Travel
mcporter call xpoz.getTwitterPostsByKeywords query='ท่องเที่ยว OR โรงแรม OR สายการบิน OR เดินทาง' limit=50
```

### Tier 2 (2-3x/week)
```bash
# Entertainment
mcporter call xpoz.getTwitterPostsByKeywords query='คอนเสิร์ต OR ดนตรี OR หนัง OR ซีรีส์' limit=30

# Fashion
mcporter call xpoz.getTwitterPostsByKeywords query='แฟชั่น OR เสื้อผ้า OR สไตล์ OR ชุด' limit=30

# Fitness
mcporter call xpoz.getTwitterPostsByKeywords query='ออกกำลังกาย OR ฟิตเนส OR ลดน้ำหนัก OR กล้าม' limit=30
```

### Tier 3 (Weekly)
```bash
# Pet Care
mcporter call xpoz.getTwitterPostsByKeywords query='สัตว์เลี้ยง OR สุนัข OR แมว OR อาหารสัตว์' limit=20

# Home/Living
mcporter call xpoz.getTwitterPostsByKeywords query='บ้าน OR ตกแต่ง OR ออกแบบ OR พักผ่อน' limit=20
```

---

## 📊 Monitoring Schedule

| Day | Tier 1 | Tier 2 | Tier 3 |
|-----|--------|--------|--------|
| Monday | ✅ | - | - |
| Tuesday | ✅ | ✅ | - |
| Wednesday | ✅ | - | - |
| Thursday | ✅ | ✅ | - |
| Friday | ✅ | - | ✅ |
| Saturday | ✅ | ✅ | - |
| Sunday | ✅ | - | - |

**Total:** ~350 posts scanned per week

---

## 🎯 Quality Filter Criteria

After finding posts, apply these filters:

### ✅ Pass (ให้ผ่าน)
- Impression Count ≥ 100,000 (100K+)
- Relevant to niche
- Positive/neutral sentiment
- No spam/ads
- Engagement rate > 0.1%

### ❌ Skip (ไม่ผ่าน)
- Impression Count < 100,000
- Irrelevant to niche
- Negative sentiment
- Spam/promotional
- Already has affiliate links
- Controversial/sensitive topics

---

## 📁 Obsidian Tags

Each niche has tags in Obsidian:

| Niche | Tags |
|-------|------|
| Health/Beauty | `#สุขภาพ` `#ความงาม` `#สกินแคร์` |
| Lifestyle | `#ไลฟ์สไตล์` `#เทคนิค` `#เคล็ดลับ` |
| Tech | `#เทคโนโลยี` `#แก็ตเจ็ต` `#มือถือ` |
| Food | `#อาหาร` `#สูตร` `#ร้านอาหาร` |
| Travel | `#ท่องเที่ยว` `#โรงแรม` `#เดินทาง` |
| Entertainment | `#คอนเสิร์ต` `#บันเทิง` `#แฟนคลับ` |
| Fashion | `#แฟชั่น` `#เสื้อผ้า` `#สไตล์` |
| Fitness | `#ออกกำลังกาย` `#ฟิตเนส` `#ลดน้ำหนัก` |
| Pet | `#สัตว์เลี้ยง` `#สุนัข` `#แมว` |
| Home | `#บ้าน` `#ตกแต่ง` `#พักผ่อน` |

---

*Created: 2026-03-19*
*By: X-Affiliate Agent*
