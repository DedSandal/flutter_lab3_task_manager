import 'package:flutter/material.dart';
import '../components/my_input.dart';
import '../components/my_button.dart';
import '../components/clickable_chip.dart';

class HomeTask extends StatelessWidget {
  const HomeTask({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // 1. Панель заголовка (Header Navigation) з імплементацією AppBar-функціоналу
          Container(
            padding: const EdgeInsets.only(top: 50, bottom: 10, left: 10, right: 10),
            color: Colors.white,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(Icons.notes, size: 30, color: Color(0xFF21262C)),
                  onPressed: () {
                    // АРХІТЕКТУРНЕ РІШЕННЯ: Повернення до попереднього екрана (HomeNewTask)
                    Navigator.pop(context);
                  }, 
                ),
                const Text(
                  'Edit task',
                  style: TextStyle(
                    fontSize: 32, 
                    fontWeight: FontWeight.w800, 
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

          // Область динамічного контенту з підтримкою вертикального скролінгу
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Використання інкапсульованих компонентів вводу даних (MyInput)
                  const MyInput(hint: 'Add description'),
                  
                  const SizedBox(height: 30),

                  // Секція конфігурації пріоритетності завдання (Priority Selection)
                  const Text(
                    'Priority', 
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      // Реалізація інтерактивних елементів вибору типу Chip
                      ClickableChip(label: 'Low', color: const Color(0xFF3EAE8F), onTap: () {}),
                      const SizedBox(width: 10),
                      ClickableChip(label: 'Medium', color: const Color(0xFFFBD242), onTap: () {}),
                      const SizedBox(width: 10),
                      ClickableChip(label: 'High', color: const Color(0xFFFA3E23), onTap: () {}),
                    ],
                  ),

                  const SizedBox(height: 25),

                  // Модуль налаштування періодичності (Recurrence Settings)
                  const Text(
                    'Repeat every', 
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      ClickableChip(label: '2', isBlack: true, onTap: () {}),
                      const SizedBox(width: 10),
                      ClickableChip(label: 'Weeks', isBlack: true, onTap: () {}),
                    ],
                  ),

                  const SizedBox(height: 25),

                  // Блок функціональних тригерів для додавання вкладень та локації
                  _buildActionRow('Add attachment', Icons.add_circle_outline),
                  _buildActionRow('Add location', Icons.location_on_outlined),

                  // Перемикач стану (Toggle) для активації циклічних задач
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Make habit', 
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)
                      ),
                      IconButton(
                        icon: const Icon(Icons.toggle_on, size: 40, color: Color(0xFF21262C)),
                        onPressed: () {},
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),
                  const MyInput(hint: 'Add tags like exercise, work, etc.'),
                ],
              ),
            ),
          ),

          // 2. Нижня функціональна панель (Action Bottom Bar)
          _buildBottomBar(context),
        ],
      ),
    );
  }

  // Метод декомпозиції інтерфейсу для побудови нижньої панелі управління
  Widget _buildBottomBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 10, 15, 30),
      color: Colors.white,
      child: Row(
        children: [
          // Набір інструментів швидкого доступу (Shortcut Tools)
          IconButton(icon: const Icon(Icons.calendar_month), onPressed: () {}),
          IconButton(icon: const Icon(Icons.access_time), onPressed: () {}),
          IconButton(icon: const Icon(Icons.sell_outlined), onPressed: () {}),
          const Spacer(), // Забезпечення динамічного розподілу вільного простору
          
          // Елемент деталізації (Detail Information Trigger)
          InkWell(
            onTap: () {},
            borderRadius: BorderRadius.circular(10),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFF21262C)),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Row(
                children: [
                  Icon(Icons.more_horiz, size: 18),
                  SizedBox(width: 5),
                  Text(
                    'Details', 
                    style: TextStyle(fontWeight: FontWeight.bold)
                  ),
                ],
              ),
            ),
          ),
          
          const SizedBox(width: 10),

          // Основна кнопка збереження даних (Primary CTA Button)
          MyButton(
            text: 'Save task', 
            onTap: () { 
              // АРХІТЕКТУРНЕ РІШЕННЯ: Збереження задачі та безпечний перехід
              // Очищаємо стек маршрутизації докорінно і переходимо на головний хаб.
              Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
            }, 
            width: 120
          ),
        ],
      ),
    );
  }

  // Допоміжний метод для стандартизації інтерактивних рядків налаштувань
  Widget _buildActionRow(String title, IconData icon) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title, 
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)
        ),
        IconButton(
          icon: Icon(icon, color: const Color(0xFF21262C), size: 28),
          onPressed: () {},
        ),
      ],
    );
  }
}