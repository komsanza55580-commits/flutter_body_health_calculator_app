// ignore_for_file: sort_child_properties_last

import 'package:flutter/material.dart';

class BmiUi extends StatefulWidget {
  const BmiUi({super.key});

  @override
  State<BmiUi> createState() => _BmiUiState();
}

class _BmiUiState extends State<BmiUi> {
  TextEditingController weightCtrl = TextEditingController();
  TextEditingController heightCtrl = TextEditingController();

  String bmiShowValue = '0.00';
  String bmiShowResult = 'การแปรผล';

  @override
  void dispose() {
    weightCtrl.dispose();
    heightCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    // ไม่มี Scaffold/AppBar เพราะ HomeUi มีให้แล้ว
    return Container(
      color: Colors.white,
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(55),
          child: Center(
            child: Column(
              children: [
                Text(
                  'คำนวณหาค่าดัชนีมวลกาย (BMI)',
                  style: TextStyle(
                    fontSize: w * 0.055,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: h * 0.025),
                Image.asset(
                  'assets/images/bmi.png',
                  width: w * 0.35,
                ),
                SizedBox(height: h * 0.025),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'น้ำหนัก (kg.)',
                    style: TextStyle(fontSize: w * 0.045),
                  ),
                ),
                SizedBox(height: h * 0.01),
                TextField(
                  controller: weightCtrl,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                    hintText: 'กรอกน้ำหนักของคุณ',
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
                SizedBox(height: h * 0.025),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'ส่วนสูง (cm.)',
                    style: TextStyle(fontSize: w * 0.045),
                  ),
                ),
                SizedBox(height: h * 0.01),
                TextField(
                  controller: heightCtrl,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                    hintText: 'กรอกส่วนสูงของคุณ',
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
                SizedBox(height: h * 0.028),
                ElevatedButton(
                  onPressed: () {
                    if (weightCtrl.text.isEmpty || heightCtrl.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('กรุณากรอกข้อมูลให้ครบถ้วน'),
                          duration: Duration(seconds: 2),
                          backgroundColor: Colors.red,
                        ),
                      );
                      return;
                    }

                    double? weight = double.tryParse(weightCtrl.text);
                    double? heightCm = double.tryParse(heightCtrl.text);

                    if (weight == null || heightCm == null || heightCm <= 0) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('กรุณากรอกตัวเลขให้ถูกต้อง'),
                          duration: Duration(seconds: 2),
                          backgroundColor: Colors.red,
                        ),
                      );
                      return;
                    }

                    double height = heightCm / 100;
                    double bmi = weight / (height * height);

                    setState(() {
                      bmiShowValue = bmi.toStringAsFixed(2);
                      if (bmi < 18.5) {
                        bmiShowResult = 'น้ำหนักต่ำกว่าเกณฑ์';
                      } else if (bmi <= 22.9) {
                        bmiShowResult = 'น้ำหนักสมส่วน';
                      } else if (bmi <= 24.9) {
                        bmiShowResult = 'น้ำหนักเกิน';
                      } else if (bmi <= 29.9) {
                        bmiShowResult = 'โรคอ้วนระดับ 1';
                      } else {
                        bmiShowResult = 'โรคอ้วนระดับ 2';
                      }
                    });
                  },
                  child: Text(
                    'คำนวณ BMI',
                    style: TextStyle(fontSize: w * 0.045, color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrange,
                    fixedSize: Size(w, h * 0.07),
                  ),
                ),
                SizedBox(height: h * 0.015),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      weightCtrl.clear();
                      heightCtrl.clear();
                      bmiShowValue = '0.00';
                      bmiShowResult = 'การแปรผล';
                    });
                  },
                  child: Text(
                    'ล้างข้อมูล',
                    style: TextStyle(fontSize: w * 0.045, color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                    fixedSize: Size(w, h * 0.07),
                  ),
                ),
                SizedBox(height: h * 0.025),
                Container(
                  width: w,
                  height: h * 0.18,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.green[100],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'BMI',
                        style: TextStyle(
                          fontSize: w * 0.045,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        bmiShowValue,
                        style: TextStyle(
                          fontSize: w * 0.1,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepOrange,
                        ),
                      ),
                      Text(
                        bmiShowResult,
                        style: TextStyle(
                          fontSize: w * 0.045,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}