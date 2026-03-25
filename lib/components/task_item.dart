import 'package:flutter/material.dart';

// Атомарний UI-компонент для відображення одиниці даних (Завдання).
// Реалізує патерн передачі стану через параметри конструктора (Stateless Data Representation).
class TaskItem extends StatelessWidget {
  final String title;
  final String? time;
  final Color dotColor;

  const TaskItem({
    super.key, 
    required this.title, 
    this.time, 
    this.dotColor = Colors.grey
  });

  @override
  Widget build(BuildContext context) {
    // Використання InkWell для забезпечення інтерактивності та візуального відгуку при ховері/натисканні.
    return InkWell(
      onTap: () {},
      hoverColor: Colors.grey[100],
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        // Горизонтальне компонування елементів з вирівнюванням по центру осі (CrossAxisAlignment.center)
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Кастомний чекбокс, реалізований через Container (візуальна заглушка стану)
            Container(
              width: 20, height: 20,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade400, width: 1.5),
                borderRadius: BorderRadius.circular(5),
              ),
            ),
            const SizedBox(width: 15),
            
            // Використання Expanded для динамічного розрахунку ширини текстового блоку (запобігання Overflow)
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title, 
                    style: const TextStyle(
                      fontSize: 16,
                      fontFamily: 'DM Sans',
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF21262C),
                    )
                  ),
                  // Умовний рендеринг (Conditional Rendering) для опціонального поля часу
                  if (time != null) 
                    Text(
                      time!, 
                      style: const TextStyle(
                        color: Colors.grey, 
                        fontSize: 12,
                        fontFamily: 'DM Sans',
                      )
                    ),
                ],
              ),
            ),
            
            // Індикатор категорії або пріоритету задачі (Semantic Dot)
            Container(
              width: 10, height: 10,
              decoration: BoxDecoration(
                color: dotColor, 
                shape: BoxShape.circle,
              ),
            ),
          ],
        ),
      ),
    );
  }
}