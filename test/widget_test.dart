import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_w6_reading_log/config.dart';
import 'package:quiz_w6_reading_log/main.dart';
import 'package:quiz_w6_reading_log/validators.dart';

const longTitle =
    'ประวัติศาสตร์การพัฒนาแอปพลิเคชันบนอุปกรณ์เคลื่อนที่ตั้งแต่ยุคแรกจนถึงปัจจุบัน';

Future<void> openAdd(WidgetTester t) async {
  await t.tap(find.byType(FloatingActionButton));
  await t.pumpAndSettle();
}

Future<void> enterBook(WidgetTester t, String title, String pages) async {
  await t.enterText(find.byType(TextFormField).at(0), title);
  await t.enterText(find.byType(TextFormField).at(1), pages);
  await t.tap(find.text('บันทึก'));
  await t.pumpAndSettle();
}

void main() {
  test('personal limits and validation boundaries', () {
    expect(studentId, '67100586');
    expect(minTitle, 3);
    expect(maxPages, 600);
    expect(validateTitle('ab'), isNotNull);
    expect(validateTitle(' abc '), isNull);
    expect(validateTitle('  '), isNotNull);
    expect(validateTitle(null), isNotNull);
    expect(validatePages('0'), isNotNull);
    expect(validatePages('1'), isNull);
    expect(validatePages('600'), isNull);
    expect(validatePages('601'), isNotNull);
    expect(validatePages('1.5'), isNotNull);
    expect(validatePages('abc'), isNotNull);
    expect(validatePages('0x10'), isNotNull);
    expect(validatePages(''), isNotNull);
  });

  testWidgets('P1-P6: reading log workflow', (t) async {
    await t.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => t.binding.setSurfaceSize(null));
    await t.pumpWidget(const ReadingLogApp());
    expect(find.textContaining(studentId), findsOneWidget);
    expect(find.text('ยังไม่มีหนังสือ กด + เพื่อเพิ่ม'), findsOneWidget);
    expect(find.text('อ่านจบ 0/0 เล่ม'), findsOneWidget);

    await openAdd(t);
    await enterBook(t, 'ab', '601');
    expect(find.text('ชื่อต้องยาวอย่างน้อย 3 ตัวอักษร'), findsOneWidget);
    expect(find.text('จำนวนหน้าต้องอยู่ระหว่าง 1–600'), findsOneWidget);
    await t.pageBack();
    await t.pumpAndSettle();
    expect(find.text('อ่านจบ 0/0 เล่ม'), findsOneWidget);

    await openAdd(t);
    await enterBook(t, ' Clean Code ', '120');
    await openAdd(t);
    await enterBook(t, 'Flutter in Action', '280');
    await openAdd(t);
    expect(longTitle.length, greaterThanOrEqualTo(60));
    await enterBook(t, longTitle, '96');
    expect(find.text(longTitle), findsOneWidget);
    expect(find.byType(CircleAvatar), findsNWidgets(3));
    expect(find.byIcon(Icons.menu_book), findsNWidgets(3));
    expect(find.text('อ่านจบ 0/3 เล่ม'), findsOneWidget);
    expect(t.takeException(), isNull);

    await t.tap(find.text('Flutter in Action'));
    await t.pumpAndSettle();
    expect(find.text('จำนวนหน้า: 280'), findsOneWidget);
    await t.pageBack();
    await t.pumpAndSettle();
    expect(find.text('อ่านจบ 0/3 เล่ม'), findsOneWidget);

    await t.tap(find.text('Flutter in Action'));
    await t.pumpAndSettle();
    await t.tap(find.widgetWithText(FilledButton, 'อ่านจบแล้ว'));
    await t.pumpAndSettle();
    expect(find.text('อ่านจบ 1/3 เล่ม'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle), findsOneWidget);
    expect(
      t.widget<Text>(find.text('Flutter in Action')).style!.decoration,
      TextDecoration.lineThrough,
    );
    expect(t.takeException(), isNull);
  });
}
