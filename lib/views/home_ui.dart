import 'package:flutter_body_health_calculator_app/views/bmi_ui.dart';
import 'package:flutter_body_health_calculator_app/views/about_ui.dart';
import 'package:flutter_body_health_calculator_app/views/bmr_ui.dart';
import 'package:material_ui/material_ui.dart';

class HomeUI extends StatefulWidget {
  const HomeUI({super.key});

  @override
  State<HomeUI> createState() => _HomeUIState();
}

class _HomeUIState extends State<HomeUI> {
  // เปิดมาที่แท็บกลาง (About / Home) ตามรูป
  int _currentIndex = 1;

  // พื้นที่ body (กรอบประสีแดงในรูป) ให้สลับหน้าตามแท็บที่เลือก
  // เมื่อมีหน้าจริง (BmiUI, AboutUI, BmrUI) ให้แทนที่ Container ว่างด้านล่างได้เลย
    final List<Widget> _pages = const [
    BmiUi(),
    AboutUi(),
    BmrUi(),
  ];

  static const Color _primary = Color(0xFFE0501F);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFEF7FF),
      appBar: AppBar(
        backgroundColor: _primary,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'Body Health Calculator',
          style: TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFFFEF7FF),
        selectedItemColor: _primary,
        unselectedItemColor: Colors.black87,
        selectedFontSize: 8,
        unselectedFontSize: 8,
        iconSize: 18,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'BMI',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'About',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.badge),
            label: 'BMR',
          ),
        ],
      ),
    );
  }
}