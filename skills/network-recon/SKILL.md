# SKILL: network-recon

## Purpose

ทำ network reconnaissance พื้นฐานเพื่อระบุ services ที่เกี่ยวข้องกับ web attack surface

## Required Inputs

- `target_hosts_or_cidr`
- `timebox_minutes`
- `allowed_scan_intensity`

## Workflow

1. Validate target scope
2. Run safe host/service discovery ตาม intensity ที่อนุญาต
3. Identify services ที่สัมพันธ์กับ web/API path
4. ส่งผลลัพธ์ให้ `rt-recon`/`rt-webops`

## Output Contract

- Live hosts
- Open ports/services
- Initial risk notes
- Suggested web-focused next steps

## Safety Guardrails

- ห้าม scan นอก lab scope
- ใช้การสแกนที่กำหนดใน policy เท่านั้น
