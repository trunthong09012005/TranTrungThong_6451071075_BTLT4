import 'package:flutter/material.dart';
import '../widget/survey_form.dart';

class SurveyView extends StatelessWidget {
  const SurveyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Form khảo sát")),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: SurveyForm(),
      ),
    );
  }
}