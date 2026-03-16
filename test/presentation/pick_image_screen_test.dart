import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:smart_vision_journal/presentation/screens/pick_image_screen.dart';
import 'package:smart_vision_journal/core/di.dart';
import 'package:smart_vision_journal/data/datasources/gemini_service.dart';
import 'package:smart_vision_journal/data/datasources/local_db.dart';

class MockGemini extends Mock implements GeminiService {}

class MockDb extends Mock implements LocalDbService {}

void main() {
  // ใช้ setUp แทน setUpAll เพื่อล้างค่าใหม่ทุกครั้งที่เริ่มรันแต่ละ Test Case
  setUp(() async {
    await getIt.reset(); // ล้างของเก่าใน GetIt ทิ้งให้หมด
    getIt.registerLazySingleton<GeminiService>(() => MockGemini());
    getIt.registerLazySingleton<LocalDbService>(() => MockDb());
  });

  testWidgets('ควรขึ้นข้อความเตือนเมื่อกดปุ่มโดยไม่กรอกชื่อบันทึก', (
    WidgetTester tester,
  ) async {
    // 1. สร้าง Widget
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: PickImageScreen())),
    );

    // 2. หาปุ่มแล้วกด
    final button = find.text('เลือกรูปและเริ่มประมวลผล');
    await tester.tap(button);

    // 3. แก้ตรงนี้: ใช้ pump แบบกำหนดเวลา (เช่น 500ms) แทน pumpAndSettle
    // วิธีนี้จะช่วยให้ UI อัปเดตสถานะ Error ได้โดยไม่ติด Loop ของ Cursor กะพริบ
    await tester.pump(const Duration(milliseconds: 500));

    // 4. ตรวจสอบข้อความ Error
    // มั่นใจว่าตัวสะกดใน expect ตรงกับใน validator ของ TextFormField เป๊ะๆ นะครับ
    expect(find.text('กรุณาระบุหัวข้อบันทึกก่อนครับ'), findsOneWidget);
  });
}
