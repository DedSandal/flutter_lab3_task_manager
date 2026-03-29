import 'package:flutter/material.dart';

// 1. Архітектурний рефакторинг: зміна типу віджета на StatefulWidget
// Це необхідно для отримання доступу до методів життєвого циклу (Lifecycle hooks),
// зокрема initState(), який ініціює таймер завантаження.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Запуск асинхронної операції переходу відразу після монтування віджета в дерево
    _navigateToLogin();
  }

  // 2. Імплементація асинхронної функції маршрутизації
  Future<void> _navigateToLogin() async {
    // Штучна затримка потоку виконання (Timer) для демонстрації брендингу
    await Future.delayed(const Duration(seconds: 3));

    // Валідація стану монтування (Best Practice).
    // Запобігає витоку пам'яті (Memory Leak), якщо користувач згорнув додаток до завершення таймера.
    if (!mounted) return;

    // 3. Безпечна навігація із заміною екрана (Replacement Routing).
    // Використання pushReplacementNamed видаляє SplashScreen зі стеку навігації,
    // унеможливлюючи повернення на цей екран системною кнопкою "Назад".
    Navigator.pushReplacementNamed(context, '/login');
  }

  @override
  Widget build(BuildContext context) {
    // Ініціалізація базового вікна без використання SafeArea.
    // Це архітектурне рішення дозволяє залити фоновим кольором увесь простір екрана,
    // включаючи системні області (статус-бар та зону жестів/навігації).
    return Scaffold(
      body: Container(
        // Форсування розширення контейнера на максимально доступну ширину та висоту дисплея (Full-screen viewport)
        width: double.infinity,
        height: double.infinity,
        color: const Color(0xFFFBD242), // Акцентний брендовий колір
        
        // Віджет Center застосовує математичне центрування дочірнього елемента по обох осях (X та Y)
        child: Center(
          child: Image.asset(
            'assets/images/logo.png',
            width: 150, 
            height: 150,
            
            // Реалізація патерну Graceful Degradation (Граціозна деградація).
            // Обробник помилок (errorBuilder) гарантує безперебійну роботу UI, 
            // підміняючи відсутній або пошкоджений растровий ассет на векторний (Icon) як Fallback.
            errorBuilder: (context, error, stackTrace) {
              return const Icon(
                Icons.task_alt, 
                size: 100, 
                color: Color(0xFF21262C),
              );
            },
          ),
        ),
      ),
    );
  }
}