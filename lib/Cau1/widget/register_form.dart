import 'package:flutter/material.dart';

class RegisterForm extends StatefulWidget {
  const RegisterForm({super.key});

  @override
  State<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passController = TextEditingController();

  bool agree = false;
  bool valid = false;
  bool hidePass = true;

  // kiểm tra form hợp lệ
  void checkValid() {
    setState(() {
      valid = _formKey.currentState?.validate() == true && agree;
    });
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Form(
        key: _formKey,
        onChanged: checkValid,
        child: Column(
          children: [
            const SizedBox(height: 20),

            // avatar icon
            const CircleAvatar(
              radius: 40,
              child: Icon(Icons.person, size: 40),
            ),

            const SizedBox(height: 20),

            /// Họ tên
            TextFormField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Họ và tên",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
              validator: (v) =>
              v == null || v.isEmpty ? "Không được để trống" : null,
            ),

            const SizedBox(height: 15),

            /// Email
            TextFormField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.email),
              ),
              validator: (v) {
                if (v == null || v.isEmpty) return "Không được rỗng";
                if (!RegExp(r'\S+@\S+\.\S+').hasMatch(v)) {
                  return "Email không hợp lệ";
                }
                return null;
              },
            ),

            const SizedBox(height: 15),

            /// Password
            TextFormField(
              controller: passController,
              obscureText: hidePass,
              decoration: InputDecoration(
                labelText: "Mật khẩu",
                border: const OutlineInputBorder(),
                prefixIcon: const Icon(Icons.lock),
                suffixIcon: IconButton(
                  icon: Icon(
                      hidePass ? Icons.visibility : Icons.visibility_off),
                  onPressed: () {
                    setState(() => hidePass = !hidePass);
                  },
                ),
              ),
              validator: (v) =>
              v != null && v.length >= 6 ? null : "Ít nhất 6 ký tự",
            ),

            /// Checkbox
            CheckboxListTile(
              value: agree,
              title: const Text("Tôi đồng ý điều khoản"),
              controlAffinity: ListTileControlAffinity.leading,
              onChanged: (v) {
                setState(() {
                  agree = v!;
                });
                checkValid();
              },
            ),

            const SizedBox(height: 20),

            /// Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: valid
                    ? () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text("Đăng ký thành công")),
                  );
                }
                    : null,
                child: const Text("Đăng ký"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}