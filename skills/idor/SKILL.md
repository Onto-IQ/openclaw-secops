# SKILL: idor

## Purpose

ตรวจสอบ Broken Access Control / IDOR ใน web/API flows แบบ reproducible

## Required Inputs

- `target_flow`
- `authorized_identity`
- `unauthorized_identity`
- `timebox_minutes`

## Workflow

1. Baseline authorized request
2. เปลี่ยน object identifiers ตาม flow ที่กำหนด
3. เทียบผล authorized vs unauthorized
4. สรุป impact และส่งต่อ `rt-access`

## Output Contract

- PoC steps
- Request diff evidence
- Impact on objects/data

## Safety Guardrails

- ใช้เฉพาะ test users ที่อนุญาต
- ห้ามแก้ไขข้อมูลจริง
