import 'package:flutter/material.dart';
import 'package:flutter_application_1/views/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Yerel Pazar',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2D5A27),
          primary: const Color(0xFF2D5A27),
        ),
        scaffoldBackgroundColor: const Color(0xFFF8FAF7),
      ),
      home: const HomeScreen(),
    );
  }
}
