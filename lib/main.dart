import 'package:flutter/material.dart';

// Імпорт модулів (екранів) додатку для забезпечення глобальної навігації
import 'pages/splash_screen.dart';
import 'pages/login_page.dart'; 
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
        fontFamily: 'DM Sans', 
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF21262C)),
        useMaterial3: true,
      ),
    
      // АРХІТЕКТУРНЕ РІШЕННЯ: Заміна жорстко заданого екрана (home) на динамічний роутинг.
      // Визначаємо стартовий екран системи (Initial Route).
      initialRoute: '/', 
      
      // Глобальний словник маршрутів (Routing Table).
      // Забезпечує централізоване управління навігацією додатку згідно з п. 1.1 методичних вказівок.
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginPage(),
        '/register': (context) => const RegistrationPage(),
        '/home': (context) => const HomePage(),
        '/mailboxes': (context) => const MailboxesPage(),
        '/weekly': (context) => const WeeklyViewPage(),
        '/monthly': (context) => const MountlyVievPage(), // Використовуємо твою назву класу
        '/newTask': (context) => const HomeNewTask(),
        '/task': (context) => const HomeTask(),
      },
    );
  }
}