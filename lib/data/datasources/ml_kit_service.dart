import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

class MlKitService {
  // สร้างตัวจดจำข้อความ (รองรับภาษาอังกฤษ/ตัวเลขเป็นหลัก)
  // หากต้องการภาษาอื่น เช่น จีน/ญี่ปุ่น ต้องโหลด Script เพิ่มเติม
  final _textRecognizer = TextRecognizer(script: TextRecognitionScript.latin);

  Future<String> extractTextFromImage(String filePath) async {
    final inputImage = InputImage.fromFilePath(filePath);
    final RecognizedText recognizedText = await _textRecognizer.processImage(
      inputImage,
    );

    // คืนค่าข้อความทั้งหมดที่ตรวจเจอ
    return recognizedText.text.trim();
  }

  void dispose() {
    _textRecognizer.close();
  }
}
