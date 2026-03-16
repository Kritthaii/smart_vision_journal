import 'dart:typed_data';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dio/dio.dart';
import 'package:smart_vision_journal/data/datasources/gemini_service.dart';

// 1. สร้าง Class สำหรับ Mock Dio
class MockDio extends Mock implements Dio {}

void main() {
  late GeminiService geminiService;
  late MockDio mockDio;

  // 2. เตรียมของก่อนรันแต่ละ Test Case
  setUp(() {
    mockDio = MockDio();
    geminiService = GeminiService(
      apiKey: 'test_api_key', // ใส่ Key สมมติสำหรับ Test
      dio: mockDio, // ส่ง mockDio เข้าไปในช่องของ dio
    );
  });

  group('GeminiService Unit Tests', () {
    test(
      'ควรประมวลผล JSON จาก AI และส่งกลับค่าที่ถูกต้องเมื่อเรียกสำเร็จ',
      () async {
        // 3. จำลองสถานการณ์ (Mocking Response)
        // เมื่อมีการเรียก dio.post ให้ส่งค่า JSON จำลองกลับมา
        when(() => mockDio.post(any(), data: any(named: 'data'))).thenAnswer(
          (_) async => Response(
            data: {
              "candidates": [
                {
                  "content": {
                    "parts": [
                      {
                        "text":
                            "{\"raw\": \"Hello World\", \"summary\": \"Greeting\"}",
                      },
                    ],
                  },
                },
              ],
            },
            statusCode: 200,
            requestOptions: RequestOptions(path: ''),
          ),
        );

        // 4. รันฟังก์ชันที่ต้องการทดสอบ
        final result = await geminiService.processImage(Uint8List(0));

        // 5. ตรวจสอบผลลัพธ์ (Expectations)
        expect(result['raw'], equals('Hello World'));
        expect(result['summary'], equals('Greeting'));
      },
    );

    test('ควรส่งกลับค่า Error เมื่อ API ตอบกลับมาผิดพลาด', () async {
      // จำลองว่า API พัง (Error 500)
      when(() => mockDio.post(any(), data: any(named: 'data'))).thenThrow(
        DioException(
          requestOptions: RequestOptions(path: ''),
          message: 'Server Error',
        ),
      );

      final result = await geminiService.processImage(Uint8List(0));

      expect(result['raw'], equals('Error'));
    });
  });
}
