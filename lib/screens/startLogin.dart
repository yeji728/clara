import 'package:flutter/material.dart';
import 'login.dart';
import 'signup.dart';

class StartLogin extends StatelessWidget {
  const StartLogin({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF3B1220),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const Spacer(flex: 2),

              // Clara 로고
              const Text(
                'Clara',
                style: TextStyle(
                  fontFamily: 'PlayfairDisplay',
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 5),

              const Text(
                '다시 만나서 반가워요',
                style: TextStyle(
                  fontFamily: 'RIDIBatang',
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 5),

              const Text(
                '로그인하고 나만의 클래식 세계를\n이어보세요',
                style: TextStyle(
                  fontFamily: 'RIDIBatang',
                  fontSize: 13,
                  height: 1.4,
                  color: Colors.white70,
                ),
              ),

              const SizedBox(height: 45),

              // 이메일 로그인 버튼
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            const Login(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF3B1220),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    '이메일로 로그인',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // 간편 로그인 구분선
              Row(
                children: [
                  const Expanded(
                    child: Divider(color: Colors.white70),
                  ),

                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Text(
                      '간편 로그인',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  const Expanded(
                    child: Divider(color: Colors.white70),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Apple 로그인
              socialButton('Apple로 시작하기'),

              const SizedBox(height: 12),

              // Google 로그인
              socialButton('Google로 시작하기'),

              const SizedBox(height: 12),

              // Kakao 로그인
              socialButton('Kakao로 시작하기'),

              const Spacer(flex: 4),

              // 회원가입 이동
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      '처음이신가요?',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.white,
                      ),
                    ),

                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const SignupPage(),
                          ),
                        );
                      },
                      child: const Text(
                        '가입하기',
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFFD0A75A),
                          decoration: TextDecoration.underline,
                          decorationColor: Color(0xFFD0A75A),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }

  // 간편 로그인 버튼 디자인
  Widget socialButton(String title) {
    return SizedBox(
      width: double.infinity,
      height: 45,
      child: OutlinedButton(
        onPressed: () {
          // 간편 로그인 기능은 추후 연결
        },
        style: OutlinedButton.styleFrom(
          foregroundColor: Colors.white,
          side: const BorderSide(
            color: Color(0xFF794454),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}