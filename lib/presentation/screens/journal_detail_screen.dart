import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // อย่าลืมเพิ่ม intl ใน pubspec.yaml ถ้าจะจัดฟอร์แมตวันที่
import '../../data/models/journal.dart';

@RoutePage()
class JournalDetailScreen extends StatelessWidget {
  final Journal journal;

  const JournalDetailScreen({super.key, required this.journal});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('รายละเอียดบันทึก'),
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () {
              // TODO: เพิ่มฟีเจอร์แชร์ข้อความในอนาคต
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ส่วนหัว: ชื่อและวันที่
            Hero(
              tag: 'title-${journal.key}',
              child: Material(
                color: Colors.transparent,
                child: Text(
                  journal.title,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "บันทึกเมื่อ: ${DateFormat('dd MMM yyyy - HH:mm').format(journal.createdAt)}",
              style: TextStyle(color: Colors.grey[600]),
            ),
            const Divider(height: 32),

            // ส่วนที่ 1: สรุปโดย AI (Summary)
            _buildSectionTitle(context, Icons.auto_awesome, 'บทสรุปจาก AI'),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.deepPurple.withOpacity(0.05),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.deepPurple.withOpacity(0.1)),
              ),
              child: SelectableText(
                journal.summary,
                style: const TextStyle(fontSize: 16, height: 1.5),
              ),
            ),
            const SizedBox(height: 24),

            // ส่วนที่ 2: ข้อความต้นฉบับ (Raw Text)
            _buildSectionTitle(
              context,
              Icons.description,
              'ข้อความทั้งหมดจากรูป',
            ),
            SelectableText(
              journal.rawText,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[800],
                height: 1.4,
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, IconData icon, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.deepPurple),
          const SizedBox(width: 8),
          Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
