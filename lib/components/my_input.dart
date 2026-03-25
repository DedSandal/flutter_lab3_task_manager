import 'package:flutter/material.dart';

// Кастомний компонент текстового поля (Text Input Component).
// Інкапсулює логіку стилізації та обробки конфіденційних даних (паролів).
class MyInput extends StatelessWidget {
  final String hint;
  
  // Параметр для активації режиму прихованого вводу (Password Masking)
  final bool isPass;

  const MyInput({super.key, required this.hint, this.isPass = false});

  @override
  Widget build(BuildContext context) {
    // Декоративний контейнер для створення кастомного візуального стилю поля,
    // оскільки стандартний InputDecoration має обмеження у гнучкості фонових налаштувань.
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: const Color(0xFFCDCDCD),
        borderRadius: BorderRadius.circular(10),
      ),
      child: TextField(
        // Логіка маскування символів для забезпечення безпеки вводу
        obscureText: isPass,
        
        // Стилізація введеного тексту користувачем для підтримки цілісності дизайн-системи
        style: const TextStyle(
          fontFamily: 'DM Sans',
          fontSize: 16,
          color: Color(0xFF21262C),
        ),
        
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(
            color: Colors.black38,
            fontFamily: 'DM Sans',
          ),
          
          // Конфігурація внутрішніх відступів (Padding) всередині поля вводу
          contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
          
          // Видалення стандартного підкреслення Material Design для реалізації Flat-дизайну
          border: InputBorder.none,
          
          // Умовна візуалізація іконки стану для полів пароля (UI Feedback)
          suffixIcon: isPass ? const Icon(Icons.visibility_off, size: 18, color: Colors.black45) : null,
        ),
      ),
    );
  }
}