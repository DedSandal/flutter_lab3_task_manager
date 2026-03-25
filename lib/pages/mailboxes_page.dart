import 'package:flutter/material.dart';

class MailboxesPage extends StatelessWidget {
  const MailboxesPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Ініціалізація головного каркасу екрана з використанням SafeArea 
    // для запобігання перекриттю контенту системними елементами інтерфейсу (статус-бар, вирізи).
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Верхня панель дій (Action Bar), реалізована через Flex-контейнер Row 
            // для оптимального розподілу простору між елементами навігації.
            Padding(
              padding: const EdgeInsets.fromLTRB(15, 10, 22, 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.close, color: Color(0xFF21262C), size: 28),
                    onPressed: () { print('Close clicked'); },
                  ),
                  _myBlackButton(Icons.local_offer_outlined, 'Manage', 110),
                ],
              ),
            ),

            // Застосування патерну гнучкого розширення (Expanded) у комбінації з SingleChildScrollView 
            // для забезпечення адаптивного скролінгу списку та уникнення помилки RenderFlex Overflow.
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),
                    
                    // Блок системних категорій (Inbox, Today, Upcoming)
                    _myMenuItem(Icons.check_circle_outline, 'Inbox'),
                    _myMenuItem(Icons.wb_sunny_outlined, 'Today'),
                    _myMenuItem(Icons.calendar_today_outlined, 'Upcoming'),

                    // Візуальна сепарація логічних блоків інтерфейсу
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 20),
                      child: Divider(color: Color(0xFFEEEEEE), thickness: 1.5),
                    ),

                    // Блок користувацьких папок (Категорій)
                    _myFolderItem(const Color(0xFFFA3E23), 'Sports'),
                    _myFolderItem(const Color(0xFFFBD242), 'Work'),
                    _myFolderItem(const Color(0xFF3EAE8F), 'Fun'),

                    const SizedBox(height: 25),

                    _myBlackButton(Icons.add, 'Add folder', 150),

                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 20),
                      child: Divider(color: Color(0xFFEEEEEE), thickness: 1.5),
                    ),

                    _myMenuItem(Icons.settings_outlined, 'Settings'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      
      // Інтеграція головної цільової дії (Call to Action) через FloatingActionButton
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF21262C),
        shape: const CircleBorder(),
        onPressed: () { print('Add clicked'); },
        child: const Icon(Icons.add, color: Colors.white, size: 35),
      ),
    );
  }

  // Інкапсуляція логіки побудови кастомної кнопки з іконкою.
  // Використання віджета Ink для коректної обробки візуального відгуку (Ripple Effect) на темному фоні.
  Widget _myBlackButton(IconData icon, String text, double width) {
    return InkWell(
      onTap: () { print('Action: $text'); },
      borderRadius: BorderRadius.circular(10), 
      child: Ink(
        width: width,
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
        decoration: BoxDecoration(
          color: const Color(0xFF21262C),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 18),
            const SizedBox(width: 8),
            Text(
              text,
              style: const TextStyle(
                color: Colors.white, 
                fontSize: 14, 
                fontWeight: FontWeight.bold,
                fontFamily: 'DM Sans',
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Патерн "Фабричний метод" для генерації стандартизованих пунктів меню.
  Widget _myMenuItem(IconData icon, String title) {
    return InkWell(
      onTap: () { print('Navigate to: $title'); },
      borderRadius: BorderRadius.circular(10), 
      hoverColor: Colors.grey[100],
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        child: Row(
          children: [
            Icon(icon, color: const Color(0xFF21262C), size: 28),
            const SizedBox(width: 18),
            Text(
              title,
              style: const TextStyle(
                fontSize: 24, 
                fontWeight: FontWeight.w700, 
                fontFamily: 'DM Sans',
                color: Color(0xFF21262C)
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Допоміжний метод для відображення динамічних категорій із кольоровим індикатором статусу.
  Widget _myFolderItem(Color dotColor, String title) {
    return InkWell(
      onTap: () { print('Open category: $title'); },
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        child: Row(
          children: [
            Container(
              width: 12, height: 12,
              decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
            ),
            const SizedBox(width: 26),
            Text(
              title,
              style: const TextStyle(
                fontSize: 20, 
                fontWeight: FontWeight.w500, 
                fontFamily: 'DM Sans',
                color: Color(0xFF21262C)
              ),
            ),
          ],
        ),
      ),
    );
  }
}