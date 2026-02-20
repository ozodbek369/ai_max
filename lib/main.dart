import 'package:ai_max/core/widgets/main_app.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AI-Max',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Alexandria',
      ),
      home: const MainAppScreen(), // 🔥 BARCHA NAV SHU YERDA
    );
  }
}