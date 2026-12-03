import 'package:flutter/material.dart';
import 'explore.dart';
import 'record.dart';
import 'community.dart';
import 'profile.dart';
import 'dictionaryCategory.dart';
import 'dictionarySearch.dart';

class DictionaryPage extends StatelessWidget {
  const DictionaryPage({super.key});

  static const Color mainColor = Color(0xFF4A0F12);
  static const Color backgroundColor = Color(0xFFFBF6F1);
  static const Color goldColor = Color(0xFFD0A75A);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 30),
          children: [

            // 클래식 용어 사전 제목
            const Row(
              children: [
                Text(
                  '클래식 용어 사전',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),

                SizedBox(width: 8),

                CircleAvatar(
                  radius: 16,
                  backgroundColor: Color(0xFFF3EBDD),
                  child: Icon(
                    Icons.menu_book,
                    color: goldColor,
                    size: 18,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),

            // 검색창
            Container(
              height: 48,
              margin: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: const Color(0xFFECE3D9),
                ),
              ),
              child: TextField(
                textInputAction: TextInputAction.search,
                onSubmitted: (value) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DictionarySearchPage(
                        initialQuery: value.trim(),
                      ),
                    ),
                  );
                },
                decoration: const InputDecoration(
                  hintText: '클래식 용어를 입력해주세요',
                  hintStyle: TextStyle(
                    fontSize: 12,
                    color: Color(0xFFC9B9B9),
                  ),
                  prefixIcon: Icon(
                    Icons.search,
                    color: Color(0xFFB99A9A),
                    size: 20,
                  ),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 14,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 22),

            // 카테고리 제목
            const Text(
              '카테고리',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),

            const SizedBox(height: 16),

            // 카테고리 버튼
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                categoryItem(context, Icons.piano, '악기'),
                categoryItem(context, Icons.person, '작곡가'),
                categoryItem(context, Icons.library_music, '종류'),
                categoryItem(context, Icons.account_balance, '시대'),
              ],
            ),

            const SizedBox(height: 28),

            // 오늘의 용어 카드
            todayTermCard(),

            const SizedBox(height: 32),

            // 비슷한 용어 제목
            Row(
              children: [
                Container(
                  width: 2,
                  height: 26,
                  color: goldColor,
                ),

                const SizedBox(width: 12),

                const Text(
                  '비슷한 용어',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: mainColor,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // 비슷한 용어 목록
            termCard(
              'Allegretto',
              'Allegro보다 조금 느리고 가볍게\n연주하는 것을 의미합니다.',
              'A',
            ),

            const SizedBox(height: 14),

            termCard(
              'Vivace',
              '빠르고 생기있게\n연주하는 것을 의미합니다.',
              'V',
            ),

            const SizedBox(height: 14),

            termCard(
              'Allegro assai',
              '매우 빠르게\n연주하는 것을 의미합니다.',
              'A',
            ),
          ],
        ),
      ),

      // 하단 내비게이션
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 2,
        selectedItemColor: mainColor,
        unselectedItemColor: const Color(0xFFBDBDBD),
        backgroundColor: Colors.white,
        selectedFontSize: 11,
        unselectedFontSize: 11,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: '탐색',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.folder_outlined),
            label: '기록',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.music_note),
            label: '홈',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.forum_outlined),
            label: '커뮤니티',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_circle_outlined),
            label: '프로필',
          ),
        ],

        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const ExplorePage(),
              ),
            );
          } else if (index == 1) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const RecordPage(),
              ),
            );
          } else if (index == 2) {
            Navigator.pop(context);
          } else if (index == 3) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const CommunityPage(),
              ),
            );
          } else if (index == 4) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const ProfilePage(),
              ),
            );
          }
        },
      ),
    );
  }

 // 카테고리 위젯
  Widget categoryItem(
    BuildContext context,
    IconData icon,
    String title,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DictionaryCategoryPage(
              category: title,
            ),
          ),
        );
      },
      child: Column(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x08000000),
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Icon(
              icon,
              color: goldColor,
              size: 24,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: mainColor,
            ),
          ),
        ],
      ),
    );
  }

  // 오늘의 용어 카드
  Widget todayTermCard() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 12),
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        color: mainColor,
        borderRadius: BorderRadius.circular(28),
        boxShadow: const [
          BoxShadow(
            color: Color(0x304A0F12),
            blurRadius: 15,
            offset: Offset(0, 10),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '오늘의 용어',
            style: TextStyle(
              fontSize: 11,
              letterSpacing: 2,
              fontWeight: FontWeight.bold,
              color: goldColor,
            ),
          ),

          const SizedBox(height: 14),

          const Text(
            'Allegro',
            style: TextStyle(
              fontFamily: 'PlayfairDisplay',
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 12),

          const Text(
            '빠르고 경쾌하게 연주하라는 뜻으로,\n'
            '클래식 음악에서 자주 사용되는\n'
            '빠르기말입니다.',
            style: TextStyle(
              fontSize: 13,
              height: 1.7,
              color: Color(0xFFE4CDCD),
            ),
          ),

          const SizedBox(height: 24),

          // 오디오로 듣기 버튼
          ElevatedButton(
            onPressed: () {
              // 추후 오디오 재생 기능 연결
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: goldColor,
              foregroundColor: mainColor,
              elevation: 0,
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 12,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.play_arrow, size: 16),

                SizedBox(width: 6),

                Text(
                  '오디오로 듣기',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 비슷한 용어 카드
  Widget termCard(
    String title,
    String description,
    String letter,
  ) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 12),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x08000000),
            blurRadius: 3,
            offset: Offset(0, 2),
          ),
        ],
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'PlayfairDisplay',
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: mainColor,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 12,
                    height: 1.6,
                    color: Color(0xFFAA8888),
                  ),
                ),
              ],
            ),
          ),

          CircleAvatar(
            radius: 13,
            backgroundColor: backgroundColor,
            child: Text(
              letter,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: goldColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}