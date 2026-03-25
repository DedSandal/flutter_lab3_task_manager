import 'package:flutter/material.dart';

// Універсальний (Reusable) UI-компонент для відображення інтерактивних тегів/фільтрів.
// Спроєктований з дотриманням принципу відкритості/закритості (Open/Closed Principle).
class ClickableChip extends StatelessWidget {
  final String label;
  final Color color;
  
  // Модифікатор стилю (State Modifier) для перемикання між Filled та Outlined дизайном.
  final bool isBlack;
  
  // Nullable callback для забезпечення опціональної обробки подій взаємодії (Null Safety).
  final VoidCallback? onTap; 

  const ClickableChip({
    super.key,
    required this.label,
    // Ініціалізація дефолтних параметрів для мінімізації Boilerplate-коду при виклику.
    this.color = const Color(0xFF21262C),
    this.isBlack = false,
    this.onTap, 
  });

  @override
  Widget build(BuildContext context) {
    // InkWell забезпечує обробку жестів та генерацію Material-відгуку (Ripple Effect).
    return InkWell(
      // Використання null-aware оператора (??) для безпечного перехоплення події.
      // Запобігає виникненню NullPointerException, якщо батьківський віджет не передав функцію.
      onTap: onTap ?? () {}, 
      borderRadius: BorderRadius.circular(10),
      
      // Використання віджета Ink замість стандартного Container.
      // Це критично важливо для того, щоб фоновий колір не перекривав анімацію InkWell.
      child: Ink(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          // Динамічний рендеринг фону та границь за допомогою тернарних операторів
          color: isBlack ? const Color(0xFF21262C) : Colors.transparent,
          border: isBlack ? null : Border.all(color: color, width: 1.5),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          label,
          // Динамічна інверсія кольору тексту залежно від обраного модифікатора isBlack
          style: TextStyle(
            color: isBlack ? Colors.white : color,
            fontSize: 12,
            fontWeight: FontWeight.bold,
            fontFamily: 'DM Sans',
          ),
        ),
      ),
    );
  }
}