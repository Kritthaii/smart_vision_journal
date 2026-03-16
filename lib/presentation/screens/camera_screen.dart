// import 'package:camera/camera.dart';
// import 'package:flutter/material.dart';
// import '../../data/datasources/ml_kit_service.dart';
// import '../../data/datasources/gemini_service.dart';
// import '../../data/datasources/local_db.dart';
// import '../../data/models/journal.dart';
// import '../../main.dart'; // เพื่อเข้าถึง Isar instance

// class CameraScreen extends StatefulWidget {
//   const CameraScreen({super.key});

//   @override
//   State<CameraScreen> createState() => _CameraScreenState();
// }

// class _CameraScreenState extends State<CameraScreen> {
//   CameraController? _controller;
//   bool _isProcessing = false;
//   final _mlKitService = MlKitService();
//   final _geminiService = GeminiService(); // อย่าลืมใส่ API Key ในคลาสนี้นะครับ

//   @override
//   void initState() {
//     super.initState();
//     _initializeCamera();
//   }

//   Future<void> _initializeCamera() async {
//     final cameras = await availableCameras();
//     if (cameras.isEmpty) return;

//     _controller = CameraController(cameras.first, ResolutionPreset.high);
//     await _controller!.initialize();
//     if (!mounted) return;
//     setState(() {});
//   }

//   // --- ฟังชั่นหัวใจหลัก: ถ่ายรูปและประมวลผล ---
//   Future<void> _takePictureAndProcess() async {
//     if (_controller == null ||
//         !_controller!.value.isInitialized ||
//         _isProcessing)
//       return;

//     try {
//       setState(() => _isProcessing = true);

//       // 1. ถ่ายรูป
//       final XFile photo = await _controller!.takePicture();

//       // 2. OCR: ดึงข้อความจากภาพ
//       final String rawText = await _mlKitService.extractTextFromImage(
//         photo.path,
//       );

//       if (rawText.isEmpty) {
//         throw 'ไม่พบข้อความในรูปภาพ กรุณาลองใหม่ครับ';
//       }

//       // 3. AI: สรุปข้อความด้วย Gemini
//       final String summary = await _geminiService.summarizeText(rawText);

//       // 4. Save: บันทึกลง Isar Database
//       final newJournal = Journal()
//         ..title = "บันทึกใหม่ ${DateTime.now().hour}:${DateTime.now().minute}"
//         ..rawText = rawText
//         ..summary = summary
//         ..imagePath = photo.path
//         ..createdAt = DateTime.now();

//       final dbService = LocalDbService(isar); // 'isar' มาจาก main.dart
//       await dbService.saveJournal(newJournal);

//       // เสร็จแล้วกลับหน้าหลัก
//       if (mounted) {
//         ScaffoldMessenger.of(
//           context,
//         ).showSnackBar(const SnackBar(content: Text('บันทึกสำเร็จแล้ว! ✨')));
//         Navigator.pop(context);
//       }
//     } catch (e) {
//       if (mounted) {
//         ScaffoldMessenger.of(
//           context,
//         ).showSnackBar(SnackBar(content: Text('เกิดข้อผิดพลาด: $e')));
//       }
//     } finally {
//       if (mounted) setState(() => _isProcessing = false);
//     }
//   }

//   @override
//   void dispose() {
//     _controller?.dispose();
//     _mlKitService.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (_controller == null || !_controller!.value.isInitialized) {
//       return const Scaffold(body: Center(child: CircularProgressIndicator()));
//     }

//     return Scaffold(
//       body: Stack(
//         children: [
//           // Camera Preview
//           Positioned.fill(child: CameraPreview(_controller!)),

//           // Overlay ตอนกำลังประมวลผล
//           if (_isProcessing)
//             Container(
//               color: Colors.black54,
//               child: const Center(
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     CircularProgressIndicator(color: Colors.white),
//                     SizedBox(height: 16),
//                     Text(
//                       'AI กำลังอ่านและสรุปข้อมูล...',
//                       style: TextStyle(color: Colors.white),
//                     ),
//                   ],
//                 ),
//               ),
//             ),

//           // ปุ่มถ่ายรูป
//           Align(
//             alignment: Alignment.bottomCenter,
//             child: Padding(
//               padding: const EdgeInsets.only(bottom: 40),
//               child: FloatingActionButton(
//                 onPressed: _isProcessing ? null : _takePictureAndProcess,
//                 backgroundColor: Colors.white,
//                 child: const Icon(
//                   Icons.camera_alt,
//                   color: Colors.black,
//                   size: 30,
//                 ),
//               ),
//             ),
//           ),

//           // ปุ่มปิด
//           Positioned(
//             top: 40,
//             left: 20,
//             child: IconButton(
//               icon: const Icon(Icons.close, color: Colors.white, size: 30),
//               onPressed: () => Navigator.pop(context),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
