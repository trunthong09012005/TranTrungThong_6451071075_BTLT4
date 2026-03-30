import 'package:flutter/material.dart';

class ProfileForm extends StatefulWidget {
  const ProfileForm({super.key});

  @override
  State<ProfileForm> createState() => ProfileFormState();
}

/// ⚠️ PHẢI PUBLIC để GlobalKey gọi được
class ProfileFormState extends State<ProfileForm> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final ageController = TextEditingController();

  String gender = "Nam";
  String marital = "Độc thân";
  double income = 10;

  /// ✅ Hàm submit gọi từ View
  void submit(BuildContext context) {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Lưu thành công")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: ListView(
        children: [
          /// Họ tên
          TextFormField(
            controller: nameController,
            decoration: const InputDecoration(
              labelText: "Họ tên",
            ),
            validator: (v) =>
            v == null || v.isEmpty ? "Không được rỗng" : null,
          ),

          /// Tuổi
          TextFormField(
            controller: ageController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: "Tuổi",
            ),
            validator: (v) {
              if (v == null || v.isEmpty) return "Nhập tuổi";
              final age = int.tryParse(v);
              if (age == null || age <= 0) {
                return "Tuổi phải > 0";
              }
              return null;
            },
          ),

          const SizedBox(height: 10),

          /// Giới tính
          DropdownButtonFormField<String>(
            value: gender,
            decoration:
            const InputDecoration(labelText: "Giới tính"),
            items: ["Nam", "Nữ"]
                .map((e) =>
                DropdownMenuItem(value: e, child: Text(e)))
                .toList(),
            onChanged: (v) => setState(() => gender = v!),
          ),

          const SizedBox(height: 10),

          /// Hôn nhân
          const Text(
            "Tình trạng hôn nhân",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),

          RadioListTile(
            title: const Text("Độc thân"),
            value: "Độc thân",
            groupValue: marital,
            onChanged: (v) => setState(() => marital = v!),
          ),

          RadioListTile(
            title: const Text("Kết hôn"),
            value: "Kết hôn",
            groupValue: marital,
            onChanged: (v) => setState(() => marital = v!),
          ),

          const SizedBox(height: 10),

          /// Slider thu nhập
          Text(
            "Thu nhập: ${income.toStringAsFixed(0)} triệu",
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),

          Slider(
            min: 0,
            max: 50,
            divisions: 10,
            value: income,
            label: income.toString(),
            onChanged: (v) => setState(() => income = v),
          ),

          const SizedBox(height: 80), // chừa chỗ FAB
        ],
      ),
    );
  }
}