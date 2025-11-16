import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/safespot_screen.dart';
import 'screens/spot_share_screen.dart';
import 'screens/settings_screen.dart';

// 👇 변경: main() → Future<void> main() async
Future<void> main() async {
  // 👇 추가: .env 파일 로드
  await dotenv.load(fileName: ".env");

  runApp(const SafeWayApp());
}

class SafeWayApp extends StatelessWidget {
  const SafeWayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SafeWay',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF2567E8),
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2567E8),
        ),
      ),
      // 앱 시작 시 로그인 화면부터 시작
      initialRoute: '/login',
      // 화면 라우트 정의
      routes: {
        '/login': (context) => const LoginScreen(),
        '/home': (context) => const HomeScreen(),
        '/safespot': (context) => const SafeSpotScreen(),
        '/spot_share': (context) => const SpotShareScreen(),
        '/settings': (context) => const SettingsScreen(),
      },
    );
  }
}
