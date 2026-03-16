import 'package:hive/hive.dart';
import '../models/journal.dart';

class LocalDbService {
  // ชื่อของ Box ที่เราจะใช้เก็บข้อมูล
  static const String boxName = 'journals_box';

  // 1. บันทึกข้อมูล
  Future<void> saveJournal(Journal journal) async {
    final box = Hive.box<Journal>(boxName);
    await box.add(journal); // คำสั่ง add จะเขียนข้อมูลลง Disk ทันที
  }

  // 2. ดึงข้อมูลทั้งหมด
  List<Journal> getAllJournals() {
    final box = Hive.box<Journal>(boxName);
    // .values.toList() จะไปดึงข้อมูลที่เซฟอยู่ในเครื่องมาให้
    return box.values.toList().reversed.toList();
  }

  // 3. ค้นหา
  List<Journal> searchJournals(String query) {
    final box = Hive.box<Journal>(boxName);
    return box.values
        .where(
          (item) =>
              item.title.toLowerCase().contains(query.toLowerCase()) ||
              item.summary.toLowerCase().contains(query.toLowerCase()),
        )
        .toList();
  }

  // 4. ลบข้อมูล
  Future<void> deleteJournal(Journal journal) async {
    await journal.delete(); // ขอบคุณ HiveObject ที่ทำให้ลบได้ง่ายๆ แบบนี้
  }
}
