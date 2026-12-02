// 162024023 - DIAH MEUTYA AFFIFAH
// CHALLENGE 5
import 'package:flutter/material.dart';

import 'screens/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cafe Diah',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF477FA8)),
        scaffoldBackgroundColor: const Color(0xFFFFF8ED),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFFFF8ED),
          foregroundColor: Color(0xFF304D63),
          centerTitle: true,
        ),
      ),
      home: const SplashScreen(),
    );
  }
}
