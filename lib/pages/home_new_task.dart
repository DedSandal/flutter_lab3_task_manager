import 'package:flutter/material.dart';
import '../components/my_button.dart'; 

class HomeNewTask extends StatelessWidget {
  const HomeNewTask({super.key});

  @override
  Widget build(BuildContext context) {
    // Основний каркас екрана (Scaffold)
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // 1. Статичний блок навігації та заголовка екрана
          Container(
            padding: const EdgeInsets.only(top: 50, bottom: 15, left: 10, right: 10),
            color: const Color(0xFFF5F5F5),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(Icons.menu, size: 30, color: Color(0xFF21262C)),
                  onPressed: () {
                    // АРХІТЕКТУРНЕ РІШЕННЯ: Відміна створення задачі
                    Navigator.pop(context);
                  }, 
                ),
                const Text(
                  'Tasks',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF21262C),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.calendar_today_outlined, size: 26, color: Color(0xFF21262C)),
                  onPressed: () {},
                ),
              ],
            ),
          ),

          // 2. Динамічна область прокручування контенту (уникнення помилки Overflow)
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  const Text('Today', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500, color: Color(0xFF21262C))),
                  const SizedBox(height: 10),
                  
                  // Виклик методу-генератора для імплементації підходу DRY
                  _buildTaskItem('Watch 1 design masterclass', '18h30', const Color(0xFFFA3E23), false),
                  _buildTaskItem('Feed the cat', '20h30', const Color(0xFFFBD242), false),
                  
                  const SizedBox(height: 25),
                  
                  const Text('Inbox', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500, color: Color(0xFF21262C))),
                  const SizedBox(height: 10),
                  
                  _buildTaskItem('E-mail Fred about job proposal', '', const Color(0xFFFBD242), false),
                  _buildTaskItem('Update portfolio', '', const Color(0xFF3EAE8F), true),
                  _buildTaskItem('Buy christmas presents for\nfamily, visit website for ideas', '', const Color(0xFF3EAE8F), false),
                  
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),

          // 3. Статичний модуль вводу даних (прикріплений до нижньої частини екрана)
          Container(
            decoration: const BoxDecoration(
              color: Color(0xFF21262C),
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            padding: const EdgeInsets.fromLTRB(20, 15, 20, 30),
            child: Column(
              mainAxisSize: MainAxisSize.min, // Оптимізація розміру контейнера під його вміст
              children: [
                // Візуальний індикатор модального стану (Drag Handle)
                Container(
                  width: 30,
                  height: 3,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 20),
                
                // Поле для введення тексту користувачем
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF424B56),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const TextField(
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Remind myself of...',
                      hintStyle: TextStyle(color: Colors.white70),
                      border: InputBorder.none,
                      isDense: true,
                    ),
                  ),
                ),
                
                const SizedBox(height: 20),
                
                // Панель інструментів та підтвердження дії
                Row(
                  children: [
                    // Інтерактивний елемент вибору дати
                    InkWell(
                      onTap: () {},
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.white, width: 1.5),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.calendar_today, color: Colors.white, size: 16),
                            SizedBox(width: 8),
                            Text('Date', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500)),
                          ],
                        ),
                      ),
                    ),
                    
                    const SizedBox(width: 5),
                    
                    // Блок додаткових налаштувань завдання
                    IconButton(icon: const Icon(Icons.access_time, color: Colors.white), onPressed: () {}),
                    IconButton(icon: const Icon(Icons.sell_outlined, color: Colors.white), onPressed: () {}),
                    
                    IconButton(
                      icon: const Icon(Icons.more_horiz, color: Colors.white), 
                      onPressed: () {
                        // АРХІТЕКТУРНЕ РІШЕННЯ: Перехід до розширеного редагування
                        Navigator.pushNamed(context, '/task');
                      }
                    ),
                    
                    const Spacer(), // Динамічний відступ для вирівнювання елементів по краях
                    
                    // Використання кастомного компонента з дотриманням єдиної дизайн-системи
                    MyButton(
                      text: 'Save task',
                      onTap: () {
                        // АРХІТЕКТУРНЕ РІШЕННЯ: Збереження задачі та повернення на головну
                        Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
                      },
                      width: 120,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Допоміжний метод для інкапсуляції логіки побудови UI-елемента завдання
  Widget _buildTaskItem(String title, String time, Color dotColor, bool isDone) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Інтерактивний чекбокс для зміни стану виконання
          IconButton(
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            icon: Icon(
              isDone ? Icons.check_circle_outline : Icons.radio_button_unchecked,
              color: const Color(0xFF21262C),
              size: 26,
            ),
            onPressed: () {},
          ),
          const SizedBox(width: 12),
          
          // Основний текстовий блок (використовує Expanded для коректного переносу довгих рядків)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF21262C),
                    decoration: isDone ? TextDecoration.lineThrough : null, // Візуалізація стану "виконано"
                  ),
                ),
                if (time.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    time,
                    style: const TextStyle(
                      fontSize: 18,
                      color: Color(0xFFCDCDCD),
                    ),
                  ),
                ],
              ],
            ),
          ),
          
          // Кольоровий маркер пріоритетності або категорії завдання
          Container(
            width: 14,
            height: 14,
            margin: const EdgeInsets.only(top: 6),
            decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
          ),
        ],
      ),
    );
  }
}