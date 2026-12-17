# Lab L4 · answers.md (TH)

ชื่อ-สกุล: สรียา นาคาพิศ
รหัสนักศึกษา: 67121368
ลิงก์ repo: https://github.com/0858819875za-sudo/lab04_navigation

## Q1 · Story สู่โค้ด
- HomeScreen: ดู S1 (หน้ารายการงานหลัก มีปุ่ม + เพิ่มงาน และรับค่าที่ส่งกลับมาจากหน้าอื่น) และรองรับผลลัพธ์ของ S2–S4
- AddScreen: ดู S2 (พิมพ์ชื่องานใหม่) และ S4 (ถ้าไม่พิมพ์หรือกดย้อนกลับจะไม่เพิ่มงานลงลิสต์)
- DetailScreen: ดู S3 (เปิดดูงานแล้วกด Mark done) และ S4 (กดย้อนกลับเฉยๆ โดยไม่กด Mark done)
- ลูกศรบนแผนผัง: เช่น เส้น Home -> Add คือเปิดหน้า Add ส่วนเส้น Add -> Home (pop(Task(title))) คือส่ง task ใหม่กลับไปให้ Home เพิ่มเข้ารายการ
- บรรทัด push/pop ในโค้ด: ใน home_screen.dart ใช้ Navigator.push<Task>(context, MaterialPageRoute(builder: (_) => const AddScreen())) เพื่อเปิดหน้า Add และใน add_screen.dart ใช้ Navigator.pop(context, Task(title: title)) เพื่อส่ง task กลับไป

## Q2 · การไหลของข้อมูล
ให้ DetailScreen รับ Task ผ่าน constructor และให้ HomeScreen รอรับผลด้วย await Navigator.push(...) เพราะอยากให้ HomeScreen เป็นคนจัดการลิสต์หลักแค่ที่เดียว หน้าอื่นจะได้ไม่ต้องไปยุ่งกับ state ของ HomeScreen โดยตรง เวลาแก้ลิสต์หรือเปลี่ยนสถานะงานจะได้ตามง่ายและไม่มั่ว

ถ้าผู้ใช้กดปุ่ม back ค่าที่ Navigator.pop ส่งกลับมาจะเป็น null ในโค้ดจะเช็กก่อนว่าค่าที่ส่งกลับมาเป็น null ไหม (เช่น if (result != null)) ถ้าเป็น null ก็ไม่ทำอะไรต่อ ลิสต์และสถานะเดิมจะอยู่เหมือนเดิม

## Q3 · Lifecycle
Log ที่รันได้จริงใน terminal:
Detail: initState
Detail: dispose

ที่ขึ้นแบบนี้เพราะตอนกดเข้าไปหน้า DetailScreen หน้านี้ถูกสร้างขึ้นมาเลยเรียก initState() และพอกดย้อนกลับออกจากหน้านี้ (pop) หน้านี้ถูกปิดและล้าง state ทิ้งเลยเรียก dispose() (ส่วนสถานะของตัวแอปตอนพับจอหรือสลับแอปอย่าง paused จะเห็นได้ถ้าผูก lifecycle observer เพิ่มเติม)

ในแอปจริง ตอน onPause ควรเซฟข้อมูลที่ยังไม่ได้บันทึก เช่น ข้อความที่กำลังพิมพ์ค้างไว้ หรือสถานะหน้าจอชั่วคราว ลงเครื่องไว้ก่อน เผื่อระบบปิดแอปตอนอยู่เบื้องหลังข้อมูลจะได้ไม่หาย

## ตารางทดสอบ

| ประเภท | input หรือการกระทำ | ผลที่คาดหวัง | ผลจริง |
|---|---|---|---|
| Normal | + → พิมพ์ “Lab report” → Enter | แถวใหม่ “Lab report” สถานะ Open | ได้แถว “Lab report” ขึ้นสถานะ Open บนหน้า Home ตามคาด |
| Boundary | + → พิมพ์แต่ช่องว่าง → Enter | อยู่หน้า Add ไม่มีอะไรเพิ่ม | ยังอยู่ที่หน้า Add และไม่มีแถวใหม่เพิ่มเข้ามา |
| Failure | + → กดลูกศร back โดยไม่พิมพ์ | กลับ Home ลิสต์ไม่เปลี่ยน ไม่ crash | กลับไปหน้า Home ได้ปกติ ลิสต์เหมือนเดิม ไม่เออเรอร์ |
| Normal | แตะแถว → Mark done | แถวนั้นแสดง Done | กด Mark done แล้วกลับมาหน้า Home แถวนั้นเปลี่ยนเป็น Done |
| Lifecycle | เปิดแถว → ปุ่ม Home → เปิดแอปอีกครั้ง → back | initState → paused → dispose | ตอนเปิดและปิดหน้า Detail ขึ้น initState แล้วตามด้วย dispose |

## การใช้ AI
ใช้ AI ช่วยตรวจโค้ด ดูภาพหน้าจอ และช่วยเกลาคำตอบในไฟล์นี้ โดยทดลองรันและเช็กงานเองทุกขั้นตอน

---

# Lab L4 · answers.md (EN)

Name: Sareeya Nakapit
Student ID: 67121368
Repo link: https://github.com/0858819875za-sudo/lab04_navigation

## Q1 · Story to code
- HomeScreen: covers S1 (main task list, + button, and receiving results back) and handles outcomes for S2–S4.
- AddScreen: covers S2 (typing a new task) and S4 (empty input or going back adds nothing).
- DetailScreen: covers S3 (viewing a task and tapping Mark done) and S4 (going back without marking done).
- Map arrows: for example, Home -> Add opens the Add screen, and Add -> Home (pop(Task(title))) returns the new task to Home.
- Matching push/pop line: in home_screen.dart, Navigator.push<Task>(context, MaterialPageRoute(builder: (_) => const AddScreen())) pushes AddScreen, and in add_screen.dart, Navigator.pop(context, Task(title: title)) pops back with the new task.

## Q2 · Data flow
Passing Task through DetailScreen's constructor and using await Navigator.push(...) in HomeScreen keeps list updates in one place (HomeScreen). Other screens don't modify HomeScreen's list directly, which keeps things cleaner and easier to trace.

When the user presses back, Navigator.pop returns null. The code checks for null first before updating state, so backing out leaves the list and statuses unchanged.

## Q3 · Lifecycle
Real log from the terminal:
Detail: initState
Detail: dispose

This happens because opening DetailScreen creates and mounts its state (initState), and popping back removes and cleans up that screen's state (dispose). App-level states like paused when leaving the app are observed via an app lifecycle observer if attached.

In a real app, onPause should save unsaved work like draft text or current screen state to local storage so nothing is lost if the app is closed in the background.

## Test table

| Type | Input or action | Expected | Actual |
|---|---|---|---|
| Normal | + → type “Lab report” → Enter | new row “Lab report”, Open | Added “Lab report” with Open status and returned to Home |
| Boundary | + → type only spaces → Enter | stays on Add, nothing added | Stayed on Add and no new item was added |
| Failure | + → back arrow, nothing typed | Home, list unchanged, no crash | Returned to Home with the list unchanged and no crash |
| Normal | tap a row → Mark done | that row shows Done | Tapped Mark done and the row changed to Done on Home |
| Lifecycle | open a row → Home button → reopen the app → back | initState → paused → dispose | Opening and popping Detail logged initState then dispose |

## AI use
Used AI to check the code, review the screenshots, and help organize the answers, while testing the app and checking the files myself.


