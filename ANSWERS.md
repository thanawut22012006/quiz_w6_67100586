# Quiz Q1 + Q2 · ส่วนปฏิบัติ · คำตอบ

ชื่อ-สกุล: ธนาวุฒิ พูลไธสง  
รหัสนักศึกษา: 67100586  
ค่าของฉัน (จาก lib/config.dart): minTitle = 3 · maxPages = 600

## A1 · validation (Q1)

โค้ดจาก `lib/validators.dart:3-10`

```dart
String? validateTitle(String? value) {
  final title = value?.trim() ?? '';
  if (title.isEmpty) return 'กรุณากรอกชื่อหนังสือ';
  if (title.length < minTitle) {
    return 'ชื่อต้องยาวอย่างน้อย $minTitle ตัวอักษร';
  }
  return null;
}
```

- ค่าต่ำกว่าขอบ: `"ab"` มี 2 ตัวอักษร จึงขึ้นข้อความ "ชื่อต้องยาวอย่างน้อย 3 ตัวอักษร" (screenshots/s2_error.png)
- ค่าที่ผ่านพอดีขอบ: `" abc "` เมื่อตัดช่องว่างเหลือ 3 ตัวอักษร จึงคืน null
- เพราะบรรทัด 4 ใช้ trim() ก่อนวัดความยาวที่บรรทัด 6 ช่องว่างหน้าและหลังจึงไม่สามารถทำให้ชื่อที่สั้นเกินไปผ่านได้

## A2 · setState (Q1)

- `lib/screens/home_screen.dart:33` คือ `setState(() => book.finished = true);`
- ทดลองเปลี่ยนบรรทัดเดียวเป็น `book.finished = true;` แล้วรัน widget test: หลังกลับจาก Detail ตัวนับยังเป็น "อ่านจบ 0/3 เล่ม" ไอคอนยังเป็นรูปหนังสือทั้งสามเล่มและชื่อยังไม่ถูกขีดฆ่า เพราะเปลี่ยนข้อมูลใน Book แต่ไม่ได้แจ้ง Flutter ให้ build หน้าจอ Home ใหม่
- คืน setState กลับมาแล้ว เมื่อกดอ่านจบจึงสามารถอัปเดตตัวนับและหน้าตาของแถวนั้นได้

## A3 · รับผลลัพธ์จาก Add (Q2)

โค้ดจาก `lib/screens/home_screen.dart:18-25`

```dart
Future<void> _openAdd() async {
  final book = await Navigator.push<Book>(
    context,
    MaterialPageRoute(builder: (_) => const AddScreen()),
  );
  if (!mounted || book == null) return;
  setState(() => _books.add(book));
}
```

- กด Back ที่ Add โดยไม่บันทึก จะได้ null เพราะหน้า Add ถูก pop โดยไม่ได้ส่ง Book กลับมา บรรทัด 23 ตรวจและ return ก่อนถึงบรรทัด 24 จึงไม่มีหนังสือเพิ่ม
- ต้องเช็ก mounted หลัง await เพราะระหว่างรอผล Home อาจถูกถอดออกจาก widget tree แล้ว ถ้า State ไม่ได้อยู่บนหน้าจออีกต่อไป การเรียก setState อาจเกิด error ได้

## A4 · ข้อมูลระหว่างหน้า (Q2)

- Home ส่ง Book ของแถวที่แตะให้ Detail ผ่าน constructor `DetailScreen(book: book)` ที่ `lib/screens/home_screen.dart:27-31` แล้ว Detail เก็บไว้ที่ `lib/screens/detail_screen.dart:6-8`
- Detail ส่งค่า true กลับด้วย `Navigator.pop(context, true)` ที่ `lib/screens/detail_screen.dart:25-29` ส่วน Home ตรวจ result ก่อนเปลี่ยน book.finished ที่ `lib/screens/home_screen.dart:32-33`
- List อยู่ใน State ของ Home ที่ `lib/screens/home_screen.dart:15-16` เพราะ Home เป็นหน้าเจ้าของรายการและตัวนับ Add มีหน้าที่รับข้อมูลชั่วคราวและส่ง Book กลับเท่านั้น เมื่อ Add ถูกปิด State ของ Add จะถูก dispose แต่รายการใน Home ต้องยังอยู่
- Controller ทั้งสองถูก dispose ใน `lib/screens/add_screen.dart:28-33` เพื่อคืนทรัพยากรเมื่อออกจาก Add

## การใช้ AI และแหล่งข้อมูล

- ใช้ ChatGPT ช่วยอ่าน starter และข้อกำหนด P1–P6, เขียนและจัดรูปแบบโค้ด, สร้าง widget test, ทดลองตัด setState และช่วยตรวจอ้างอิงบรรทัดในคำตอบ โดยอิง README.md, โจทย์ Quiz_W6_Practical_TH และเนื้อหา T1–T4
- การตรวจจาก AI: flutter analyze ไม่พบปัญหา, widget test ตรวจ validation, การเพิ่มหนังสือ/Back, การแสดงชื่อยาว และสถานะอ่านจบผ่าน รวมถึงทดสอบ A2 แยกใน Flutter 3.35.7
- สิ่งที่ผู้ส่งตรวจหรือแก้ด้วยตนเองหลังได้รับงาน: นำโปรเจกต์ขึ้น GitHub และเปิดใน VS Code บน Windows รัน flutter test ได้ผล All tests passed! และรัน flutter run -d chrome สำเร็จ จากนั้นทดลองแอปด้วยตนเอง: หน้าแรกแสดง 0/0 เล่ม, กรอก ab กับ 601 หน้าแล้วขึ้น error ทั้งสองช่อง, เพิ่มหนังสือ 3 เล่มรวมชื่อยาว และกดอ่านจบแล้ว 1 เล่มจนตัวนับเป็น 1/3 เล่ม พร้อมชื่อขีดฆ่าและไอคอนเปลี่ยน ภาพทั้ง 4 ภาพที่ส่งมาจากการรันจริงบนเครื่องของผู้ส่ง ส่วนการทดลองตัด setState ใน A2 และการทดสอบขอบเพิ่มเติมเป็นผลที่ ChatGPT ช่วยรัน
