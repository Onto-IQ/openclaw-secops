# SKILL: ssrf

## Purpose

ทดสอบ SSRF และพิสูจน์ผลกระทบใน internal lab range แบบปลอดภัย

## Required Inputs

- `target_endpoint`
- `allowed_internal_range`
- `timebox_minutes`

## Workflow

1. ตรวจสอบ URL-fetch behavior
2. ทดสอบ payloads แบบ safe-only
3. ยืนยัน SSRF primitive และ pivot ที่อนุญาต
4. สรุป impact ให้ `rt-access`/`rt-debrief`

## Output Contract

- Payload matrix (tried/success/fail)
- SSRF confirmation evidence
- Internal exposure summary

## Safety Guardrails

- ห้ามออกนอก allowed range
- ห้าม destructive actions
