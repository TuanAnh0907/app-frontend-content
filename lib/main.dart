import 'package:app_doctruyen/core/network/dio_client.dart';
import 'package:app_doctruyen/core/router/app_router.dart';
import 'package:app_doctruyen/data/services/api_service.dart';
import 'package:app_doctruyen/data/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initServices();
  runApp(const MyApp());
}

Future<void> initServices() async {
  // Đăng ký DioClient đầu tiên vì AuthService và ApiService đều cần nó
  Get.put(DioClient(), permanent: true);

  // Khởi tạo AuthService (sẽ tự động xin Guest Token nếu cần)
  await Get.putAsync(() => AuthService().init(), permanent: true);

  // Các service khác
  Get.put(ApiService(), permanent: true);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'THIÊN ĐẠO THƯ VIỆN',
      debugShowCheckedModeBanner: false,
      routerConfig: appRouter,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF1E1E1E),
        textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
        colorScheme: const ColorScheme.dark(primary: Colors.amber, secondary: Colors.amberAccent),
      ),
    );
  }
}
