# SKILL: sql-injection-blind

## Purpose

ทดสอบ blind SQL injection (boolean/time-based) แบบควบคุมเวลาและผลกระทบ

## Required Inputs

- `target_endpoint`
- `suspected_parameter`
- `timebox_minutes`
- `max_requests`

## Workflow

1. ยืนยันว่ามี blind behavior ที่สังเกตได้
2. ทดสอบ boolean/time-based ภายใต้ request budget
3. บันทึก pattern ที่พิสูจน์ได้และรันซ้ำได้
4. ส่ง impact summary ให้ `rt-access`

## Output Contract

- Blind SQLi validation evidence
- Request count และ timing behavior
- Practical impact estimate

## Safety Guardrails

- ควบคุมปริมาณ request
- ห้าม brute-force เกิน policy
