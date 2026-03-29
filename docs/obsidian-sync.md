# Obsidian Sync (headless) บน VPS — Onto-IQ

อ้างอิงทางการ: [Headless Sync](https://obsidian.md/help/sync/headless), [Obsidian CLI](https://obsidian.md/help/cli), [ตั้งค่า Obsidian Sync](https://obsidian.md/help/sync/setup)

**Vault บนเครื่องนี้ (ตัวอย่าง):** `/root/obsidian/Onto-IQ`

---

## สิ่งที่ต้องมีก่อน

1. **แผน Obsidian Sync** (สมัครและล็อกอินบัญชี Obsidian ได้)
2. **คลังบนคลาวด์ (remote vault)** — สร้าง/เปิดใช้ Sync จากแอป Obsidian บนเดสก์ท็อปหรือมือถือก่อนได้ (จะได้มี “remote” ให้ `ob` ผูก)
3. **ติดตั้งตัว headless (`ob`)** — คนละชุดกับแอป Obsidian บนเดสก์ท็อป: ใช้แพ็กเกจ [obsidian-headless](https://github.com/obsidianmd/obsidian-headless) (npm) ซึ่งเป็นตัวที่หน้า [Headless Sync](https://obsidian.md/help/sync/headless) อ้างถึงสำหรับ `ob sync*` บนเซิร์ฟเวอร์

   ```bash
   npm install -g obsidian-headless
   command -v ob && ob --version
   ```

   ถ้า `command -v ob` ว่าง แต่ติดตั้งแล้ว ให้เช็ก prefix ของ npm (`npm config get prefix`) แล้วเพิ่ม `.../bin` เข้า `PATH` หรือสร้าง symlink เช่น:

   ```bash
   ln -sf "$(npm config get prefix)/bin/ob" /usr/local/bin/ob
   ```

   (แยกจาก [Obsidian CLI](https://obsidian.md/cli) แบบ `obsidian …` ที่ผูกกับแอป GUI)

---

## ตั้งค่าครั้งแรก (ทำบน VPS แบบโต้ตอบ)

1. **ล็อกอินบัญชี Obsidian (บังคับก่อน `sync-setup`)** — รันบน VPS (ต้องมี TTY / หรือส่งอีเมล–รหัส–MFA ตามที่ระบบถาม):

   ```bash
   ob login
   ```

   มีตัวเลือก `ob login --email … --password … --mfa …` ถ้าไม่ต้องการ prompt (ระวังเรื่องประวัติคำสั่งและการรั่วรหัส)

2. จากนั้นลำดับคำสั่งที่มักใช้ (ชื่อคำสั่งตรงกับเมนูในคู่มือ [Headless Sync](https://obsidian.md/help/sync/headless)):

| ขั้น | คำสั่ง (ตัวอย่าง) | จุดประสงค์ |
|------|-------------------|------------|
| ดู remote ที่บัญชีมี | `ob sync-list-remote` | เลือก vault บนคลาวด์ที่จะผูก |
| ดู local ที่เคยลิงก์ | `ob sync-list-local` | เช็กว่าโฟลเดอร์ไหนถูกผูกแล้ว |
| (ทางเลือก) สร้าง remote ใหม่ | `ob sync-create-remote` | ถ้ายังไม่มีบนคลาวด์ |
| **ผูกโฟลเดอร์กับ remote** | `ob sync-setup --vault "Onto-IQ" --path /root/obsidian/Onto-IQ` | `--vault` = **ชื่อหรือ ID บนคลาวด์** (จาก `sync-list-remote`) ไม่ใช่ path โฟลเดอร์ |
| ซิงก์ทันที | `ob sync --path /root/obsidian/Onto-IQ` | `ob sync` ใช้ **`--path`** เท่านั้น ไม่มี `--vault` |
| เช็กสถานะ | `ob sync-status --path /root/obsidian/Onto-IQ` | เช่นเดียวกับ `sync-config` / `sync-unlink` → ใช้ `--path` |
| ตั้งค่าเพิ่ม | `ob sync-config` | ตามคู่มือทางการ |
| ยกเลิกการลิงก์ | `ob sync-unlink` | เมื่อต้องการแยก vault กับ Sync |

รายละเอียดแต่ละคำสั่ง: หน้า [Headless Sync](https://obsidian.md/help/sync/headless) → หัวข้อ **Commands**

**คำสั่งช่วย:** `ob help` และ `ob help sync` (หรือเทียบเท่าตามรุ่น CLI)

---

## หลังซิงก์เสถียร

- **อย่าให้ Syncthing (หรือเครื่องมือซิงก์อื่น) ชี้ vault เดียวกัน** — เสี่ยง conflict กับ Obsidian Sync  
- เลือกอย่างใดอย่างหนึ่ง: **continuous** (ใกล้เคียงแอป Obsidian ที่ซิงก์ตามการเปลี่ยนไฟล์) หรือ **timer** (รันทุก X นาที) — **อย่าเปิดทั้งสองแบบกับ vault เดียวกัน**

---

## systemd — continuous (แนะนำถ้าต้องการ “ซิงก์ตลอด” บน VPS)

ใช้ `ob sync --continuous` เป็น service ค้างไว้ — systemd จะ `Restart=always` ถ้าโปรเซสล้ม

ตัวอย่างใน repo: [`deploy/ob-sync-continuous.service.example`](../deploy/ob-sync-continuous.service.example)

```bash
sudo cp deploy/ob-sync-continuous.service.example /etc/systemd/system/ob-sync-continuous.service
# แก้ ExecStart ถ้า path vault หรือตำแหน่ง ob ไม่ตรง
sudo systemctl daemon-reload
sudo systemctl enable --now ob-sync-continuous.service
sudo systemctl status ob-sync-continuous.service
```

ดู log: `journalctl -u ob-sync-continuous.service -f`

หยุดชั่วคราว: `sudo systemctl stop ob-sync-continuous.service`

---

## systemd (รันซ้ำทุก 5 นาที)

ตัวอย่างใน repo:

- [`deploy/ob-sync.service.example`](../deploy/ob-sync.service.example)
- [`deploy/ob-sync.timer.example`](../deploy/ob-sync.timer.example)

คัดลอกไป `/etc/systemd/system/` (หรือแก้ path `ExecStart` ให้ตรงที่ติดตั้ง `ob`):

```bash
sudo cp deploy/ob-sync.service.example /etc/systemd/system/ob-sync.service
sudo cp deploy/ob-sync.timer.example /etc/systemd/system/ob-sync.timer
# แก้ไฟล์ .service: path ของ ob และ `ob sync --path ...` ให้ตรงจริง
sudo systemctl daemon-reload
sudo systemctl enable --now ob-sync.timer
sudo systemctl list-timers ob-sync.timer
```

ทดสอบรันครั้งเดียว:

```bash
sudo systemctl start ob-sync.service
sudo journalctl -u ob-sync.service -n 50 --no-pager
```

---

## แก้ปัญหาสั้นๆ

| อาการ | ทำอย่างไร |
|--------|-----------|
| `ob: command not found` | ติดตั้ง `obsidian-headless` (npm) แล้วเพิ่ม `$(npm config get prefix)/bin` เข้า `PATH` หรือ symlink ไป `/usr/local/bin/ob` |
| ซิงก์ไม่ขึ้น | `ob sync-status --path ...` แล้วดูหน้า [Troubleshoot Obsidian Sync](https://obsidian.md/help/sync/troubleshoot) |
| `Vault "...path..." not found` ตอน `sync-setup` | ใส่ path ที่ `--path` และชื่อ remote ที่ `--vault` (สลับกันไม่ได้) |
| `unknown option '--vault'` ตอน `ob sync` | ใช้ `ob sync --path /path/to/vault` |
| permission denied | รัน `ob sync` ในฐานะ user ที่เป็นเจ้าของไฟล์ใน vault (`chown` ให้สอดคล้องกับ service `User=`) |

---

## สรุปลำดับสั้นๆ

1. ติดตั้ง `ob` → ยืนยันตัวตนตาม Headless Sync  
2. `ob sync-setup --vault "Onto-IQ" --path /root/obsidian/Onto-IQ` (หรือ `--vault 52f44ec57dcddc82a6415641bf4d9030`)  
3. `ob sync --path /root/obsidian/Onto-IQ` จนได้ผล  
4. เปิด **`ob-sync-continuous.service`** (หรือ `ob-sync.timer` ถ้าต้องการแค่รอบๆ) → ปิดซิงก์ซ้ำซ้อน (Syncthing ฯลฯ)
