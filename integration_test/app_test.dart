import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mocktail/mocktail.dart';
import 'package:smart_vision_journal/core/di.dart';
import 'package:smart_vision_journal/data/datasources/gemini_service.dart';
import 'package:smart_vision_journal/main.dart' as app;

class _MockImagePicker extends Mock implements ImagePicker {}
class _MockGeminiService extends Mock implements GeminiService {}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('End-to-End Test', () {
    testWidgets(
      'ทดสอบการใช้งานตั้งแต่ต้นจนจบ: เปิดแอป -> กรอกข้อมูล -> บันทึก',
      (tester) async {
        await getIt.reset();

        // กำหนดให้ใช้ Mock ImagePicker และ Mock GeminiService เพื่อไม่ต้องเรียกการทำงานจริง
        final mockPicker = _MockImagePicker();
        final mockGemini = _MockGeminiService();

        when(() => mockPicker.pickImage(source: any(named: 'source'))).thenAnswer(
          (_) async => XFile.fromData(
            Uint8List.fromList([0, 0, 0]),
            name: 'test.jpg',
          ),
        );

        when(() => mockGemini.processImage(any())).thenAnswer(
          (_) async => {'raw': 'dummy', 'summary': 'dummy'},
        );

        // 1. เริ่มแอปพลิเคชัน (main() เป็น async ควรรอให้เสร็จ)
        await app.main();
        await tester.pumpAndSettle(const Duration(seconds: 2));

        // 2. ตรวจสอบว่าอยู่ที่หน้า Home (หาปุ่ม Add)
        final fab = find.byType(FloatingActionButton);
        expect(fab, findsOneWidget);

        // 3. กดปุ่มเพื่อไปหน้าเพิ่มบันทึก
        await tester.tap(fab);
        await tester.pumpAndSettle();

        // Override dependencies หลังจากเรียก main() 
        // (setupLocator เรียก registerLazySingleton แล้ว allowReassignment แล้ว)
        getIt.registerLazySingleton<ImagePicker>(() => mockPicker);
        getIt.registerLazySingleton<GeminiService>(() => mockGemini);

        // 4. กรอกข้อมูลใน Form
        final textField = find.byKey(const Key('title_input'));
        expect(textField, findsOneWidget);

        // จิ้มไปที่ช่องพิมพ์ก่อนเพื่อให้เกิด Focus
        await tester.tap(textField);
        await tester.pump(const Duration(milliseconds: 500));

        // สั่งพิมพ์ข้อความ
        await tester.enterText(textField, 'บันทึกทดสอบ E2E');
        await tester.pump(const Duration(milliseconds: 500));

        // 5. กดปุ่มบันทึก (เลือกรูปและประมวลผล)
        final saveButton = find.byKey(const Key('save_button'));
        await tester.tap(saveButton);

        await tester.pumpAndSettle(const Duration(seconds: 2));

        // 6. ตรวจสอบว่ากลับมาหน้า Home และเห็นข้อมูลใหม่ (ถ้าบันทึกสำเร็จ)
        expect(find.text('บันทึกทดสอบ E2E'), findsOneWidget);
      },
    );
  });
}
