import 'package:flutter/material.dart';
import '../components/my_input.dart';
import '../components/my_button.dart';

class RegistrationPage extends StatelessWidget {
  const RegistrationPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Ініціалізація базового каркасу сторінки з використанням SafeArea 
    // для запобігання конфліктам із системним інтерфейсом пристрою.
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        // Використання SingleChildScrollView є критично важливим патерном для форм вводу, 
        // оскільки це запобігає помилці Bottom Overflow при появі екранної клавіатури.
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              
              // Застосування локального методу генерації міток та глобального компонента 
              // MyInput для збереження єдності стилю (Consistency) та дотримання принципу DRY.
              _myLabel('Full name'),
              const MyInput(hint: 'John Doe'),
              
              _myLabel('Email'),
              const MyInput(hint: 'example@example.com'),
              
              _myLabel('Date of birth'),
              const MyInput(hint: 'DD / MM / YYYY'),
              
              _myLabel('Password'),
              const MyInput(hint: '●●●●●●●●', isPass: true),
              
              _myLabel('Confirm Password'),
              const MyInput(hint: '●●●●●●●●', isPass: true),

              const SizedBox(height: 40),

              // Логічне групування елементів підтвердження (Call to Action) та навігації 
              // з використанням центрального вирівнювання для фокусування уваги користувача.
              Center(
                child: Column(
                  children: [
                    const Text(
                      'By continuing, you agree to Terms and Policy', 
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 25),

                    // Інтеграція інкапсульованого компонента головної дії
                    MyButton(
                      text: 'Sign up', 
                      onTap: () { 
                        // АРХІТЕКТУРНЕ РІШЕННЯ: Безпечний перехід після реєстрації.
                        // Користувач потрапляє на HomePage, а історія екранів (вкл. сторінку логіну) очищається.
                        Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false); 
                      },
                      width: 200,
                    ),
                    
                    const SizedBox(height: 20),

                    // Реалізація inline-навігації за допомогою Flex-контейнера Row 
                    // та InkWell для семантичного виділення клікабельного тексту.
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Already have an account? ',
                        ),
                        InkWell(
                          onTap: () { 
                            // Метод pop() закриває поточний віджет і повертає користувача на попередній екран у стеку (Login Page).
                            Navigator.pop(context); 
                          },
                          child: const Text(
                            'Log In',
                            style: TextStyle(
                              color: Colors.blue, 
                              decoration: TextDecoration.underline,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Допоміжний метод (Local Builder) для генерації стандартизованих міток полів вводу.
  // Забезпечує легку масштабованість та зміну стилів міток в одному місці.
  Widget _myLabel(String t) {
    return Padding(
      padding: const EdgeInsets.only(top: 15, bottom: 8),
      child: Text(
        t, 
        style: const TextStyle(
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}