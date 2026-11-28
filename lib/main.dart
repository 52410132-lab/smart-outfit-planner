import 'package:flutter/material.dart';

import 'page1.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Outfit Planner',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF5EFE7),
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.brown),
      ),
      home: const Page1(),
    );
  }
}
