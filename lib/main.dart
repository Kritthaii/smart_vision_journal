import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart'; // เปลี่ยนเป็น Hive
import 'package:smart_vision_journal/core/di.dart';
import 'package:smart_vision_journal/core/router/app_router.dart';
import 'data/models/journal.dart'; // ไฟล์ Model ของเรา
import 'data/datasources/local_db.dart'; // เพื่อเรียกใช้ชื่อ Box
import 'package:flutter_dotenv/flutter_dotenv.dart';

final _appRouter = AppRouter();
void main() async {
  // 1. ตรวจสอบว่า Flutter Binding พร้อมทำงาน
  WidgetsFlutterBinding.ensureInitialized();
  // โหลดค่า environment จากไฟล์ .env ก่อนใช้งาน DI ที่ต้องการ API Key
  await dotenv.load(fileName: ".env");
  setupLocator();
  // 2. เริ่มต้น Hive สำหรับ Flutter (รองรับทั้ง Web และ Mobile)
  await Hive.initFlutter();

  // 3. ลงทะเบียน Adapter (ไฟล์ที่เจนจาก build_runner)
  // เพื่อให้ Hive รู้จักวิธีเก็บข้อมูลคลาส Journal
  Hive.registerAdapter(JournalAdapter());

  // 4. เปิดกล่อง (Box) สำหรับเก็บข้อมูล เตรียมพร้อมใช้งานทั้งแอป
  await Hive.openBox<Journal>(LocalDbService.boxName);

  // Debug: ดูจำนวนบันทึกที่โหลดออกมาจาก Hive
  // (ถ้าจำนวนเป็น 0 หลังจาก restart, แสดงว่าข้อมูลไม่ถูกเก็บลง disk)
  final box = Hive.box<Journal>(LocalDbService.boxName);
  debugPrint('Hive box has ${box.length} entries');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ProviderScope(
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: Colors.deepPurple,
        ),
        // 2. ใส่การตั้งค่า Router
        routerConfig: _appRouter.config(),
      ),
    );
  }
}
