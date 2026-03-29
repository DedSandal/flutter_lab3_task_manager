import 'package:flutter/material.dart';

class MountlyVievPage extends StatelessWidget {
  const MountlyVievPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Ініціалізація базового Scaffold без SafeArea для головного тіла.
    // Це дозволяє кастомному темному AppBar "залізти" під системний статус-бар.
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // 1. Інкапсульований блок навігації та календаря
          _buildTopCalendar(context),

          // 2. Динамічна область прокручування для списку завдань (запобігання Overflow)
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Apr 21, Sunday',
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF21262C),
                      letterSpacing: -1, // Кастомний трекінг для досягнення ефекту щільного заголовка
                    ),
                  ),
                  const SizedBox(height: 25),
                  
                  const Text(
                    'On this day',
                    style: TextStyle(
                      fontSize: 20, 
                      fontWeight: FontWeight.w700, 
                      color: Color(0xFF21262C)
                    ),
                  ),
                  const SizedBox(height: 15),

                  const Text(
                    'Today',
                    style: TextStyle(
                      fontSize: 20, 
                      fontWeight: FontWeight.w500, 
                      color: Color(0xFF21262C)
                    ),
                  ),
                  const SizedBox(height: 10),
                  
                  // Використання локального методу-генератора для побудови списку
                  _buildTaskItem('E-mail Fred about job proposal'),
                  _buildTaskItem('Update portfolio'),
                  
                  const SizedBox(height: 25),
                  
                  const Text(
                    'Assign to day',
                    style: TextStyle(
                      fontSize: 20, 
                      fontWeight: FontWeight.w500, 
                      color: Color(0xFF21262C)
                    ),
                  ),
                  const SizedBox(height: 10),
                  
                  _buildTaskItem('Bake a cake'),
                  _buildTaskItem('Call grandma'),
                  
                  // Нижня буферизація простору для запобігання перекриттю контенту кнопкою FAB
                  const SizedBox(height: 80), 
                ],
              ),
            ),
          ),
        ],
      ),
      
      // Імплементація стандартного патерну Call-to-Action
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // АРХІТЕКТУРНЕ РІШЕННЯ: Перехід до створення завдання
          Navigator.pushNamed(context, '/newTask');
        }, 
        backgroundColor: const Color(0xFF21262C),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        child: const Icon(Icons.add, color: Colors.white, size: 30),
      ),
    );
  }

  // Інкапсульований метод побудови кастомного календаря.
  // Використовує SafeArea лише для контенту, зберігаючи кольоровий фон під статус-баром.
  Widget _buildTopCalendar(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF21262C),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(25)),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(15, 10, 15, 25),
          child: Column(
            children: [
              // Контролер вибору режиму перегляду (Month / Week)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.menu, color: Colors.white, size: 28),
                    onPressed: () {
                      // АРХІТЕКТУРНЕ РІШЕННЯ: Повернення на головний екран
                      Navigator.pop(context);
                    },
                  ),
                  
                  // Кастомний перемикач (Toggle Switch) реалізований через комбінацію Container та InkWell
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white, width: 1.5),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            'Month', 
                            style: TextStyle(
                              color: Color(0xFF21262C), 
                              fontWeight: FontWeight.bold,
                            )
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            // АРХІТЕКТУРНЕ РІШЕННЯ: Заміна поточного екрана (Місяць) на новий (Тиждень)
                            Navigator.pushReplacementNamed(context, '/weekly');
                          },
                          child: const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                            child: Text(
                              'Week', 
                              style: TextStyle(
                                color: Colors.white, 
                                fontWeight: FontWeight.bold,
                              )
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  IconButton(
                    icon: const Icon(Icons.calendar_month, color: Colors.white, size: 26),
                    onPressed: () {},
                  ),
                ],
              ),
              
              const SizedBox(height: 25),

              // Рядок заголовків днів тижня
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: ['S', 'M', 'T', 'W', 'T', 'F', 'S'].map((day) {
                  return Text(
                    day,
                    style: const TextStyle(
                      color: Colors.white70, 
                      fontSize: 14, 
                      fontWeight: FontWeight.bold,
                    ),
                  );
                }).toList(),
              ),
              
              const SizedBox(height: 15),

              // Виклик методу генерації сітки днів
              _buildCalendarGrid(),
            ],
          ),
        ),
      ),
    );
  }

  // Метод динамічної генерації сітки календаря за допомогою GridView.builder.
  // Забезпечує високу продуктивність при рендерингу матричних структур.
  Widget _buildCalendarGrid() {
    // Мокований масив даних для демонстрації структури
    final dates = [
      '21', '22', '23', '24', '25', '26', '27',
      '28', '29', '30', '31', '01', '02', '03',
      '04', '05', '06', '07', '08', '09', '10',
      '11', '12', '13', '14', '15', '16', '17',
      '18', '19', '20', '21', '22', '23', '24',
    ];

    return GridView.builder(
      shrinkWrap: true, // Обмеження висоти GridView до розміру його контенту
      physics: const NeverScrollableScrollPhysics(), // Делегування скролінгу зовнішньому батьківському віджету
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7, // Фіксована кількість колонок (днів тижня)
        childAspectRatio: 1.0, // Пропорція комірки 1:1 (квадрат)
        mainAxisSpacing: 10,
      ),
      itemCount: dates.length,
      itemBuilder: (context, index) {
        // Логіка підсвічування обраної дати (у даному випадку статично прив'язана до індексу 0)
        bool isSelected = index == 0; 
        
        return InkWell(
          onTap: () {}, 
          borderRadius: BorderRadius.circular(10),
          child: Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isSelected ? Colors.white : Colors.transparent,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              dates[index],
              style: TextStyle(
                color: isSelected ? const Color(0xFF21262C) : Colors.white,
                fontSize: 16,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
        );
      },
    );
  }

  // Фабричний метод для створення елементів списку задач (реалізація патерну DRY)
  Widget _buildTaskItem(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          IconButton(
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            icon: const Icon(Icons.radio_button_unchecked, color: Color(0xFF21262C), size: 28),
            onPressed: () {}, 
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                color: Color(0xFF21262C),
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }
}