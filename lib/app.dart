import 'package:flutter/material.dart';

import 'pages/pomodoro_page.dart';

class PomodoroApp extends StatelessWidget {
  const PomodoroApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pomodoro Estudantil',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFEF6A73),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF17191F),
      ),
      home: const PomodoroPage(),
    );
  }
}
