import 'package:flutter/material.dart';
import '../components/task_item.dart';
import '../components/my_button.dart';
import '../components/my_input.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Ініціалізація головного каркасу сторінки (Scaffold) для маршрутизації та розміщення UI-елементів
    return Scaffold(
      backgroundColor: Colors.white,
      
      // Налаштування верхньої панелі (AppBar) для забезпечення швидкого доступу до контекстних дій
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F5F5),
        elevation: 0, // Видалення тіні для досягнення ефекту концепції "Flat Design"
        
        // Кнопка навігаційного меню (Drawer icon)
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Color(0xFF21262C)),
          onPressed: () { 
            // АРХІТЕКТУРНЕ РІШЕННЯ: Перехід до модуля керування теками/скриньками
            Navigator.pushNamed(context, '/mailboxes'); 
          },
        ),
        title: const Text(
          'Tasks',
          style: TextStyle(
            color: Color(0xFF21262C),
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          // Кнопка доступу до календарного модуля
          IconButton(
            icon: const Icon(Icons.calendar_today_outlined, color: Color(0xFF21262C)),
            onPressed: () { 
              // АРХІТЕКТУРНЕ РІШЕННЯ: Перехід до тижневого подання (Weekly View)
              Navigator.pushNamed(context, '/weekly'); 
            },
          ),
        ],
      ),
      
      // Використання SingleChildScrollView для забезпечення адаптивності та уникнення Overflow на малих екранах
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, // Вирівнювання дочірніх елементів по лівому краю
          children: [
            // Секція пріоритетних завдань
            const Text(
              'Today', 
              style: TextStyle(
                fontSize: 20, 
                fontWeight: FontWeight.bold,
                color: Color(0xFF21262C),
              )
            ),
            const SizedBox(height: 16),
            
            // Виклик інкапсульованих віджетів TaskItem для реалізації принципу DRY (Don't Repeat Yourself)
            const TaskItem(
              title: 'Watch 1 design masterclass', 
              time: '18h30', 
              dotColor: Color(0xFFFA3E23),
            ),
            const TaskItem(
              title: 'Feed the cat', 
              time: '20h30', 
              dotColor: Color(0xFFFBD242),
            ),
            
            const SizedBox(height: 32),
            
            // Секція загальних завдань
            const Text(
              'Inbox', 
              style: TextStyle(
                fontSize: 20, 
                fontWeight: FontWeight.bold,
                color: Color(0xFF21262C),
              )
            ),
            const SizedBox(height: 16),
            
            // Динамічне передавання параметрів стану (колір, текст) у перевикористовуваний компонент
            const TaskItem(
              title: 'E-mail Fred about job proposal', 
              dotColor: Color(0xFFFBD242),
            ),
            const TaskItem(
              title: 'Update portfolio', 
              dotColor: Color(0xFF3EAE8F),
            ),
            const TaskItem(
              title: 'Buy christmas presents for family', 
              dotColor: Color(0xFF3EAE8F),
            ),
          ],
        ),
      ),
      
      // Інтеграція плаваючої кнопки (FAB) як основного заклику до дії (Call to Action)
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF21262C),
        onPressed: () { 
          // АРХІТЕКТУРНЕ РІШЕННЯ: Виклик інтерфейсу створення нового завдання
          Navigator.pushNamed(context, '/newTask'); 
        },
        child: const Icon(Icons.add, color: Colors.white, size: 30),
      ),
    );
  }
}