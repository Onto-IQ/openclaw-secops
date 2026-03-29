# คู่มือตั้งค่า Telegram — Onto-IQ Command Center

เอกสารนี้สอนตั้ง **กลุ่ม Forum ห้องเดียว + บอทหลัก (main)** ให้แต่ละห้องไปที่ agent ต่างกัน ตามแผน IQ-Radar / Content-Studio / Money-Hub / TikTok-Lab

อ้างอิงเอกสาร OpenClaw: [Telegram channel — Forum topics](https://docs.openclaw.ai/channels/telegram) (per-topic `agentId`)

---

## แนวทางที่แนะนำ (บอทเดียวในกลุ่ม Forum)

1. ใช้บอท **`channels.telegram.accounts.main`** (บอทหลัก) เป็น bot เดียวในกลุ่ม Command Center  
2. **อย่า**ใส่บอท `iq-x`, `finance`, `knowledge-architect` ในกลุ่มเดียวกันถ้าไม่จำเป็น — จะได้ไม่สับสนเรื่อง routing และ token  
3. งาน Money-Hub ที่เคยผูกบอท `iq-x` แยก ถ้าย้ายมา Forum แล้ว ข้อความใน Money-Hub จะไป agent `iq-x` ผ่าน **`topics.*.agentId`** ไม่ใช่ผ่าน binding ของบอทแยก

---

## ขั้นตอนบน Telegram

1. สร้าง **Supergroup** แล้วเปิดเป็น **Topics** (Forum)  
2. สร้างหัวข้อ (Topics) อย่างน้อย 4 ห้อง:
   - **IQ-Radar** → agent `iq-scout`
   - **Content-Studio** → agent `iq-editor`
   - **Money-Hub** → agent `iq-x`
   - **TikTok-Lab** → agent `iq-social`
3. (ทางเลือก) **IQ-Deep-Dive** → agent `iq-analyst` ถ้าต้องการคุยกับ analyst ใน Telegram โดยตรง  
4. เชิญบอท **main** เข้ากลุ่ม ให้สิทธิ์อ่านข้อความ  
5. ใน [@BotFather](https://t.me/BotFather) ตั้ง `/setjoingroups` **Enable** สำหรับบอท main (ถ้ายังไม่เปิด)

---

## หา Group Chat ID (ค่าลบ เช่น `-1001234567890`)

- ส่งข้อความในกลุ่ม แล้วดู log: `openclaw logs --follow` (หา `chat.id`)  
- หรือ forward ข้อความจากกลุ่มไปที่ `@userinfobot` / `@getidsbot`  
- หรือใช้ Bot API `getUpdates` หลังมีข้อความเข้าบอท

---

## หา Topic Thread ID (`message_thread_id`)

- ในกลุ่ม Forum แต่ละหัวข้อมีเลข thread ต่างกัน (ไม่ใช่ชื่อหัวข้อ)  
- วิธีที่ใช้บ่อย: โพสต์ทดสอบในหัวข้อนั้น แล้วดูใน `openclaw logs --follow` หรือ payload จาก Bot API  
- **General topic** มักเป็น thread id `1` (พิเศษตามเอกสาร OpenClaw — ส่งข้อความบางแบบไม่ใส่ thread id)

เก็บ mapping เป็นรายการ เช่น:

| ห้อง (ชื่อใน Telegram) | thread id | agentId     |
|------------------------|-----------|-------------|
| IQ-Radar               | (ใส่เลข)  | `iq-scout`  |
| Content-Studio       | (ใส่เลข)  | `iq-editor` |
| Money-Hub              | (ใส่เลข)  | `iq-x`      |
| TikTok-Lab             | (ใส่เลข)  | `iq-social` |

---

## ใส่ใน `openclaw.json`

นำค่าไปใส่ใต้ **`channels.telegram`** คีย์ **`groups`** (ระดับเดียวกับ `accounts`):

```json
"groups": {
  "-100YOUR_GROUP_ID_HERE": {
    "groupPolicy": "open",
    "requireMention": false,
    "topics": {
      "THREAD_ID_IQ_RADAR": { "agentId": "iq-scout" },
      "THREAD_ID_CONTENT_STUDIO": { "agentId": "iq-editor" },
      "THREAD_ID_MONEY_HUB": { "agentId": "iq-x" },
      "THREAD_ID_TIKTOK_LAB": { "agentId": "iq-social" }
    }
  }
}
```

- แทน `-100YOUR_GROUP_ID_HERE` ด้วย chat id จริง (สตริง)  
- แทน `THREAD_ID_*` ด้วยเลข thread จริง (สตริงของตัวเลข เช่น `"12"`)  
- ถ้าต้องการให้เฉพาะคุณในกลุ่มคุยได้ ให้เปลี่ยนเป็น `groupPolicy: "allowlist"` และใส่ `allowFrom: ["1605360844"]` (ตัวอย่าง user id)

ไฟล์ตัวอย่าง merge แยกไว้ที่: [`/root/openclaw/config-snippets/telegram-forum-groups.json`](/root/openclaw/config-snippets/telegram-forum-groups.json)

---

## หลังแก้ config

```bash
openclaw gateway restart
openclaw doctor
```

ทดสอบทีละห้อง: ส่งข้อความในแต่ละ topic แล้วดูว่า agent ที่ตอบตรงกับ `agentId` หรือไม่

---

## เรื่อง `bindings` เดิม

- `bindings` แบบ `accountId: main` / `iq-x` ยังใช้สำหรับ **DM และกลุ่มที่ไม่ได้กำหนดใน `groups.topics`**  
- ข้อความใน Forum ที่อยู่ใต้ `channels.telegram.groups.<id>.topics.<threadId>.agentId` จะถูกจัด routing ตาม topic **ก่อน** (ตามลำดับความสำคัญในเอกสาร OpenClaw)

---

## คำสั่งที่มีประโยชน์

```bash
openclaw directory groups list --channel telegram --account main
openclaw agents list --bindings
openclaw channels status --probe
```

หาก `groups list` ว่าง: ให้มีข้อความเข้าบอท main ในกลุ่มก่อน หรือตรวจว่า main token ถูกต้องและบอทอยู่ในกลุ่มแล้ว

---

## แก้ `gateway token mismatch` (CLI โหลด gateway ไม่ได้)

ให้ค่า **`OPENCLAW_GATEWAY_TOKEN`** ตรงกันทั้งสามที่:

1. `gateway.auth.token` ใน `~/.openclaw/openclaw.json`  
2. `~/.openclaw/.env` (บรรทัด `OPENCLAW_GATEWAY_TOKEN=...`)  
3. `Environment=OPENCLAW_GATEWAY_TOKEN=...` ใน `~/.config/systemd/user/openclaw-gateway.service` (ถ้าใช้ systemd user)

จากนั้น:

```bash
systemctl --user daemon-reload
systemctl --user restart openclaw-gateway.service
openclaw channels status --probe
```

หรือรัน `openclaw gateway install --force` แล้วตรวจว่า `.env` ยังตรงกับ `openclaw.json` อยู่

---

## Obsidian workflow (สั้นๆ)

- Editor อ่านแนวทางใน vault ผ่าน symlink `vault` → ใช้โฟลเดอร์ที่ตกลง เช่น `vault/Strategy`  
- ลด race: ตั้งชื่อไฟล์แยกตาม agent เช่น `iq-scout-trend-YYYY-MM-DD.md` (สอดคล้อง [Headless Sync](https://obsidian.md/help/sync/headless) + [Obsidian CLI](https://obsidian.md/help/cli))
