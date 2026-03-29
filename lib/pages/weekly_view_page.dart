import 'package:flutter/material.dart';
import '../components/task_item.dart';

class WeeklyViewPage extends StatelessWidget {
  const WeeklyViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Ініціалізація базового каркасу екрана.
    // Відсутність SafeArea для всього Scaffold дозволяє кастомному темному блоку навігації 
    // зайняти площу системного статус-бару (Edge-to-Edge дизайн).
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // 1. Інкапсульований блок навігації та тижневого календаря
          Container(
            padding: const EdgeInsets.only(top: 50, bottom: 20),
            decoration: const BoxDecoration(
              color: Color(0xFF21262C),
              // Асиметричне заокруглення кутів для візуального відділення хедера від контенту
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Виклик локального фабричного методу для рендерингу іконок.
                      // Передаємо функцію pop() для повернення на HomePage.
                      _myIconButton(Icons.menu, () {
                        Navigator.pop(context);
                      }),
                      
                      // Кастомний UI-контролер (Toggle Switch) для перемикання режимів відображення
                      Container(
                        width: 120, height: 38,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.white, width: 1.5),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: InkWell(
                                // АРХІТЕКТУРНЕ РІШЕННЯ: Використання pushReplacementNamed.
                                // Це замінює поточний екран (Тиждень) на новий (Місяць) у стеку навігації,
                                // запобігаючи переповненню пам'яті при частому перемиканні режимів.
                                onTap: () {
                                  Navigator.pushReplacementNamed(context, '/monthly');
                                },
                                borderRadius: BorderRadius.circular(15),
                                child: const Center(
                                  child: Text(
                                    'Month', 
                                    style: TextStyle(
                                      color: Colors.white, 
                                      fontSize: 11, 
                                    )
                                  )
                                )
                              ),
                            ),
                            // Активний стан перемикача з інверсією кольорів (Week)
                            Container(
                              width: 56, height: 34, margin: const EdgeInsets.only(right: 2),
                              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
                              child: const Center(
                                child: Text(
                                  'Week', 
                                  style: TextStyle(
                                    color: Color(0xFF21262C), 
                                    fontSize: 11, 
                                    fontWeight: FontWeight.bold, 
                                  )
                                )
                              ),
                            ),
                          ],
                        ),
                      ),

                      _myIconButton(Icons.search, () { print('Search clicked'); }),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                
                // Тижневий календар: використання Row з параметром spaceAround 
                // для рівномірного математичного розподілу елементів по горизонталі.
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _myCalendarDay('M', '15', false),
                      _myCalendarDay('T', '16', false),
                      _myCalendarDay('W', '17', false),
                      _myCalendarDay('T', '18', false),
                      _myCalendarDay('F', '19', false),
                      _myCalendarDay('S', '20', false),
                      _myCalendarDay('S', '21', true), // Імітація активного стану
                    ],
                  ),
                ),
              ],
            ),
          ),

          // 2. Динамічна область завдань
          // Expanded змушує ScrollView зайняти весь залишковий простір екрана.
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Apr 21, Sunday', 
                    style: TextStyle(
                      color: Color(0xFF21262C), 
                      fontSize: 30, 
                      fontWeight: FontWeight.bold, 
                    )
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'On this day', 
                    style: TextStyle(
                      fontSize: 18, 
                      fontWeight: FontWeight.bold, 
                    )
                  ),
                  const SizedBox(height: 20),

                  // Інкапсуляція складної логіки відображення завдань у глобальний компонент TaskItem
                  const TaskItem(title: 'E-mail Fred about job proposal'),
                  const TaskItem(title: 'Update portfolio'),
                  
                  const SizedBox(height: 20),
                  const Text(
                    'Assign to day', 
                    style: TextStyle(
                      fontSize: 18, 
                      fontWeight: FontWeight.w500, 
                    )
                  ),
                  const SizedBox(height: 16),
                  
                  const TaskItem(title: 'Bake a cake'),
                  const TaskItem(title: 'Call grandma'),
                ],
              ),
            ),
          ),
        ],
      ),
      
      // Плаваюча кнопка (FAB) для швидкого додавання нового об'єкта
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF21262C),
        onPressed: () {
          Navigator.pushNamed(context, '/newTask');
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  // Локальний генератор для інтерактивних іконок хедера
  // Додано підтримку функції зворотного виклику (Callback) для динамічної дії.
  Widget _myIconButton(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Padding(padding: const EdgeInsets.all(8.0), child: Icon(icon, color: Colors.white)),
    );
  }

  // Допоміжний метод для генерації дня у тижневому календарі.
  Widget _myCalendarDay(String day, String date, bool active) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: 40, height: 55,
        decoration: BoxDecoration(
          color: active ? Colors.white : Colors.transparent, // Динамічний фон
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              day, 
              style: TextStyle(
                color: active ? Colors.black : Colors.white, // Динамічний колір тексту
                fontSize: 12, 
              )
            ),
            Text(
              date, 
              style: TextStyle(
                color: active ? Colors.black : Colors.white, 
                fontSize: 16, 
                fontWeight: FontWeight.bold, 
              )
            ),
          ],
        ),
      ),
    );
  }
}