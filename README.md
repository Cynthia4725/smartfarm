# IoT Smart Farm — Supabase + Virtual ESP32 Dashboard

## ไฟล์ในโปรเจกต์
- `index.html` — เว็บ Dashboard ภาษาไทย เชื่อม Supabase ด้วย supabase-js v2
- `schema.sql` — สร้างตาราง 4 ตาราง, PK/FK, index, RLS, policies และ permissions

## 1) สร้างฐานข้อมูลบน Supabase
1. สร้าง Project ใหม่ที่ https://supabase.com/
2. เปิดเมนู **SQL Editor** → **New query**
3. เปิดไฟล์ `schema.sql` คัดลอกทั้งหมดไปวาง แล้วกด **Run**
4. ตรวจสอบ Table Editor ว่ามี `greenhouses`, `devices`, `sensor_logs`, `actuator_logs`

## 2) เปิด Dashboard
1. เปิด Project → **Project Settings → API** (หรือ API Keys)
2. คัดลอก **Project URL** และ **anon public key** (publishable/anon key ตามหน้าจอ Supabase)
3. เปิด `index.html` ในเบราว์เซอร์ หรือใช้ Live Server
4. กรอก URL และ anon public key แล้วกด **เชื่อมต่อ Supabase**
5. เพิ่มโรงเรือนอย่างน้อย 1 แห่ง
6. เพิ่มอุปกรณ์ Sensor อย่างน้อย 1 ชิ้น และ Actuator อย่างน้อย 1 ชิ้น
7. ส่งค่าเซนเซอร์อย่างน้อย 5 ครั้ง และทดลองเปิด/ปิด LED

## 3) Deploy ด้วย GitHub Pages
1. สร้าง GitHub repository ใหม่ และตั้งเป็น **Public**
2. อัปโหลด `index.html` (และ `schema.sql`, `README.md` เพื่อส่งงาน)
3. ไปที่ **Settings → Pages**
4. ใน **Build and deployment** เลือก `Deploy from a branch`
5. เลือก branch `main` และ folder `/ (root)` แล้วกด Save
6. รอให้ GitHub แสดง URL รูปแบบ `https://USERNAME.github.io/REPOSITORY/`

## 4) หลักฐานที่ต้องส่งตามใบงาน
- URL เว็บไซต์บน GitHub Pages
- ไฟล์ `schema.sql`
- ภาพหน้าเว็บหลังเพิ่มโรงเรือนและส่งค่าเซนเซอร์จริง
- ภาพ Supabase Table Editor ที่เห็นแถวข้อมูลจากหน้าเว็บ

## ข้อควรทราบด้านความปลอดภัย
`schema.sql` มี demo policies ที่อนุญาต `anon` ทำ SELECT/INSERT/UPDATE/DELETE ได้ทุกแถว เพื่อให้ทำแล็บและทดสอบได้ง่ายตามโจทย์เท่านั้น **ไม่ควรใช้กับข้อมูลจริงหรือระบบ production** เพราะผู้ที่มี URL และ public anon key สามารถเข้าถึงข้อมูลตาม policy นี้ได้ ห้ามนำ `service_role` key ไปใส่ใน HTML หรือ GitHub

Dashboard นี้จำลอง ESP32 ด้วยหน้าเว็บ: การกดเปิด/ปิดจะบันทึกลง `actuator_logs` แต่ไม่ได้ควบคุมบอร์ด ESP32 จริง และไม่สามารถสร้างภาพหลักฐานหรือ URL GitHub Pages แทนการ deploy จริงได้
