# SKILL: sql-injection-union

## Purpose

ทดสอบและพิสูจน์ UNION-based SQL injection แบบ safe สำหรับ training lab

## Required Inputs

- `target_endpoint`
- `suspected_parameter`
- `timebox_minutes`

## Workflow

1. Verify injection context แบบไม่กระทบข้อมูลจริง
2. ทดสอบ UNION path เพื่อดึงข้อมูลในระดับ read-only
3. บันทึก evidence ที่รันซ้ำได้
4. สรุป impact ให้ `rt-access`

## Output Contract

- Reproducible steps
- Request/response evidence
- Read-only impact statement

## Safety Guardrails

- Read-only only
- ห้าม modify/delete schema หรือข้อมูล
