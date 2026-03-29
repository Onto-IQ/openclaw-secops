# TradingView (Playwright scrapers)

สคริปต์ Node เปิด Chromium headless ไปหน้า [TradingView Ideas](https://www.tradingview.com/ideas/) แล้วพิมพ์ผลลง stdout

## รัน

จาก root ของ `agents/iq-trade/` (ให้ `node_modules/playwright` อยู่ระดับเดียวกับ `package.json`):

```bash
cd /root/.openclaw/workspace/finance
npm install   # ครั้งแรก
npm run tv:scraper
npm run tv:ideas
npm run tv:final
npm run tv:debug
# หรือ: node scripts/tradingview/scraper.js ฯลฯ
```

Chromium path ในโค้ดตั้งเป็น `/snap/bin/chromium` — ถ้าเครื่องไม่มีให้แก้ `executablePath` ในแต่ละไฟล์หรือลบบรรทัดนั้นให้ Playwright ใช้ browser ที่ติดตั้งเอง

| ไฟล์ | หมายเหตุสั้นๆ |
|------|----------------|
| `scraper.js` | ทดสอบดึง card คร่าวๆ |
| `tv_ideas.js` | ดึงการ์ดจาก selector class |
| `tv_final.js` | ขูดจาก `innerText` + แยกบรรทัด |
| `tv_debug.js` | ดีบัก DOM / ความยาว HTML |

สแนปหน้าจอตัวอย่าง (ถ้ามี) อยู่ที่ [`../../docs/screenshots/`](../docs/screenshots/)
