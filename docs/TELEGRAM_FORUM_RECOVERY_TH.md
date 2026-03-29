# คู่มือกู้คืน — Telegram Forum Command Center (OpenClaw)

เอกสารนี้ใช้เมื่อ **routing ผิด**, **บอทไม่ตอบ**, หรือ **คุยใน topic แล้วยังเป็น `main` ตอบ** ให้ไล่ตามลำดับ ไม่ต้องจำทุกอย่าง — bookmark ไว้แล้วเปิดทีเดียว

คู่มือตั้งค่าเต็ม: [`TELEGRAM_COMMAND_CENTER_TH.md`](TELEGRAM_COMMAND_CENTER_TH.md)

---

## เช็กลิสต์ด่วน (ลำดับแนะนำ)

| ลำดับ | สิ่งที่ตรวจ | ทำอย่างไร |
|--------|-------------|-----------|
| 1 | แก้ `openclaw.json` แล้ว gateway ยังใช้ config เก่า | `systemctl --user restart openclaw-gateway.service` หรือ `openclaw gateway restart` |
| 2 | มี **หลาย Telegram account** ใน `channels.telegram.accounts` | ต้องมี `groups` + `topics` **ซ้ำ** ใต้ `accounts.main.groups` (ดูด้านล่าง) — แค่ `channels.telegram.groups` อย่างเดียว **ไม่พอ** |
| 3 | Topic ตอบผิด agent / ยังเป็น main | ดู `message_thread_id` จริงใน log แล้วเทียบ key ใน `topics` (ต้องเป็น **สตริง** เช่น `"7"`) |
| 4 | CLI ต่อ gateway ไม่ได้ | ให้ `OPENCLAW_GATEWAY_TOKEN` ตรงกัน 3 ที่ — ดูหัวข้อ [Gateway token](#gateway-token-ไม่ตรง-cli-โหลดไม่ได้) |
| 5 | ยังสงสัยว่า route ไปไหน | เปิด verbose log แล้วหา `topic route override` (ดูด้านล่าง) |

---

## ปัญหา: คุยใน Topic แล้วยังเป็น `main` ตอบ

### สาเหตุที่พบบ่อยที่สุด (multi-account)

OpenClaw รวม `channels.telegram.groups` เข้ากับบอท **เฉพาะเมื่อมีบัญชี Telegram แค่บัญชีเดียว**  
ถ้ามีหลาย key ใน `channels.telegram.accounts` (เช่น `main`, `iq-trade`, `iq-x`, …) ระบบจะใช้ **`accounts.<id>.groups` เท่านั้น** — ถ้า `main` ไม่มี `groups` ภายใน account → **ไม่มี topic routing** → ตกไป binding ของ main

**วิธีแก้:** คัดลอกบล็อก `groups` (กลุ่มเดียวกับ Forum) ไปใส่ใน:

```text
channels.telegram.accounts.main.groups
```

ให้โครงสร้าง `topics` / `agentId` **เหมือน** กับที่ใช้ระดับ `channels.telegram.groups` (หรือย้ายมาไว้แค่ใต้ `main` อย่างเดียวก็ได้ ถ้าต้องการแหล่งความจริงเดียว — แต่ต้องไม่ลืมว่า multi-account ต้องมีใต้ `main`)

หลังแก้: **restart gateway** แล้วส่งข้อความ **ใหม่** ใน topic นั้น

### สาเหตุอื่นที่ควรเช็ค

- **Thread id ผิด:** ชื่อหัวข้อใน Telegram ไม่เท่ากับเลขใน config — ต้องใช้ `message_thread_id` จริง  
- **General topic:** บางครั้ง payload ไม่มี thread id → อาจไปที่ topic `1` หรือพฤติกรรมพิเศษตามเอกสาร OpenClaw — ทดสอบในหัวข้อที่ไม่ใช่ General ก่อน  
- **บอทที่รับข้อความ:** กลุ่ม Command Center ควรมีแค่บอท **main** — ถ้ามีบอทอื่นในกลุ่ม อาจสับสนเรื่องว่าใครได้ update

---

## Gateway token ไม่ตรง (CLI โหลดไม่ได้)

ให้ค่า **เดียวกัน** ทั้งสามที่ (หรือสองที่ถ้าไม่ใช้ systemd):

1. `gateway.auth.token` ใน `~/.openclaw/openclaw.json`  
2. `OPENCLAW_GATEWAY_TOKEN` ใน `~/.openclaw/.env`  
3. `Environment=OPENCLAW_GATEWAY_TOKEN=...` ใน `~/.config/systemd/user/openclaw-gateway.service`

จากนั้น:

```bash
systemctl --user daemon-reload
systemctl --user restart openclaw-gateway.service
openclaw channels status --probe
```

รายละเอียดเพิ่ม: [`TELEGRAM_COMMAND_CENTER_TH.md`](TELEGRAM_COMMAND_CENTER_TH.md) หัวข้อ gateway token

---

## คำสั่งที่ใช้บ่อยตอนกู้คืน

```bash
# สถานะ gateway
systemctl --user status openclaw-gateway.service

# โหลด config ใหม่หลังแก้ JSON
systemctl --user restart openclaw-gateway.service

# ดู log แบบตาม (หา chat.id / message_thread_id / errors)
openclaw logs --follow
```

ถ้าเอกสาร OpenClaw รุ่นของคุณรองรับ verbose สำหรับ Telegram ให้เปิดตามคู่มือทางการ แล้วค้นคำว่า `topic route override` — ถ้าเห็นบรรทัดนั้น แปลว่า topic routing ทำงานและระบุ `agent=` ชัดเจน

---

## การยืนยันว่า config ถูกโหลด

1. แก้ `openclaw.json` → save  
2. `systemctl --user restart openclaw-gateway.service`  
3. `systemctl --user is-active openclaw-gateway.service` → ควรเป็น `active`  
4. ส่งข้อความทดสอบ **ใน topic ที่ map แล้ว** (ไม่ใช่แค่แก้ไฟล์แล้วคิดว่าทันที)

---

## `openclaw doctor` เตือนกลุ่ม Command Center กับบอท iq-trade / iq-x

มักเป็น **พฤติกรรมปกติ** — doctor ไปลองทุก account แต่กลุ่มนี้มีแค่บอท main  
ไม่จำเป็นต้องลบบอทอื่นเพราะ warning นี้ — อ่าน FAQ ใน [`TELEGRAM_COMMAND_CENTER_TH.md`](TELEGRAM_COMMAND_CENTER_TH.md)

---

## แหล่งไฟล์ที่เกี่ยวข้อง (บนเซิร์ฟเวอร์ตัวอย่าง)

| รายการ | พาธ |
|--------|------|
| Config หลัก | `~/.openclaw/openclaw.json` |
| Env gateway | `~/.openclaw/.env` |
| systemd user | `~/.config/systemd/user/openclaw-gateway.service` |
| Snippet กลุ่ม Forum | `openclaw/config-snippets/telegram-forum-groups.json` |

---

## สรุปหนึ่งบรรทัด

**หลาย Telegram bot account → ใส่ `groups`/`topics` ใต้ `accounts.main` ด้วย → restart gateway → ทดสอบใน topic จริง**
