import 'package:hive/hive.dart';

part 'journal.g.dart';

@HiveType(typeId: 0) // <--- ต้องมีเลข TypeId (เริ่มที่ 0 ได้เลย)
class Journal extends HiveObject {
  @HiveField(0) // <--- ทุกตัวแปรที่อยากให้เซฟ ต้องใส่เลข Field
  late String title;

  @HiveField(1)
  late String rawText;

  @HiveField(2)
  late String summary;

  @HiveField(3)
  late DateTime createdAt;

  @HiveField(4)
  String? imagePath;
}
