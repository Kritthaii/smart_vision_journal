import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/di.dart';
import '../../data/datasources/local_db.dart';
import '../../data/models/journal.dart';

// สร้าง Provider ที่คอยจัดการ List ของ Journal
final journalProvider = StateNotifierProvider<JournalNotifier, List<Journal>>((
  ref,
) {
  return JournalNotifier(getIt<LocalDbService>());
});

class JournalNotifier extends StateNotifier<List<Journal>> {
  final LocalDbService _dbService;

  JournalNotifier(this._dbService) : super([]) {
    loadJournals(); // โหลดข้อมูลทันทีที่สร้าง Provider
  }

  // ดึงข้อมูลจาก Hive มาเก็บไว้ใน State
  void loadJournals() {
    state = _dbService.getAllJournals();
  }

  // ฟังก์ชันเพิ่มข้อมูล (จะเรียกใช้หลังจาก AI สรุปเสร็จ)
  Future<void> addJournal(Journal journal) async {
    await _dbService.saveJournal(journal);
    loadJournals(); // อัปเดต State ใหม่ ข้อมูลจะเด้งขึ้นหน้าจอทันที
  }

  // ฟังก์ชันลบข้อมูล
  Future<void> deleteJournal(Journal journal) async {
    await _dbService.deleteJournal(journal);
    loadJournals(); // อัปเดต State หลังลบ
  }
}
