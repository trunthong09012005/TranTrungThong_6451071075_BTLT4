import 'package:flutter/material.dart';
import '../widget/booking_form.dart';

class BookingView extends StatelessWidget {
  const BookingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Đặt lịch hẹn")),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: BookingForm(),
      ),
    );
  }
}