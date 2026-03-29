import 'package:flutter/material.dart';
import '../components/my_input.dart';
import '../components/my_button.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Ініціалізація базового структурного каркасу (Scaffold) з урахуванням 
    // системних відступів SafeArea для запобігання конфліктам з UI ОС.
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        // Застосування SingleChildScrollView для обробки проблеми переповнення 
        // екрана (Bottom Overflow) під час активації системної клавіатури.
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 27, vertical: 40),
          child: Column(
            // Вертикальне компонування з центральним вирівнюванням блоків
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 80), // Буферна зона для візуального балансу

              // Виклик локального фабричного методу для рендерингу міток форми
              _buildLabel('Email'),
              const SizedBox(height: 10),
              const MyInput(hint: 'example@example.com'),

              const SizedBox(height: 20),

              // Виклик компонента MyInput з параметром isPass: true 
              // для активації політики прихованого вводу (Password Masking)
              _buildLabel('Password'),
              const SizedBox(height: 10),
              const MyInput(hint: '●●●●●●●●', isPass: true),

              const SizedBox(height: 50),

              // Блок основних цільових дій (Call to Action)
              MyButton(
                text: 'Log In',
                onTap: () { 
                  // АРХІТЕКТУРНЕ РІШЕННЯ: Безпечний перехід на головний екран.
                  // Очищаємо стек навігації, щоб користувач не міг повернутися до авторизації кнопкою "Назад".
                  Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false); 
                },
                width: 207,
              ),
              const SizedBox(height: 27),
              MyButton(
                text: 'Sign up',
                onTap: () { 
                  // Стандартний перехід на екран реєстрації з можливістю повернутися
                  Navigator.pushNamed(context, '/register'); 
                },
                width: 207,
              ),

              const SizedBox(height: 60),

              // Секція альтернативних методів авторизації (SSO - Single Sign-On)
              const Text(
                'or sign up with',
                style: TextStyle(
                  color: Color(0xFF32201C),
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 20),
              
              // Інкапсульований блок соціальної авторизації
              _buildSocialButton(Icons.g_mobiledata),
              
              const SizedBox(height: 30),
              
              // Вбудована (Inline) текстова навігація
              _buildTextButton('Don’t have an account? Sign Up', () {
                Navigator.pushNamed(context, '/register');
              }),
            ],
          ),
        ),
      ),
    );
  }

  // --- Допоміжні методи (Local Component Builders) ---

  // Метод для генерації міток полів форми (Label Factory).
  Widget _buildLabel(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xFF32201C),
          fontSize: 15,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  // Інкапсуляція кнопки соціальної мережі з налаштуванням зони натискання (Ripple Effect)
  Widget _buildSocialButton(IconData icon) {
    return InkWell(
      onTap: () {},
      customBorder: const CircleBorder(),
      child: Container(
        width: 45,
        height: 45,
        decoration: const BoxDecoration(
          color: Color(0xFFF5F5F5),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 35, color: const Color(0xFF32201C)),
      ),
    );
  }

  // Метод для створення текстових гіперпосилань (додано підтримку динамічної дії onTap)
  Widget _buildTextButton(String text, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        // Збільшення сенсорної зони (Touch Target) для зручності користувачів
        padding: const EdgeInsets.all(8.0),
        child: Text(
          text,
          style: const TextStyle(
            color: Color(0xFF32201C),
            fontSize: 13,
            fontWeight: FontWeight.w500,
            decoration: TextDecoration.underline, // Візуальна індикація клікабельності
          ),
        ),
      ),
    );
  }
}