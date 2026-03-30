import 'package:flutter/material.dart';
import '../widget/profile_form.dart';

class ProfileView extends StatelessWidget {
  ProfileView({super.key});

  /// key gọi submit từ ngoài
  final GlobalKey<ProfileFormState> formKey =
  GlobalKey<ProfileFormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("FORM THÔNG TIN CÁ NHÂN"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ProfileForm(key: formKey),
      ),

      /// ✅ NÚT LƯU (SUBMIT)
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          formKey.currentState?.submit(context);
        },
        child: const Icon(Icons.save),
      ),
    );
  }
}