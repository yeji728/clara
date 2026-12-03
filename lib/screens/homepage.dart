import 'package:flutter/material.dart';
import 'record.dart';
import 'community.dart';
import 'profile.dart';
import 'explore.dart';
import 'dictionary.dart';
import 'dictionarySearch.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final Color backgroundColor = const Color(0xFFFBF6F1);
  final Color mainColor = const Color(0xFF3B1220);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // 상단 로고와 프로필
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Clara',
                      style: TextStyle(
                        fontFamily: 'PlayfairDisplay',
                        fontSize: 27,
                        fontWeight: FontWeight.bold,
                        color: mainColor,
                      ),
                    ),

                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ProfilePage(),
                          ),
                        );
                      },
                      child: const CircleAvatar(
                        radius: 18,
                        backgroundColor: Color(0xFFD9D9D9),
                        child: Icon(
                          Icons.person,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // 오늘의 추천 클래식 배너
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Container(
                  width: double.infinity,
                  height: 350,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: mainColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Stack(
                    children: [

                      Positioned.fill(
                        child: Image.asset(
                          'images/beethoven.png',
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return const ColoredBox(
                              color: Color(0xFF806456),
                              child: Center(
                                child: Icon(
                                  Icons.image_outlined,
                                  size: 45,
                                  color: Colors.white70,
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      // 사진 위 어두운 오버레이
                      Positioned.fill(
                        child: Container(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.black26,
                                Color(0xAA3B1220),
                                Color(0xEE3B1220),
                              ],
                            ),
                          ),
                        ),
                      ),

                      // 배너 안의 텍스트
                      Padding(
                        padding: const EdgeInsets.all(22),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            // 추천 클래식 태그
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 7,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFD0A75A).withValues(alpha: 0.8),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Text(
                                  '오늘의 추천 클래식',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height: 30),

                            // 작곡가 이름
                            const Text(
                              'L.v.Beethoven',
                              style: TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),

                            const SizedBox(height: 14),

                            // 클래식 명
                            const Text(
                              'Piano Concerto No.5 Op.73',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 3),

                            // 클래식 명
                            const Text(
                              '황제',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),

                            const Spacer(),

                            // 간단한 클래식 설명
                            const Text(
                              '베토벤의 마지막 피아노 협주곡\n웅장하고 화려한 선율\n서정적인 멜로디와 에너지의 조화',
                              style: TextStyle(
                                fontSize: 13,
                                height: 1.4,
                                color: Colors.white,
                              ),
                            ),

                            const SizedBox(height: 18),

                            // Listen Now 버튼
                            Center(
                              child: SizedBox(
                                width: 200,
                                height: 50,
                                child: ElevatedButton(
                                  onPressed: () {},
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor:
                                        const Color(0xFFD0A75A).withValues(alpha: 0.9),
                                    foregroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(8),
                                    ),
                                  ),
                                  child: const Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        'Listen Now',
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(width: 8),
                                      Icon(
                                        Icons.play_arrow,
                                        size: 18,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 28),

              // 클래식 용어 사전
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  children: [
                    const Text(
                      '클래식 용어 사전',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),

                    const SizedBox(width: 6),

                    // 책 아이콘 클릭 시 용어 사전으로 이동
                    Material(
                      color: const Color(0xFFF2E9DA),
                      shape: const CircleBorder(),
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        customBorder: const CircleBorder(),

                        // 클릭했을 때 나타나는 색상
                        splashColor: const Color(0xFFD0A75A).withOpacity(0.4),
                        highlightColor: const Color(0xFFE3CDA7),

                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const DictionaryPage(),
                            ),
                          );
                        },

                        child: const SizedBox(
                          width: 34,
                          height: 34,
                          child: Icon(
                            Icons.menu_book,
                            color: Color(0xFFD0A75A),
                            size: 18,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // 클래식 용어 검색창
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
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
                  decoration: InputDecoration(
                    hintText: '클래식 용어를 입력해주세요',
                    hintStyle: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFFC9B9B9),
                    ),
                    prefixIcon: const Icon(
                      Icons.search,
                      color: Color(0xFFB99A9A),
                      size: 20,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 14,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(13),
                      borderSide: const BorderSide(
                        color: Color(0xFFF0E8DD),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(13),
                      borderSide: const BorderSide(
                        color: Color(0xFF3B1220),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 22),

              // 인기 있는 공연 제목
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  '인기있는 공연',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF333333),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              // 공연 카드 목록
              SizedBox(
                height: 185,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  children: [
                    concertCard(
                      'images/p1.png',
                      '2026 성남아트센터\n송년음악회',
                      '성남시립교향악단',
                      '성남아트센터 오페라하우스\n2026.12.31',
                    ),

                    const SizedBox(width: 14),

                    concertCard(
                      'images/p2.png',
                      '월드 애니메이션 OST\n콘서트',
                      '밀레니엄심포니오케스트라',
                      '롯데콘서트홀\n2027.01.24',
                    ),

                    const SizedBox(width: 14),

                    concertCard(
                      'images/p3.png',
                      'KBS교향악단 70주년\n기념 송년음악회',
                      '고양시립합창단',
                      '예술의전당 콘서트홀\n2026.12.24',
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),
            ],
          ),
        ),
      ),

      // 하단 내비게이션
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 2,

        onTap: (index) {
          //탐색 페이지
          if (index == 0) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const ExplorePage(),
              ),
            );
          } else if (index == 1) {
            //기록 페이지
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const RecordPage(),
              ),
            );
          }  else if (index == 3) {
              //커뮤니티 페이지
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CommunityPage(),
                ),
              );
            }
            else if (index == 4) {
              //프로필 페이지
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProfilePage(),
                ),
              );
            }
          },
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
            icon: Icon(Icons.comment),
            label: '커뮤니티',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_circle_outlined),
            label: '프로필',
          ),
        ],
      ),
    );
  }

  // 공연 카드 위젯
  Widget concertCard(
    String imagePath,
    String title,
    String composer,
    String info,
  ) {
    return Container(
      width: 165,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // 공연 이미지
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: Image.asset(
              imagePath,
              width: 48,
              height: 48,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: const Color(0xFFD9D9D9),
                    borderRadius: BorderRadius.circular(6),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 10),

          Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),

          const SizedBox(height: 3),

          Text(
            composer,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.black87,
            ),
          ),

          const SizedBox(height: 3),

          Text(
            info,
            style: const TextStyle(
              fontSize: 11,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}