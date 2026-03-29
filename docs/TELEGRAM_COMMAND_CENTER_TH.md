# คู่มือตั้งค่า Telegram — Onto-IQ Command Center

เอกสารนี้สอนตั้ง **กลุ่ม Forum ห้องเดียว + บอทหลัก (main)** ให้แต่ละห้องไปที่ agent ต่างกัน ตามแผน IQ-Radar / Content-Studio / Money-Hub / TikTok-Lab

**กู้คืน / แก้ routing ผิด:** ใช้เช็กลิสต์ [`TELEGRAM_FORUM_RECOVERY_TH.md`](TELEGRAM_FORUM_RECOVERY_TH.md) (ปัญหา “topic แล้วยัง main ตอบ”, gateway, thread id)

อ้างอิงเอกสาร OpenClaw: [Telegram channel — Forum topics](https://docs.openclaw.ai/channels/telegram) (per-topic `agentId`)

---

## กลุ่ม Command Center คืออะไร?

**คำจำกัดความ:** กลุ่ม **Command Center** คือ **กลุ่ม Telegram แบบ Forum (มี Topics) กลุ่มเดียว** ที่ใช้เป็นศูนย์บัญชาการงาน **Onto-IQ** บนมือถือหรือเดสก์ท็อป — คุณและทีม (ถ้ามี) เข้าไป **สั่งงาน / อนุมัติ / ติดตาม** แต่ละขั้นของสายคอนเทนต์ (ข่าวเทรนด์ → กลยุทธ์ → เงิน/X → โซเชียล/TikTok) โดยไม่ต้องสลับไปหลายแชทคนละบอทให้งง

**มันคืออะไรในเชิงเทคนิค**

| องค์ประกอบ | รายละเอียด |
|------------|-------------|
| **ที่อยู่** | Supergroup บน Telegram ที่เปิด **Topics** (โหมด Forum) |
| **สมาชิกหลัก** | คุณ (เจ้าของ workflow), อาจเชิญทีมงานที่ไว้ใจได้, และ **บอท OpenClaw บัญชี `main`** (แนะนำให้มีบอทเดียวในกลุ่มนี้) |
| **ห้องย่อย (Topics)** | ไม่ใช่กลุ่มย่อยแยกกัน — เป็นหัวข้อใน Forum เดียวกัน แต่ละหัวข้อมี **thread id** เป็นของตัวเอง |
| **การเชื่อมกับ AI** | ใน `openclaw.json` ใส่ `channels.telegram.groups.<groupId>.topics.<threadId>.agentId` เพื่อบอกว่า **ข้อความใน thread นั้นให้ส่งเข้า agent ไหน** |

**มันไม่ใช่อะไรบ้าง (กันความเข้าใจผิด)**

- **ไม่ใช่ที่เก็บความรู้หลัก** — ความรู้และ Brand Voice อยู่ที่ **Obsidian vault** (`/root/obsidian/Onto-IQ`); Telegram เป็นแค่ช่องสนทนา  
- **ไม่ใช่โฟลเดอร์ในเซิร์ฟเวอร์** — ชื่อ “Command Center” เป็นชื่อเรียก workflow เท่านั้น จะตั้งชื่อกลุ่มใน Telegram ว่า “Onto-IQ HQ” หรือ “Command Center” ก็ได้  
- **ไม่ได้แทนที่บอทอื่นทั้งหมด** — บอท **iq-trade** (เดิมชื่อ finance), **knowledge-architect**, **iq-x** (DM แยก) ยังใช้ได้ตามเดิมสำหรับงานอื่น; กลุ่มนี้โฟกัสเฉพาะ **สาย Onto-IQ แบบหลายห้องในที่เดียว**  
- **ไม่ใช่การที่ agent คุยกันเองในแชท** — แต่ละ topic ไปคนละ session; การประสานทำผ่าน **vault / คำสั่งคุณ / agentToAgent** (อธิบายในหัวข้อถัดไป)

**ทำไมถึงออกแบบแบบนี้**

1. **Semantic ชัด** — เข้ากลุ่มเดียว แต่รู้ว่า “ห้อง Radar = ล่าข่าว”, “ห้อง Studio = ตรวจร่าง/อนุมัติ” ไม่ปนกับแชทส่วนตัว  
2. **แจ้งเตือนรวมศูนย์** — mute/unmute หรือ pin ได้ตามหัวข้อ  
3. **ลดจำนวนบอทในกลุ่มเดียวกัน** — ลดโอกาสส่งผิดบอทหรือ routing ผิด  
4. **สอดคล้อง OpenClaw** — ใช้ฟีเจอร์ forum topic → `agentId` ตามเอกสารทางการ

**ตัวอย่างวันทำงาน (ภาพรวม)**

1. เช้า: เปิดหัวข้อ **IQ-Radar** — สั่ง `iq-scout` ให้สแกนเทรนด์ / RSS  
2. ได้มุมแล้ว: ไปหัวข้อ **Content-Studio** — สั่ง `iq-editor` ให้ร่าง 3 แนวทาง (X / FB / TikTok) อิง vault  
3. คุณอนุมัติใน Studio  
4. ไป **Money-Hub** ให้ `iq-x` ช่วยมุม quote + affiliate หรือ **TikTok-Lab** ให้ `iq-social` ร่างสคริปต์ + แจ้งให้คุณไปถ่ายคลิป

**ความปลอดภัย / การเข้าถึง**

- กลุ่มนี้มักมี **ข้อมูลเชิงกลยุทธ์และร่างโพสต์** — ตั้ง `groupPolicy` / `allowFrom` ใน `channels.telegram.groups` ให้เหมาะกับทีม (เปิดเฉพาะคนที่ไว้ใจ หรือบังคับ mention บอท)  
- อย่าใส่ secret ระดับ production (รหัส API ฯลฯ) ลงในแชท — เก็บใน env / vault ตามแยกหน้าที่

---

## แต่ละ Topic มี Agent คนละตัว — แล้วมันจะคุยกันยังไง?

**สิ่งที่ Forum ทำ:** แยก **ทางเข้า Telegram** เท่านั้น — ข้อความใน thread ไหน ระบบจะส่งเข้า **session ของ agent ตัวนั้น** ไม่ได้ทำให้ agent หลายตัว “อยู่ห้องเดียวกัน” หรือเห็นข้อความห้องอื่นโดยอัตโนมัติ

ดังนั้น **ไม่มีการสนทนาระหว่าง agent ผ่าน Telegram โดยตรง** เหมือนคนแชทกลุ่มเดียวกัน แต่มี **หลายช่องทางประสานงาน** ดังนี้:

| ช่องทาง | ใครเป็นคนประสาน | อธิบายสั้นๆ |
|--------|------------------|-------------|
| **1. Vault ร่วม (Onto-IQ)** | ไม่ต้องมีใครพิมพ์ต่อ | ตัวอย่าง: `iq-scout` เขียน `iq-scout-trend-2026-03-29.md` ลง `vault/` → `iq-editor` อ่านไฟล์เดียวกันผ่าน symlink `vault` — เป็น “กระดานถาวร” มากกว่าแชท |
| **2. คุณ (บอส) สลับห้อง** | มนุษย์ | คุยใน **IQ-Radar** ให้ Scout สรุป → ไปพิมพ์ใน **Content-Studio** ว่า “ใช้รายงานล่าสุดจาก Radar ทำ 3 แนวทาง” — ชัดที่สุดสำหรับ approval |
| **3. Agent-to-agent (OpenClaw)** | ตัว model + เครื่องมือ | ใน session ของ agent หนึ่ง (เช่น `iq-editor`) ถ้าเปิด `tools.agentToAgent` และ model เลือกใช้เครื่องมือส่งข้อความไป agent อื่นได้ — **ไม่เกิดจาก Telegram** แต่เกิดจาก gateway |
| **4. คำสั่งเดียวในห้องเดียว** | มนุษย์ | ใช้ห้อง **Content-Studio** เป็นศูนย์กลาง: สั่ง Editor ให้ “ไปดึง/สรุปจาก Scout หรือ Analyst ผ่าน A2A หรือจาก vault” โดยไม่ต้องเปิดหลายห้องพร้อมกัน |

แนวคิดง่ายๆ: **Topic = หน้าที่ของห้อง + ใครตอบใน Telegram** — **การทำงานเป็นทีม = Vault + คำสั่งของคุณ + (ทางเลือก) A2A ใน OpenClaw**

```mermaid
flowchart TB
  subgraph tg [Telegram Forum]
    R[IQ-Radar]
    S[Content-Studio]
    M[Money-Hub]
    T[TikTok-Lab]
  end
  Scout[iq-scout session]
  Editor[iq-editor session]
  X[iq-x session]
  Social[iq-social session]
  Vault[(Obsidian vault)]
  R --> Scout
  S --> Editor
  M --> X
  T --> Social
  Scout -->|"เขียนไฟล์"| Vault
  Editor -->|"อ่านไฟล์"| Vault
  Editor -.->|"agentToAgent ถ้า model เรียก"| Scout
```

---

## แนวทางที่แนะนำ (บอทเดียวในกลุ่ม Forum)

1. ใช้บอท **`channels.telegram.accounts.main`** (บอทหลัก) เป็น bot เดียวในกลุ่ม Command Center  
2. **อย่า**ใส่บอท `iq-x`, `iq-trade`, `knowledge-architect` ในกลุ่มเดียวกันถ้าไม่จำเป็น — จะได้ไม่สับสนเรื่อง routing และ token  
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
| General                | 1         | `main`      |
| IQ-Radar               | 3         | `iq-scout`  |
| Content-Studio         | 5         | `iq-editor` |
| Money-Hub              | 7         | `iq-x`      |
| IQ Studio              | 9         | `iq-social` |

กลุ่ม **Onto-IQ Command Center** ใช้ chat id **`-1003827417275`** (ตั้งค่าแล้วใน `openclaw.json`)

---

## ใส่ใน `openclaw.json`

นำค่าไปใส่ใต้ **`channels.telegram`** คีย์ **`groups`** (ระดับเดียวกับ `accounts`):

> **สำคัญ — หลาย Telegram account:** ถ้าใน `channels.telegram.accounts` มีมากกว่า 1 บัญชี (เช่น `main` + `iq-trade` + `iq-x`) OpenClaw **จะไม่ดึง** `channels.telegram.groups` มาใช้กับบอท `main` โดยอัตโนมัติ คุณต้อง **คัดลอกบล็อก `groups` เดียวกัน** ไปใส่ใน **`channels.telegram.accounts.main.groups`** ด้วย ไม่งั้น topic → `agentId` จะไม่ทำงาน (จะตอบเป็น `main` ตาม binding) — รายละเอียดกู้คืน: [`TELEGRAM_FORUM_RECOVERY_TH.md`](TELEGRAM_FORUM_RECOVERY_TH.md)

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

## FAQ: `openclaw doctor` เตือน iq-trade / iq-x กับกลุ่ม Command Center — ต้องลบบอทไหม?

**ไม่ต้องลบบอท `iq-trade` หรือ `iq-x`**

- บอท **`main`** → ใช้ในกลุ่ม Forum Command Center (หลาย topic → หลาย agent)  
- บอท **`iq-trade`** → ยังใช้สำหรับ **DM / งาน trading & iBot** ตาม `bindings` (แยกจากกลุ่ม Command Center)  
- บอท **`iq-x`** → ยังใช้สำหรับ **DM / งาน X–affiliate** โดยตรงได้ แม้ในกลุ่มจะให้ topic Money-Hub ไป `iq-x` ผ่านบอท **main** แล้วก็ตาม  

**ทำไมถึงมี warning**

- คีย์ `channels.telegram.groups` เป็น **ระดับช่อง Telegram ทั้งหมด** ไม่ได้ผูกว่า “กลุ่มนี้ใช้ได้เฉพาะบัญชี main”  
- `doctor` จึงไปลองตรวจว่า **ทุกบัญชีบอท** เข้าถึงกลุ่ม `-1003827417275` ได้หรือไม่  
- บอท iq-trade / iq-x **ไม่ได้ถูกเชิญ** เข้า Command Center (ซึ่งถูกต้องตามแนวทางบอทเดียวในกลุ่ม) → เลยขึ้นว่า group not reachable / chat not found **สำหรับบอทนั้นๆ** — ไม่ได้แปลว่าระบบพัง

**ควรทำอย่างไร**

| ทางเลือก | เหมาะเมื่อ |
|----------|------------|
| **ไม่ทำอะไร (ยอมรับ warning)** | ใช้งานปกติได้ — กลุ่ม Command Center ใช้แค่บอท **main** |
| **เชิญบอท iq-trade / iq-x เข้ากลุ่ม** | **ไม่แนะนำ** — จะมีหลายบอทใน Forum, routing สับสน และไม่จำเป็น |
| **ลบบอท iq-trade / iq-x ออกจาก config** | เฉพาะเมื่อคุณ **ไม่ใช้** agent / ช่องทางนั้นแล้วเท่านั้น (ไม่ใช่เพราะแค่เตือน doctor) |

สรุป: warning นี้เป็น **ผลจากการตรวจสุขภาพแบบครอบคลุมทุกบัญชี** ไม่ใช่คำสั่งให้ลบบอทครับ

---

## Obsidian workflow (สั้นๆ)

- Editor อ่านแนวทางใน vault ผ่าน symlink `vault` → ใช้โฟลเดอร์ที่ตกลง เช่น `vault/Strategy`  
- ลด race: ตั้งชื่อไฟล์แยกตาม agent เช่น `iq-scout-trend-YYYY-MM-DD.md` (สอดคล้อง [Headless Sync](https://obsidian.md/help/sync/headless) + [Obsidian CLI](https://obsidian.md/help/cli))
