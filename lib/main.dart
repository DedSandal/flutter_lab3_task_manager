import 'package:flutter/material.dart';

// Імпорт модулів (екранів) додатку для забезпечення навігації
import 'pages/splash_screen.dart';
import 'pages/login_page.dart' hide HomeTask;
import 'pages/registration_page.dart';
import 'pages/home_page.dart';
import 'pages/home_task.dart';
import 'pages/home_new_task.dart';
import 'pages/mailboxes_page.dart';
import 'pages/weekly_view_page.dart';
import 'pages/mountly_viev_page.dart';

// Головна точка входу (Entry Point) програми.
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Task Manager',
      
      // Імплементація глобальної дизайн-системи
      theme: ThemeData(
        // Встановлення DM Sans як базового шрифту для всього додатка.
        // Це автоматично застосовує типографіку до всіх віджетів Text.
        fontFamily: 'DM Sans', 

        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF21262C)),
        useMaterial3: true,
      ),
    
      // Визначення стартового екрана
      home: const WeeklyViewPage(), 
    );
  }
}