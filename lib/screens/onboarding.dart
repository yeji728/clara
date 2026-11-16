import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
import 'startLogin.dart';

class Onboarding extends StatelessWidget {
  const Onboarding({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF3B1220),

      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              
              const SizedBox(height: 200),

              // Clara 로고
              Image.asset(
                'images/logo.png',
                width: 150,
                height: 150,
              ),

              const SizedBox(height: 10),

              // 앱 이름
              Text(
                'Clara',
                // style: GoogleFonts.playfairDisplay(
                style: const TextStyle(
                  fontFamily: 'PlayfairDisplay',
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              
              const SizedBox(height: 150),

              // 시작하기 버튼
              SizedBox(
                width: 180,
                height: 45,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const StartLogin(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF3B1220),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    '시작하기',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 5),

              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const StartLogin(),
                    ),
                  );
                },
                child: const Text(
                  '이미 계정이 있어요',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white,
                    decoration: TextDecoration.underline,
                    decorationColor: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}