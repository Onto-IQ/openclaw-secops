# Obsidian Sync (headless) บน VPS — Onto-IQ

อ้างอิงทางการ: [Headless Sync](https://obsidian.md/help/sync/headless), [Obsidian CLI](https://obsidian.md/help/cli), [ตั้งค่า Obsidian Sync](https://obsidian.md/help/sync/setup)

**Vault บนเครื่องนี้ (ตัวอย่าง):** `/root/obsidian/Onto-IQ`

---

## สิ่งที่ต้องมีก่อน

1. **แผน Obsidian Sync** (สมัครและล็อกอินบัญชี Obsidian ได้)
2. **คลังบนคลาวด์ (remote vault)** — สร้าง/เปิดใช้ Sync จากแอป Obsidian บนเดสก์ท็อปหรือมือถือก่อนได้ (จะได้มี “remote” ให้ `ob` ผูก)
3. **ติดตั้ง Obsidian CLI (`ob`)** บน VPS ตาม [Obsidian CLI](https://obsidian.md/help/cli) แล้วเช็กว่าเรียกได้:

   ```bash
   command -v ob && ob --version
   ```

   ถ้ายังไม่มีไบนารี ให้ติดตั้งให้จบก่อน แล้วค่อยทำขั้นตอนด้านล่าง (การ “ติดตั้ง headless” หมายถึงใช้คำสั่ง `ob sync*` บนเซิร์ฟเวอร์ ไม่ใช่แพ็กเกจแยกชื่อ headless)

---

## ตั้งค่าครั้งแรก (ทำบน VPS แบบโต้ตอบ)

รันขั้นตอนล็อกอิน/ยืนยันตัวตนตาม **Quick start** ในหน้า [Headless Sync](https://obsidian.md/help/sync/headless) (อาจมี URL หรือรหัสให้เปิดบนเบราว์เซอร์)

จากนั้นลำดับคำสั่งที่มักใช้ (ชื่อคำสั่งตรงกับเมนูในคู่มือทางการ):

| ขั้น | คำสั่ง (ตัวอย่าง) | จุดประสงค์ |
|------|-------------------|------------|
| ดู remote ที่บัญชีมี | `ob sync-list-remote` | เลือก vault บนคลาวด์ที่จะผูก |
| ดู local ที่เคยลิงก์ | `ob sync-list-local` | เช็กว่าโฟลเดอร์ไหนถูกผูกแล้ว |
| (ทางเลือก) สร้าง remote ใหม่ | `ob sync-create-remote` | ถ้ายังไม่มีบนคลาวด์ |
| **ผูกโฟลเดอร์กับ remote** | `ob sync-setup --vault /root/obsidian/Onto-IQ` | ทำครั้งเดียวต่อ vault |
| ซิงก์ทันที | `ob sync --vault /root/obsidian/Onto-IQ` | ทดสอบว่าขึ้น/ลงไฟล์ได้ |
| เช็กสถานะ | `ob sync-status --vault /root/obsidian/Onto-IQ` | แก้ปัญหาเมื่อค้าง |
| ตั้งค่าเพิ่ม | `ob sync-config` | ตามคู่มือทางการ |
| ยกเลิกการลิงก์ | `ob sync-unlink` | เมื่อต้องการแยก vault กับ Sync |

รายละเอียดแต่ละคำสั่ง: หน้า [Headless Sync](https://obsidian.md/help/sync/headless) → หัวข้อ **Commands**

**คำสั่งช่วย:** `ob help` และ `ob help sync` (หรือเทียบเท่าตามรุ่น CLI)

---

## หลังซิงก์เสถียร

- **อย่าให้ Syncthing (หรือเครื่องมือซิงก์อื่น) ชี้ vault เดียวกัน** — เสี่ยง conflict กับ Obsidian Sync  
- รัน `ob sync` เป็นประจำด้วย **systemd timer** (ตัวอย่างด้านล่าง)

---

## systemd (รันซ้ำทุก 5 นาที)

ตัวอย่างใน repo:

- [`deploy/ob-sync.service.example`](../deploy/ob-sync.service.example)
- [`deploy/ob-sync.timer.example`](../deploy/ob-sync.timer.example)

คัดลอกไป `/etc/systemd/system/` (หรือแก้ path `ExecStart` ให้ตรงที่ติดตั้ง `ob`):

```bash
sudo cp deploy/ob-sync.service.example /etc/systemd/system/ob-sync.service
sudo cp deploy/ob-sync.timer.example /etc/systemd/system/ob-sync.timer
# แก้ไฟล์ .service: path ของ ob และ --vault ให้ตรงจริง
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
| `ob: command not found` | ติดตั้ง CLI ตาม [Obsidian CLI](https://obsidian.md/help/cli) แล้วใช้ path เต็มใน `ExecStart` |
| ซิงก์ไม่ขึ้น | `ob sync-status --vault ...` แล้วดูหน้า [Troubleshoot Obsidian Sync](https://obsidian.md/help/sync/troubleshoot) |
| permission denied | รัน `ob sync` ในฐานะ user ที่เป็นเจ้าของไฟล์ใน vault (`chown` ให้สอดคล้องกับ service `User=`) |

---

## สรุปลำดับสั้นๆ

1. ติดตั้ง `ob` → ยืนยันตัวตนตาม Headless Sync  
2. `ob sync-setup --vault /root/obsidian/Onto-IQ`  
3. `ob sync --vault /root/obsidian/Onto-IQ` จนได้ผล  
4. เปิด `ob-sync.timer` → ปิดซิงก์ซ้ำซ้อน (Syncthing ฯลฯ)
