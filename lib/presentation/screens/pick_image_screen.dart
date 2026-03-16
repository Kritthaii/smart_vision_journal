import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:smart_vision_journal/presentation/providers/journal_provider.dart';
import '../../core/di.dart';
import '../../data/datasources/gemini_service.dart';
import '../../data/models/journal.dart';

@RoutePage()
class PickImageScreen extends ConsumerStatefulWidget {
  const PickImageScreen({super.key});

  @override
  ConsumerState<PickImageScreen> createState() => _PickImageScreenState();
}

class _PickImageScreenState extends ConsumerState<PickImageScreen> {
  // 1. ประกาศ GlobalKey ตามเกณฑ์ข้อ 5
  final _formKey = GlobalKey<FormState>();

  // 2. ตัวแปรเก็บค่าจาก Form
  String _title = "";
  bool _isProcessing = false;

  final _geminiService = getIt<GeminiService>();

  Future<void> _processAndSave(XFile image) async {
    // 3. ตรวจสอบความถูกต้องของ Form ก่อนทำงาน
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save(); // บันทึกค่าลงในตัวแปร _title

      setState(() => _isProcessing = true);
      try {
        final bytes = await image.readAsBytes();
        final result = await _geminiService.processImage(bytes);

        final newJournal = Journal()
          ..title =
              _title // ใช้ชื่อที่เรากรอกจาก Form
          ..rawText = result['raw'] ?? ""
          ..summary = result['summary'] ?? ""
          ..createdAt = DateTime.now();

        // บันทึกข้อมูลผ่าน Provider เพื่อให้หน้าหลักอัพเดตอัตโนมัติ
        await ref.read(journalProvider.notifier).addJournal(newJournal);
        if (mounted) context.router.back(); // ใช้ auto_route ในการกลับหน้าหลัก
      } catch (e) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error: $e')));
      } finally {
        if (mounted) setState(() => _isProcessing = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('สร้างบันทึกใหม่')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Form(
              key: _formKey, // ผูก Key เข้ากับ Form
              child: Column(
                children: [
                  // 4. หน้าจอ Form พร้อมระบบ Validation
                  TextFormField(
                    key: const Key('title_input'),
                    decoration: const InputDecoration(
                      labelText: 'หัวข้อบันทึก',
                      hintText: 'เช่น สรุปสูตรเคมี, รายการซื้อของ',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.title),
                    ),
                    // ระบบ Validation ตามเกณฑ์
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'กรุณาระบุหัวข้อบันทึกก่อนครับ';
                      }
                      if (value.length < 3) {
                        return 'ชื่อสั้นไปนิด ขออย่างน้อย 3 ตัวอักษรนะครับ';
                      }
                      return null;
                    },
                    onSaved: (value) => _title = value!,
                  ),
                  const SizedBox(height: 24),

                  ElevatedButton.icon(
                    key: const Key('save_button'),
                    onPressed: () async {
                      // ตรวจสอบความถูกต้องของฟอร์มก่อนให้ผู้ใช้เลือกภาพ
                      if (!_formKey.currentState!.validate()) return;

                      final picker = getIt<ImagePicker>();
                      final XFile? image = await picker.pickImage(
                        source: ImageSource.gallery,
                      );
                      if (image != null) {
                        _processAndSave(image);
                      }
                    },
                    icon: const Icon(Icons.image_search),
                    label: const Text('เลือกรูปและเริ่มประมวลผล'),
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                    ),
                  ),
                ],
              ),
            ),

            AnimatedOpacity(
              opacity: _isProcessing ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 500),
              child: const Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 10),
                  Text('AI กำลังวิเคราะห์รูปภาพ...'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
