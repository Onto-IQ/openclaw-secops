# คู่มือติดตั้ง Victim Lab (Kali Linux)

เอกสารนี้แนะนำการติดตั้งแอปฝึกที่ใช้ใน workflow Red Team training เท่านั้น ใช้บนเครื่อง/เครือข่ายที่คุณควบคุมได้

---

## สิ่งที่ควรมีก่อนเริ่ม

- Kali Linux อัปเดตแล้ว (`sudo apt update && sudo apt full-upgrade -y`)
- สิทธิ์ sudo
- สำหรับ Docker: ติดตั้ง Docker Engine + (แนะนำ) Docker Compose plugin

ตรวจสอบ Docker:

```bash
docker --version
docker run --rm hello-world
```

ถ้ายังไม่มี Docker บน Kali:

```bash
sudo apt install -y docker.io docker-compose-v2
sudo systemctl enable --now docker
sudo usermod -aG docker "$USER"
# ออกจาก session แล้ว login ใหม่เพื่อให้กลุ่ม docker มีผล
```

---

## 1) OWASP Juice Shop (แนะนำสำหรับเริ่มต้น)

รันแบบ one-shot (พอร์ต 3000):

```bash
docker pull bkimminich/juice-shop
docker run --rm -p 127.0.0.1:3000:3000 bkimminich/juice-shop
```

เปิดเบราว์เซอร์ที่ `http://127.0.0.1:3000`

หยุด: กด `Ctrl+C` ในหน้าต่างที่รัน container หรือ `docker ps` แล้ว `docker stop <container_id>`

หมายเหตุ: bind ที่ `127.0.0.1` เพื่อไม่เปิดรับจากเครือข่ายภายนอกโดยไม่ตั้งใจ

---

## 2) DVWA (Damn Vulnerable Web Application)

### ทางเลือก A: Docker (เร็ว)

```bash
docker pull vulnerables/web-dvwa
docker run --rm -p 127.0.0.1:8080:80 vulnerables/web-dvwa
```

เปิด `http://127.0.0.1:8080` — login เริ่มต้นมักเป็น `admin` / `password` (ตาม image; อ่านหน้า README ของ image)

### ทางเลือก B: ติดตั้งบน Apache+PHP+MariaDB (แบบดั้งเดิม)

เหมาะเมื่อต้องการปรับแต่งยาวๆ — ใช้คู่มือทางการของ DVWA จาก repo หลัก (clone + config `config/config.inc.php` + import DB)

---

## 3) bWAPP

มักใช้ผ่าน **bee-box** (VM สำเร็จรูป) หรือติดตั้งบน Apache+PHP ตามเอกสารโปรเจกต์

ทางเลือกที่สะดวกสำหรับฝึกเร็ว: ใช้ VM/อิมเมจที่ผู้พัฒนาแนะนำ หรือรันบน Docker ถ้ามี image ที่ไว้ใจได้และอัปเดตสม่ำเสมอ

แนวทางทั่วไปหลังติดตั้ง: เปิด `http://127.0.0.1/bWAPP/` (path ขึ้นกับการติดตั้ง) และตั้งระดับความยากในเมนูของ bWAPP

---

## 4) PortSwigger Web Security Academy

ไม่ต้องติดตั้ง victim บน Kali — ใช้เบราว์เซอร์เปิด lab บนเว็บ Academy แล้วใช้ **Burp Suite** (มีบน Kali) เป็น proxy

```bash
burpsuite &
```

ใน prompt ให้ใส่ **URL ของ lab นั้นๆ** ที่ Academy ออกให้ใน session (ไม่ใช้ URL สุ่มจากอินเทอร์เน็ต)

---

## 5) TryHackMe / Hack The Box

- ติดตั้ง **OpenVPN** หรือใช้เครื่องมือ VPN ที่แพลตฟอร์มให้
- เชื่อมต่อ VPN ตามคำแนะนำของห้องนั้น
- ใช้ **IP/hostname ที่ห้องระบุ** เท่านั้นเป็น `base_url` / target

ไม่ควรนำคำสั่งจาก agent ไปรันกับระบบนอก lab

---

## ความปลอดภัยหลังติดตั้ง

- ผูกบริการที่ `127.0.0.1` เมื่อฝึกบนเครื่องเดียว
- ปิด container/VM เมื่อจบคลาส
- อย่า forward พอร์ต lab ออกอินเทอร์เน็ตโดยไม่มี firewall/การควบคุม

---

## อ้างอิง

- OWASP Juice Shop: https://github.com/juice-shop/juice-shop
- DVWA: https://github.com/digininja/DVWA
- bWAPP: http://www.itsecgames.com/
