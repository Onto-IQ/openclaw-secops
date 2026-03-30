# SKILL: sql-injection-error

## Purpose

พิสูจน์ error-based SQL injection โดยใช้ payload ที่ปลอดภัยและควบคุมได้

## Required Inputs

- `target_endpoint`
- `suspected_parameter`
- `timebox_minutes`

## Workflow

1. ตรวจสอบ error behavior จาก input ที่ควบคุมได้
2. ใช้เทคนิค error-based เพื่อยืนยัน injection path
3. เก็บหลักฐาน error patterns ที่ชัดเจน
4. ส่ง handoff ให้ `rt-access`/`rt-debrief`

## Output Contract

- Injection confirmation
- Error evidence snippets
- Risk summary

## Safety Guardrails

- หลีกเลี่ยง payload ทำลายข้อมูล
- จำกัดการทดสอบใน lab scope
