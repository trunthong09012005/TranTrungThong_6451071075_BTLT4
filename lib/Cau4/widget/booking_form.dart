import 'package:flutter/material.dart';

class BookingForm extends StatefulWidget {
  const BookingForm({super.key});

  @override
  State<BookingForm> createState() => _BookingFormState();
}

class _BookingFormState extends State<BookingForm> {
  final _formKey = GlobalKey<FormState>();

  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  String service = "Dịch vụ 1";

  /// =========================
  /// PICK DATE
  /// =========================
  Future pickDate() async {
    final date = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
      initialDate: DateTime.now(),
    );

    if (date != null) {
      setState(() {
        selectedDate = date;
      });
    }
  }

  /// =========================
  /// PICK TIME + VALIDATE
  /// =========================
  Future pickTime() async {
    final time =
    await showTimePicker(context: context, initialTime: TimeOfDay.now());

    if (time == null) return;

    /// ❗ Nếu chọn hôm nay → không cho chọn giờ quá khứ
    if (selectedDate != null) {
      final now = DateTime.now();

      final pickedDateTime = DateTime(
        selectedDate!.year,
        selectedDate!.month,
        selectedDate!.day,
        time.hour,
        time.minute,
      );

      if (pickedDateTime.isBefore(now)) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text("Không thể chọn thời gian trong quá khứ")),
        );
        return;
      }
    }

    setState(() {
      selectedTime = time;
    });
  }

  /// =========================
  /// GHÉP DATE + TIME
  /// =========================
  DateTime? getSelectedDateTime() {
    if (selectedDate == null || selectedTime == null) return null;

    return DateTime(
      selectedDate!.year,
      selectedDate!.month,
      selectedDate!.day,
      selectedTime!.hour,
      selectedTime!.minute,
    );
  }

  /// =========================
  /// VALIDATE FORM
  /// =========================
  String? validateBooking() {
    if (selectedDate == null) return "Vui lòng chọn ngày";
    if (selectedTime == null) return "Vui lòng chọn giờ";

    final bookingTime = getSelectedDateTime();

    if (bookingTime!.isBefore(DateTime.now())) {
      return "Không được đặt lịch trong quá khứ";
    }

    return null;
  }

  /// =========================
  /// UI
  /// =========================
  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: ListView(
        children: [
          /// ===== CHỌN NGÀY =====
          ListTile(
            title: Text(
              selectedDate == null
                  ? "Chọn ngày"
                  : selectedDate.toString().split(" ")[0],
            ),
            trailing: const Icon(Icons.calendar_today),
            onTap: pickDate,
          ),

          /// ===== CHỌN GIỜ =====
          ListTile(
            title: Text(
              selectedTime == null
                  ? "Chọn giờ"
                  : selectedTime!.format(context),
            ),
            trailing: const Icon(Icons.access_time),
            onTap: pickTime,
          ),

          /// ===== DROPDOWN =====
          DropdownButtonFormField<String>(
            value: service,
            decoration: const InputDecoration(
              labelText: "Chọn dịch vụ",
            ),
            items: ["Dịch vụ 1", "Dịch vụ 2", "Dịch vụ 3"]
                .map(
                  (e) => DropdownMenuItem(
                value: e,
                child: Text(e),
              ),
            )
                .toList(),
            onChanged: (v) {
              setState(() {
                service = v!;
              });
            },
          ),

          const SizedBox(height: 30),

          /// ===== BUTTON =====
          ElevatedButton(
            onPressed: () {
              final error = validateBooking();

              if (error != null) {
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text(error)));
                return;
              }

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Đặt lịch thành công ✅")),
              );
            },
            child: const Text("Xác nhận đặt lịch"),
          )
        ],
      ),
    );
  }
}