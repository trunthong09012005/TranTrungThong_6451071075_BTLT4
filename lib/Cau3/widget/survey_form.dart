import 'package:flutter/material.dart';

class SurveyForm extends StatefulWidget {
  const SurveyForm({super.key});

  @override
  State<SurveyForm> createState() => _SurveyFormState();
}

class _SurveyFormState extends State<SurveyForm> {
  final _formKey = GlobalKey<FormState>();

  Map<String, bool> hobbies = {
    "Phim ảnh": false,
    "Thể thao": false,
    "Âm nhạc": false,
    "Du lịch": false,
  };

  String satisfaction = "Hài lòng";
  final noteController = TextEditingController();

  bool validateCheckbox() {
    return hobbies.values.any((e) => e);
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: ListView(
        children: [
          const Text("Sở thích", style: TextStyle(fontSize: 18)),

          ...hobbies.keys.map((key) {
            return CheckboxListTile(
              title: Text(key),
              value: hobbies[key],
              onChanged: (v) {
                setState(() {
                  hobbies[key] = v!;
                });
              },
            );
          }),

          const SizedBox(height: 10),

          const Text("Mức độ hài lòng"),

          RadioListTile(
            value: "Hài lòng",
            groupValue: satisfaction,
            title: const Text("Hài lòng"),
            onChanged: (v) => setState(() => satisfaction = v!),
          ),
          RadioListTile(
            value: "Bình thường",
            groupValue: satisfaction,
            title: const Text("Bình thường"),
            onChanged: (v) => setState(() => satisfaction = v!),
          ),
          RadioListTile(
            value: "Chưa hài lòng",
            groupValue: satisfaction,
            title: const Text("Chưa hài lòng"),
            onChanged: (v) => setState(() => satisfaction = v!),
          ),

          TextFormField(
            controller: noteController,
            decoration: const InputDecoration(labelText: "Ghi chú thêm"),
          ),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: () {
              if (!validateCheckbox()) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                      content: Text("Phải chọn ít nhất 1 sở thích")),
                );
                return;
              }

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Gửi khảo sát thành công")),
              );
            },
            child: const Text("Gửi khảo sát"),
          )
        ],
      ),
    );
  }
}