import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:uni_terms/view/screens/auth/signup_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: SignupPage(),
    );
  }
}
