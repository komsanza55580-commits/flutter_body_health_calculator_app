import 'package:flutter/material.dart';
import 'bmi_ui.dart';
import 'about_ui.dart';
import 'bmr_ui.dart';

class HomeUi extends StatefulWidget {
  const HomeUi({super.key});

  @override
  State<HomeUi> createState() => _HomeUiState();
}

class _HomeUiState extends State<HomeUi> {
  // null = หน้า Home (ว่างเปล่า) ยังไม่ได้เลือกแท็บไหน
  int? _currentIndex;

  // เรียงตามแท็บ: BMI, About, BMR
  final List<Widget> _pages = [
    BmiUi(),
    AboutUi(),
    BmrUi(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCF7FF),
      appBar: AppBar(
        title: const Text(
          'Body Health Calculator',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFD9380F),
        automaticallyImplyLeading: false,
      ),
      // ยังไม่เลือกแท็บ = หน้า Home ว่างเปล่า
      // IndexedStack เก็บสถานะแต่ละหน้าไว้ ค่าที่กรอกไม่หายเวลาสลับแท็บ
      body: _currentIndex == null
          ? const SizedBox.expand()
          : IndexedStack(
              index: _currentIndex!,
              children: _pages,
            ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex ?? 0,
        onTap: (index) => setState(() => _currentIndex = index),
        // ตอนอยู่หน้า Home ไม่ให้แท็บไหนดูถูกเลือก
        selectedItemColor: _currentIndex == null
            ? Colors.grey
            : const Color(0xFFD9380F),
        unselectedItemColor: Colors.grey,
        backgroundColor: const Color(0xFFFCF7FF),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'BMI'),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'About'),
          BottomNavigationBarItem(
              icon: Icon(Icons.fitness_center), label: 'BMR'),
        ],
      ),
    );
  }
}