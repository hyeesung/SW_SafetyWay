import 'package:flutter/material.dart';
import 'home_screen.dart';              // ✅ 같은 폴더
import 'safespot_screen.dart';          // ✅ 같은 폴더
import 'settings_screen.dart';          // ✅ 같은 폴더


class SpotShareScreen extends StatefulWidget {
  const SpotShareScreen({super.key});

  @override
  State<SpotShareScreen> createState() => _SpotShareScreenState();
}

class _SpotShareScreenState extends State<SpotShareScreen> {
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Container(
        width: screenWidth,
        height: screenHeight,
        decoration: const BoxDecoration(color: Colors.white),
        child: Stack(
          children: [
            // 1. 상단 상태 표시줄 영역
            Positioned(
              left: 0,
              top: 0,
              child: Container(
                width: screenWidth,
                height: 32,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 18,
                          height: 18,
                        ),
                        Container(width: 18, height: 18),
                        Container(
                          width: 18.75,
                          height: 18.75,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // 2. 하단 파란색 배경 영역
            Positioned(
              left: 0,
              top: screenHeight * 0.35,
              child: Container(
                width: screenWidth,
                height: screenHeight * 0.65,
                decoration: const BoxDecoration(
                  color: Color(0xFF2567E8),
                ),
              ),
            ),

            // 3. 위치 사진 영역 (큰 사진)
            Positioned(
              left: (screenWidth - 342) / 2,
              top: screenHeight * 0.18,
              child: Container(
                width: 342,
                height: 318,
                decoration: ShapeDecoration(
                  image: const DecorationImage(
                    image: NetworkImage("https://placehold.co/342x318?text=Location"),
                    fit: BoxFit.fill,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
            ),

            // 4. 사용자 이름 (흰색 텍스트)
            Positioned(
              left: (screenWidth - 308) / 2,
              top: screenHeight * 0.08,
              child: const SizedBox(
                width: 308,
                height: 56,
                child: Text(
                  '000님의 위치',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 50,
                    fontWeight: FontWeight.w700,
                    height: 1.10,
                    letterSpacing: -0.24,
                  ),
                ),
              ),
            ),

            // 5. 주소 정보 (하단 파란 배경 위)
            Positioned(
              left: (screenWidth - 304) / 2,
              top: screenHeight * 0.58,
              child: const SizedBox(
                width: 304,
                child: Text(
                  '경기 의정부시 호암로 95\n기도관 2층 2000호',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.w900,
                    height: 1.83,
                    letterSpacing: -0.24,
                  ),
                ),
              ),
            ),

            // 6. 사용자 이름 중복 텍스트 (디자인 오버레이)
            Positioned(
              left: (screenWidth - 345) / 2,
              top: screenHeight * 0.11,
              child: const SizedBox(
                width: 345,
                height: 56,
                child: Text(
                  '000님의 위치',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFF2567E8),
                    fontSize: 50,
                    fontWeight: FontWeight.w700,
                    height: 1.10,
                    letterSpacing: -0.24,
                  ),
                ),
              ),
            ),

            // 7. 위치 공유 버튼 섹션 (하단)
            Positioned(
              left: 0,
              bottom: 90,
              child: Container(
                width: screenWidth,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('위치 공유 중지됨'),
                            duration: Duration(seconds: 2),
                          ),
                        );
                      },
                      child: const Text(
                        '위치 공유 중지',
                        style: TextStyle(
                          color: Color(0xFF2567E8),
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // 8. 하단 네비게이션 바
            Positioned(
              left: 0,
              bottom: 0,
              child: Container(
                width: screenWidth,
                height: 90,
                decoration: const BoxDecoration(
                  color: Color(0xFF2567E8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    // 설정 아이콘
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SettingsScreen(),
                          ),
                        );
                      },
                      child: const Icon(
                        Icons.settings_outlined,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),

                    // 안전시설 아이콘
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SafeSpotScreen(),
                          ),
                        );
                      },
                      child: const Icon(
                        Icons.local_police_outlined,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),

                    // 홈 아이콘
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const HomeScreen(),
                          ),
                        );
                      },
                      child: const Icon(
                        Icons.home_outlined,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),

                    // 위치 공유 아이콘 (현재 선택됨)
                    Container(
                      width: 50,
                      height: 50,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.share,
                        color: Color(0xFF2567E8),
                        size: 28,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
