

Smart Vision Journal คือแอปพลิเคชันบันทึกประจำวันอัจฉริยะที่พัฒนาด้วย Flutter โดยใช้ Gemini AI ในการวิเคราะห์รูปภาพและสรุปเนื้อหาโดยอัตโนมัติ พร้อมระบบการเก็บข้อมูลแบบ Offline-First เพื่อการใช้งานที่รวดเร็วและเป็นส่วนตัว
คุณสมบัติหลัก (Features)
AI Image Analysis: วิเคราะห์รูปภาพและสรุปเนื้อหาสำคัญด้วย Google Gemini API
Offline-First: บันทึกและเรียกดูข้อมูลได้แม้ไม่มีอินเทอร์เน็ตด้วย Hive Local Database
Smart Search: ค้นหาบันทึกย้อนหลังได้จากหัวข้อและเนื้อหาที่สรุปโดย AI
Clean UI: หน้าตาแอปพลิเคชันใช้งานง่าย รองรับการจัดการ State ที่ซับซ้อน

วิธีการรันโปรเจกต์ (Getting Started)
1. เตรียมความพร้อม
ติดตั้ง Flutter SDK (เวอร์ชันล่าสุด)
มี Google Gemini API Key (ขอได้ที่ Google AI Studio)
2. ตั้งค่าสภาพแวดล้อม (Environment Setup)
สร้างไฟล์ .env ที่ Root ของโปรเจกต์ และใส่ API Key ของคุณ:
GEMINI_API_KEY=your_actual_api_key_here

3. ติดตั้ง Dependencies
เปิด Terminal และรันคำสั่ง: flutter pub get
4. รันแอปพลิเคชัน
  เปิด Terminal และรันคำสั่ง: flutter run -d windows


สถาปัตยกรรมและเทคโนโลยี (Architecture & Tech Stack)
แอปพลิเคชันนี้ถูกออกแบบโดยเน้นการแยกส่วนหน้าที่ (Separation of Concerns) และความง่ายต่อการทดสอบ:

1. Architecture
   ใช้โครงสร้างแบบ Layered Architecture แบ่งออกเป็น:
   Presentation Layer: จัดการ UI Widgets และ State Management โดยใช้ Riverpod
   Data Layer: จัดการการรับส่งข้อมูลทั้งจาก Local (Hive) และ Remote (Gemini API ผ่าน Dio)
   Core/DI Layer: จัดการการตั้งค่าแอปพลิเคชันและ Dependency Injection ด้วย GetIt
2. State Management & DI
   Riverpod (NotifierProvider): ใช้จัดการ Business Logic ในระดับ UI และการอัปเดตข้อมูลแบบ Reactive
   GetIt: ใช้ทำ Dependency Injection เพื่อช่วยในการทำ Mocking ตอนเขียน Test และช่วยให้ Service ต่าง ๆ เป็น Singleton ตลอดการใช้งานแอป
3. Local Storage & Networking
   Hive: ฐานข้อมูล NoSQL ที่มีความเร็วสูง เหมาะสำหรับการเก็บข้อมูลแบบ Offline
   Dio: HTTP Client ที่ใช้เชื่อมต่อกับ Google Gemini API พร้อมระบบ Interceptors เพื่อจัดการ Log และ Error
   วิธีการรันโปรเจกต์ (Getting Started)
4. เตรียมความพร้อม
   ติดตั้ง Flutter SDK (เวอร์ชันล่าสุด)
   มี Google Gemini API Key (ขอได้ที่ Google AI Studio)
5. ตั้งค่าสภาพแวดล้อม (Environment Setup)
   สร้างไฟล์ .env ที่ Root ของโปรเจกต์ และใส่ API Key ของคุณ:
   GEMINI_API_KEY=your_actual_api_key_here

6. ติดตั้ง Dependencies
   เปิด Terminal และรันคำสั่ง: flutter pub get
7. รันแอปพลิเคชัน
   เปิด Terminal และรันคำสั่ง: flutter run -d windows
