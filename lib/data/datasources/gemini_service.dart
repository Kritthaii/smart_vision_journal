import 'dart:convert';
import 'dart:typed_data';
import 'package:dio/dio.dart';

class GeminiService {
  final String apiKey;
  final Dio dio;
  GeminiService({required this.apiKey, required this.dio});

  Future<Map<String, String>> processImage(Uint8List imageBytes) async {
    try {
      // 1. แปลงรูปเป็น Base64
      final base64Image = base64Encode(imageBytes);

      // 2. ยิง API ผ่าน Dio (ตรงตามเกณฑ์ข้อ 3)
      final response = await dio.post(
        'https://generativelanguage.googleapis.com/v1beta/models/gemini-3.1-flash-lite-preview:generateContent?key=$apiKey',
        data: {
          "contents": [
            {
              "parts": [
                {
                  "text":
                      "ช่วยสรุปรูปนี้ในรูปแบบ JSON: {'raw': 'ข้อความทั้งหมด', 'summary': 'สรุป'}",
                },
                {
                  "inline_data": {
                    "mime_type": "image/jpeg",
                    "data": base64Image,
                  },
                },
              ],
            },
          ],
        },
      );

      // 3. แกะข้อมูล (Response ของ Gemini จะอยู่ใน candidates[0].content.parts[0].text)
      final String textResponse =
          response.data['candidates'][0]['content']['parts'][0]['text'];

      // ล้าง Markdown ถ้ามี
      final cleanJson = textResponse
          .replaceAll('```json', '')
          .replaceAll('```', '')
          .trim();
      final Map<String, dynamic> decoded = jsonDecode(cleanJson);

      return {
        'raw': decoded['raw']?.toString() ?? 'ไม่พบข้อความ',
        'summary': decoded['summary']?.toString() ?? 'ไม่สามารถสรุปได้',
      };
    } catch (e) {
      print("JSON Error: $e");
      return {'raw': 'Error', 'summary': 'เกิดข้อผิดพลาด'};
    }
  }
}
