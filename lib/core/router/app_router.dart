import 'package:auto_route/auto_route.dart';
import '../../presentation/screens/home_screen.dart';
import '../../presentation/screens/pick_image_screen.dart';
import '../../presentation/screens/journal_detail_screen.dart';
import '../../data/models/journal.dart';
import 'package:flutter/material.dart';

part 'app_router.gr.dart'; // ไฟล์ที่จะถูกเจ็นออกมา

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    // หน้าแรก
    AutoRoute(page: HomeRoute.page, initial: true),
    // หน้าเลือกรูป
    AutoRoute(page: PickImageRoute.page),
    // หน้าละเอียด (มีการส่งพารามิเตอร์)
    AutoRoute(page: JournalDetailRoute.page),
  ];
}
