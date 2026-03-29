# Shared Memory

เอกสารนี้ถูกแชร์ระหว่างทุก OpenClaw agents

## หลักการใช้งาน
- ข้อมูลทั่วไปที่ทุก agent ควรรู้: System config, API endpoints, conventions
- ไม่ใส่ข้อมูล sensitive หรือเฉพาะทางมากเกินไป
- อัปเดตเมื่อมีการเปลี่ยนแปลงระบบ

## Agents ที่เข้าถึงได้
- main
- knowledge-architect
- course-architect
- iq-trade (trading / iBot; shared context กับ `workspace/finance`)
- market-news-agent
- market-pulse-agent
- และทุก sub-agents อื่นๆ
