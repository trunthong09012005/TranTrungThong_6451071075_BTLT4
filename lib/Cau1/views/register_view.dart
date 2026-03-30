import 'package:flutter/material.dart';
import '../widget/register_form.dart';

class RegisterView extends StatelessWidget {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Đăng ký tài khoản")),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: RegisterForm(),
      ),
    );
  }
}