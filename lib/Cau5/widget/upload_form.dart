import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

class UploadForm extends StatefulWidget {
  const UploadForm({super.key});

  @override
  State<UploadForm> createState() => _UploadFormState();
}

class _UploadFormState extends State<UploadForm> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();

  bool confirm = false;
  String? fileName;

  // ================= PICK FILE =================
  Future pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'docx'],
    );

    if (result != null) {
      setState(() {
        fileName = result.files.single.name;
      });
    }
  }

  // ================= SUBMIT =================
  void submit() {
    if (!_formKey.currentState!.validate()) return;

    if (fileName == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Vui lòng upload CV")),
      );
      return;
    }

    if (!confirm) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Xác nhận thông tin trước khi nộp")),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Nộp hồ sơ thành công")),
    );
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: ListView(
        children: [
          /// NAME
          TextFormField(
            controller: nameController,
            decoration: const InputDecoration(labelText: "Họ và tên"),
            validator: (v) =>
            v == null || v.isEmpty ? "Không được để trống" : null,
          ),

          const SizedBox(height: 15),

          /// EMAIL
          TextFormField(
            controller: emailController,
            decoration: const InputDecoration(labelText: "Email"),
            validator: (v) {
              if (v == null || v.isEmpty) {
                return "Không được để trống";
              }
              if (!v.contains("@")) {
                return "Email không hợp lệ";
              }
              return null;
            },
          ),

          const SizedBox(height: 20),

          /// FILE PICKER
          const Text("File CV (PDF, DOCX)"),

          Row(
            children: [
              ElevatedButton(
                onPressed: pickFile,
                child: const Text("Chọn tệp CV"),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  fileName ?? "Chưa chọn file",
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          /// CHECKBOX
          CheckboxListTile(
            title: const Text("Tôi xác nhận thông tin là chính xác"),
            value: confirm,
            onChanged: (v) {
              setState(() => confirm = v!);
            },
          ),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: submit,
            child: const Text("Nộp hồ sơ"),
          ),
        ],
      ),
    );
  }
}