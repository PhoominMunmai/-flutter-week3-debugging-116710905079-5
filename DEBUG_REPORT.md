# Week 3 — Flutter UI Debug Report

**Student ID: 116710905079-5**  
**Repository URL: https://github.com/PhoominMunmai/-flutter-week3-debugging-116710905079-5.git**  
**AI assistance used? Yes, because even though I’m not great with grammar, it can fix the snytax errors.** 

> Save this file as `DEBUG_REPORT.md` in your public repository.

## Challenge 1 — Profile
**Visible problem(s): //ANS พื้นหลังสีเหลืองสด, หัวข้อ AppBar ไม่กึ่งกลางและสีกลืน, เนื้อหาเบียดชิดขวาบน (CrossAxisAlignment.end และ padding: 4), รูป avatar เล็กเกินไปและเป็นสีแดง, ขนาดฟอนต์ไม่สมดุล (ID ใหญ่กว่าชื่อ), ส่วน About Me เป็นแถบสีส้มไม่มีกรอบสวยงาม, ปุ่มสีชมพู-เหลืองอ่านยาก** 

**Widget/property changed: //ANS Scaffold.backgroundColor: เปลี่ยนเป็น Colors.grey.shade50
AppBar: เพิ่ม foregroundColor: Colors.white, เปลี่ยน backgroundColor เป็น Colors.indigo, และ centerTitle: true
Padding: เปลี่ยนเป็น EdgeInsets.all(20) และ Column.crossAxisAlignment เป็น CrossAxisAlignment.center
CircleAvatar: เปลี่ยน radius เป็น 40, backgroundColor เป็น Colors.indigo, และเพิ่มขนาดไอคอนเป็น 44
Text: ปรับชื่อเป็น 22 px ตัวหนา สีเข้ม, รหัสนักศึกษา 14 px สีเทา, สาขา 15 px และเพิ่ม SizedBox เว้นระยะ 8–16 px
Container (About Me): ครอบทั้งหัวข้อและข้อความด้วย BoxDecoration พื้นหลัง Colors.indigo.shade50, borderRadius: BorderRadius.circular(12), และ padding: EdgeInsets.all(16)
ElevatedButton: เปลี่ยนเป็น backgroundColor: Colors.indigo, foregroundColor: Colors.white**

**Reason the fix works: //ANS ทำให้สีพื้นหลังและธีมเป็นเอกภาพ อ่านง่าย มีลำดับความสำคัญของตัวอักษรชัดเจน และจัดวางองค์ประกอบได้สมดุลตามหลัก UI layout**  
**Before screenshot:** `screenshots/challenge1_before.png`  
**After screenshot:** `screenshots/challenge1_after.png`

## Challenge 2 — Courses
**Visible problem(s): //ANS หัวข้อ Enrolled Courses ชิดขวา สีแดง และขนาดเล็กเกินไป, Padding รอบนอกน้อยมาก (3 px), รายวิชาทั้ง 3 อันยังเป็นแค่ไอคอนกับตัวหนังสือลอย ๆ ไม่มีการ์ดครอบ, ระยะห่างระหว่างวิชาไม่เท่ากัน (50 กับ 8), ไอคอน Data Science เป็นสีแดงไม่เหมือนเพื่อน, Total Courses: 3 สีชมพูอ่านยาก และปุ่มสีเขียวอมเหลืองตัวหนังสือสีขาวกลืนกัน**

**Widget/property changed: //ANS Padding: เปลี่ยนเป็น EdgeInsets.all(20) และ Column.crossAxisAlignment เป็น CrossAxisAlignment.start
Text('Enrolled Courses'): ปรับเป็น fontSize: 22, FontWeight.bold, Colors.black87 และเว้นระยะด้านล่าง SizedBox(height: 20)
Row: ครอบแต่ละวิชาด้วย Expanded + Container (color: Colors.indigo.shade50, borderRadius: BorderRadius.circular(12), padding) พร้อมใช้ SizedBox(width: 12) คั่นให้เท่ากัน
Icon(Icons.calculate): เปลี่ยนสีจาก Colors.red เป็น Colors.indigo และปรับขนาดไอคอนทั้ง 3 อันเป็น 28
Text('Total Courses: 3') และ ElevatedButton: เปลี่ยนสีข้อความเป็น Colors.black87 และเปลี่ยนปุ่มเป็น backgroundColor: Colors.indigo, foregroundColor: Colors.white**

**Reason the fix works: //ANS การครอบแต่ละวิชาด้วย Expanded และ Container ที่สไตล์เหมือนกันทำให้การ์ดทั้ง 3 ใบมีขนาดกว้างเท่ากัน ไม่ล้นจอ และจัดระเบียบสายตาได้ชัดเจน ส่วนการปรับสีไอคอนและปุ่มให้อยู่ในโทน indigo เดียวกันช่วยให้ดีไซน์เป็นเอกภาพและอ่านง่ายขึ้น**
  
**Before screenshot:** `screenshots/challenge2_before.png`  
**After screenshot:** `screenshots/challenge2_after.png`

## Challenge 3 — Schedule
**Visible problem(s): //ANS หัวข้อ Monday ชิดขวา สีแดง และขนาดเล็ก, Padding รอบนอกน้อยเกินไป (5 px), แถวตารางเรียนเป็นสีเหลืองกับชมพูคนละโทนและไม่มีมุมโค้ง, ไอคอนนาฬิกาคนละสีกัน (แดง/เขียว), ชื่อวิชายาวล้น Row (overflow) เวลาย่อหน้าจอแคบประมาณ 390 px, ข้อความ No classes on Tuesday เป็นสีม่วงขนาดเล็กและชิดขวา**  
**Widget/property changed: //ANS Padding / Column: เปลี่ยนเป็น EdgeInsets.all(20), CrossAxisAlignment.start, และปรับระยะห่างแนวตั้งเป็น 16–20 px
Text('Monday'): ปรับเป็น fontSize: 22, FontWeight.bold, Colors.black87
Container (ทั้ง 2 รายการ): เปลี่ยนเป็น BoxDecoration พื้นหลัง Colors.indigo.shade50, borderRadius: BorderRadius.circular(12), padding: EdgeInsets.all(16)
Icon(Icons.schedule): ปรับสีเป็น Colors.indigo และขนาด 24 ให้เหมือนกันทั้ง 2 การ์ด
Expanded + Column + maxLines / TextOverflow.ellipsis: แยกเวลาอยู่บรรทัดบนและชื่อวิชาอยู่บรรทัดล่างภายใต้ Expanded เพื่อป้องกันข้อความล้นจอแคบ
Text('No classes on Tuesday'): เปลี่ยนเป็น fontSize: 14, color: Colors.grey**  
**Reason the fix works: //ANS การใช้ Expanded ครอบ Column ที่มีเวลาและชื่อวิชาทำให้ข้อความตัดบรรทัดได้ตามความกว้างหน้าจอ ไม่เกิดแถบเหลือง-ดำ (overflow) บนหน้าจอ 390 px และการใช้การ์ดสไตล์เดียวกันช่วยให้ตารางเรียนอ่านง่ายและเป็นระเบียบ**  
**Before screenshot:** `screenshots/challenge3_before.png`  
**After screenshot:** `screenshots/challenge3_after.png`  
**Narrow-screen evidence:** `screenshots/challenge3_narrow.png`

## Challenge 4 — Dashboard
**Visible problem(s): //ANS พื้นหลังสีเขียวสด, หัวข้อ University Dashboard ใน AppBar ไม่อยู่กึ่งกลาง, ข้อความ Welcome, Student! และ Choose a service ชิดขวา สีชมพู/แดง และขนาดเล็ก, เมนูบริการทั้ง 4 อันยังเป็นไอคอนกับข้อความลอย ๆ ไม่มีการ์ดครอบ, ไอคอน Tasks เป็นสีแดงไม่เหมือนเพื่อน, กล่องประกาศ Today: 2 upcoming classes พื้นหลังสีส้มสดตัวหนังสือสีม่วงอ่านยาก, ปุ่ม Explore (เหลือง) และ Profile (แดง) สีไม่เข้ากันและตัวหนังสือกลืน**
  
**Widget/property changed: //ANS Scaffold.backgroundColor: เปลี่ยนจาก Colors.green.shade100 เป็น Colors.grey.shade50
AppBar: เปลี่ยน centerTitle เป็น true
Padding / Column: เปลี่ยนเป็น EdgeInsets.all(20) และ CrossAxisAlignment.start
Text('Welcome, Student!') และ Text('Choose a service'): ปรับเป็น 22 px ตัวหนาสีเข้ม และ 15 px สีเทา
Row (บริการ 4 อัน): ครอบแต่ละอันด้วย Expanded + Container (color: Colors.indigo.shade50, borderRadius: BorderRadius.circular(12)) ปรับไอคอนเป็นขนาด 30 สี Colors.indigo ทั้งหมด และข้อความ 13 px
Container (ประกาศ): เปลี่ยนจาก Colors.deepOrange เป็นการ์ดมุมโค้ง 12 พื้นหลัง Colors.indigo.shade50 padding: EdgeInsets.all(16) ตัวหนังสือสีเข้ม
ElevatedButton ทั้ง 2 ปุ่ม: ใช้ Expanded แบ่งความกว้างเท่ากัน ปรับเป็นโทน indigo ที่สีตัวอักษรตัดกับพื้นหลังชัดเจน**

**Reason the fix works: //ANS ทำให้หน้า Dashboard ทั้งหมดคุมโทนสี indigo บนพื้นหลังสีอ่อนได้สอดคล้องกัน จัดลำดับสายตาและแบ่งสัดส่วนการ์ดบริการได้สมดุล อ่านง่าย และไม่มีส่วนที่สีขัดกัน**
  
**Before screenshot:** `screenshots/challenge4_before.png`  
**After screenshot:** `screenshots/challenge4_after.png`

## Reflection
1. Which error was hardest to recognize and why?
**Challenge 3 (Class Schedule)** เพราะบนจอคอมกว้าง ๆ ชื่อวิชายาวดูปกติไม่ล้น แต่พอหดจอแคบ (`390 px`) ถึงจะเห็นว่ามันล้น (`overflow`)
2. What did you learn about Row, Column, and Container?
- `Row` / `Column` ใช้จัดเรียงแนวนอน-แนวตั้ง และควรครอบ `Expanded` เพื่อกันข้อความล้น
   - `Container` ใช้ทำกรอบการ์ดให้เป็นสัดส่วน สวยงาม และอ่านง่ายกว่าวางลอย ๆ
3. What would you improve if you had another 30 minutes?
อยากแยกการ์ดที่ซ้ำ ๆ กันเป็น Widget แยกเพื่อให้โค้ดสั้นลง และเชื่อมปุ่มให้กดสลับไปมาระหว่างทั้ง 4 หน้าได้จริง
