import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import '../data/datasources/local_db.dart';
import '../data/datasources/gemini_service.dart';

final getIt = GetIt.instance;

void setupLocator() {
  getIt.allowReassignment = true;
  getIt.registerLazySingleton(() => ImagePicker());
  getIt.registerLazySingleton<GeminiService>(
    () => GeminiService(apiKey: dotenv.env['GEMINI_API_KEY'] ?? '', dio: Dio()),
  );
  // Database
  getIt.registerLazySingleton(() => LocalDbService());

  // Networking (Dio)
  final dio = Dio(
    BaseOptions(baseUrl: 'https://generativelanguage.googleapis.com'),
  );
  // เพิ่ม Interceptor ตามเกณฑ์
  dio.interceptors.add(LogInterceptor(responseBody: true));
  getIt.registerLazySingleton(() => dio);

  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) {
        print("Requesting to AI...");
        return handler.next(options);
      },
      onError: (e, handler) {
        print("AI Error: ${e.message}");
        return handler.next(e);
      },
    ),
  );

  // Services
  getIt.registerLazySingleton(
    () => GeminiService(
      apiKey: dotenv.env['GEMINI_API_KEY'] ?? '', // ส่ง API Key จาก .env
      dio: getIt<Dio>(), // ส่ง Dio ที่ลงทะเบียนไว้ด้านบน
    ),
  );
}
