import 'package:flutter/material.dart';

import 'Cau1/apps/register_app.dart';
import 'Cau2/apps/profile_app.dart';
import 'Cau3/apps/survey_app.dart';
import 'Cau4/apps/booking_app.dart';
import 'Cau5/apps/upload_app.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MenuPage(),
    );
  }
}

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("BÀI TẬP CHƯƠNG 6"),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          buildButton(context, "Bài 1 - Form Đăng Ký", const RegisterApp()),
          buildButton(context, "Bài 2 - Form Cá Nhân", const ProfileApp()),
          buildButton(context, "Bài 3 - Form Khảo Sát", const SurveyApp()),
          buildButton(context, "Bài 4 - Form Đặt Lịch", const BookingApp()),
          buildButton(context, "Bài 5 - Upload Hồ Sơ", const UploadApp()),
        ],
      ),
    );
  }

  Widget buildButton(BuildContext context, String title, Widget page) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.all(15),
        ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => page),
          );
        },
        child: Text(title),
      ),
    );
  }
}