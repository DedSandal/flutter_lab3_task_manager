import 'package:flutter/material.dart';

// Універсальний компонент кнопки (Reusable UI Component), 
// інкапсульований для дотримання принципу єдиної відповідальності (Single Responsibility Principle).
class MyButton extends StatelessWidget {
  // Параметри конфігурації віджета. 
  // Використання модифікатора final гарантує незмінність стану (Immutability) після ініціалізації.
  final String text;
  final VoidCallback onTap;
  final double width;

  // Конструктор з іменованими параметрами. 
  // Використання required забезпечує строгу типізацію та безпеку під час компіляції.
  const MyButton({
    super.key, 
    required this.text, 
    required this.onTap, 
    this.width = 200 // Значення за замовчуванням для зменшення дублювання коду (Boilerplate)
  });

  @override
  Widget build(BuildContext context) {
    // Обробник жестів із вбудованою підтримкою Material-анімації.
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      
      // Використання віджета Ink замість базового Container є критично важливим архітектурним рішенням.
      // Це гарантує, що фоновий колір не перекриватиме анімацію натискання (Ink splash).
      child: Ink(
        width: width,
        height: 45,
        decoration: BoxDecoration(
          color: const Color(0xFFCDCDCD),
          borderRadius: BorderRadius.circular(10),
        ),
        
        // Center гарантує точне математичне вирівнювання дочірнього текстового вузла по обох осях
        child: Center(
          child: Text(
            text,
            // Строге дотримання глобальної дизайн-системи через кастомну типографіку
            style: const TextStyle(
              fontWeight: FontWeight.bold, 
              fontSize: 18,
              fontFamily: 'DM Sans', 
            ),
          ),
        ),
      ),
    );
  }
}