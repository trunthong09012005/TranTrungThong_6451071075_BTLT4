import 'package:flutter/material.dart';
import '../views/upload_view.dart';

class UploadApp extends StatelessWidget {
  const UploadApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: UploadView(),
    );
  }
}