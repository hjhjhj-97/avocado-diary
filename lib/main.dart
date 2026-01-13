import 'package:avocado_diary/views/diary/diary_write_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const AvocadiaryApp());
}

class AvocadiaryApp extends StatelessWidget {
  const AvocadiaryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '아보카도다이어리',
      debugShowCheckedModeBanner: false,
      // 앱 전체 테마 설정
      theme: ThemeData(
        useMaterial3: true,
        // 배경색: Background (아이보리)
        scaffoldBackgroundColor: const Color(0xFFFEFAE0),
        // 포인트 색상: Primary (차분한 브라운)
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFD4A373),
          primary: const Color(0xFFD4A373),
          secondary: const Color(0xFFCCD5AE), // 보조: Avocado Flesh
          surface: const Color(0xFFFAEDCD),   // 카드 및 입력창 배경
        ),
        // 텍스트 테마 (현정님의 편안한 분위기에 맞춘 설정)
        textTheme: const TextTheme(
          headlineMedium: TextStyle(
            color: Color(0xFFD4A373),
            fontWeight: FontWeight.bold,
          ),
          bodyLarge: TextStyle(color: Colors.black87),
        ),
        // 하단 네비게이션 바 테마
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Color(0xFFE9EDC9),
          selectedItemColor: Color(0xFFD4A373),
          unselectedItemColor: Colors.black54,
        ),
      ),
      home: const MainDashboard(),
    );
  }
}

class MainDashboard extends StatefulWidget {
  const MainDashboard({super.key});

  @override
  State<MainDashboard> createState() => _MainDashboardState();
}

class _MainDashboardState extends State<MainDashboard> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const Center(child: Text('여기는 홈 대시보드입니다 🥑')),
    const DiaryWriteScreen(), // 작성 화면 연결
    const Center(child: Text('기록 목록 페이지입니다')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Scaffold의 나머지 설정은 기존과 동일합니다
      body: IndexedStack( // 페이지 상태 유지를 위해 IndexedStack 사용 권장
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: '홈'),
          BottomNavigationBarItem(icon: Icon(Icons.edit), label: '기록하기'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_month), label: '목록'),
        ],
      ),
    );
  }
}