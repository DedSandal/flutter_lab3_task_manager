import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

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