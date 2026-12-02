# 🌱 IoT Smart Farm Dashboard

เว็บ Dashboard ภาษาไทยสำหรับจัดการข้อมูล Smart Farm โดยใช้ HTML/CSS/JavaScript, Supabase (PostgreSQL) และ Supabase Realtime

## ไฟล์ในโปรเจกต์

- `index.html` — เว็บไซต์ Dashboard รุ่น Realtime สำหรับ GitHub Pages
- `schema.sql` — SQL สร้างตารางและกำหนดสิทธิ์ตัวอย่างบน Supabase
- `README.md` — คู่มือการติดตั้งและเผยแพร่เว็บไซต์

## 1. เตรียมฐานข้อมูล Supabase

1. สร้างโปรเจกต์ที่ [Supabase](https://supabase.com/)
2. เปิด **SQL Editor** แล้วสร้าง Query ใหม่
3. เปิดไฟล์ `schema.sql` คัดลอกเนื้อหาทั้งหมดไปวาง แล้วกด **Run**
4. ตรวจสอบใน **Table Editor** ว่ามีตาราง `greenhouses`, `devices`, `sensor_logs` และ `actuator_logs`
5. หากต้องการใช้ Realtime ให้ไปที่ **Database → Publications** แล้วตรวจสอบว่าเปิดตารางทั้ง 4 ใน publication `supabase_realtime`

## 2. เชื่อมต่อ Dashboard

1. เปิดหน้า Supabase Project Settings → API (หรือ API Keys)
2. คัดลอก **Project URL** และ **Publishable key / anon public key**
3. เปิดเว็บไซต์ แล้วกรอกสองค่านี้ในส่วนตั้งค่าการเชื่อมต่อ จากนั้นกด **เชื่อมต่อ Supabase**
4. เพิ่มโรงเรือน จากนั้นเพิ่มอุปกรณ์ Sensor และ Actuator เพื่อเริ่มทดสอบ

> ใช้เฉพาะ Publishable key หรือ anon public key ในหน้าเว็บเท่านั้น ห้ามใส่ `service_role` key หรือ Secret key ใน HTML, GitHub หรือ GitHub Pages

## 3. อัปโหลดทุกไฟล์ขึ้น GitHub

1. ลงชื่อเข้าใช้ [GitHub](https://github.com/) แล้วกด **New repository**
2. ตั้งชื่อ Repository เช่น `iot-smart-farm` แล้วกด **Create repository**
3. ในหน้า Repository กด **Add file → Upload files**
4. ลากไฟล์ `index.html`, `schema.sql`, `README.md` จากโฟลเดอร์โปรเจกต์นี้ลงในหน้าเว็บ
5. ใส่ข้อความ Commit เช่น `Add IoT Smart Farm project` แล้วกด **Commit changes**

## 4. เปิดเว็บไซต์ด้วย GitHub Pages

1. เข้า Repository → **Settings → Pages**
2. ใน **Build and deployment** เลือก **Deploy from a branch**
3. เลือก Branch `main` และ Folder `/(root)` แล้วกด **Save**
4. รอให้ GitHub Pages เผยแพร่ แล้วเปิด URL ที่แสดงในหน้า Pages ซึ่งมีรูปแบบ `https://ชื่อผู้ใช้.github.io/ชื่อ-repository/`

## หมายเหตุสำคัญ

- `schema.sql` ตั้ง RLS policies แบบสาธิตที่อนุญาต role `anon` อ่าน/เพิ่ม/แก้ไข/ลบข้อมูลได้ เพื่อให้ทดลองในชั้นเรียนได้ง่ายเท่านั้น ไม่เหมาะกับข้อมูลจริงหรือระบบ Production ควรออกแบบ Authentication และ RLS policies ให้จำกัดสิทธิ์ตามผู้ใช้
- การเปิด/ปิด Actuator ในหน้าเว็บเป็นการบันทึกสถานะลง `actuator_logs` เพื่อสาธิต ยังไม่ได้สั่งงานบอร์ด ESP32 หรืออุปกรณ์จริง
- Realtime จะทำงานเมื่อเปิดตารางที่ต้องการใน `supabase_realtime` และ policy อนุญาตให้ผู้ใช้ที่เชื่อมต่ออ่านข้อมูลได้
