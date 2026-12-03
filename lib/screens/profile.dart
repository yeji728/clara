import 'package:flutter/material.dart';
import 'homepage.dart';
import 'record.dart';
import 'community.dart';
import 'editProfile.dart';
import 'explore.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final Color mainColor = const Color(0xFF3B1220);
  final Color backgroundColor = const Color(0xFFFBF6F1);
  final Color goldColor = const Color(0xFFD0A75A);
  final Color pinkColor = const Color(0xFFF3E3E7);

  DateTime displayedMonth = DateTime(2026, 11);
  DateTime selectedDate = DateTime(2026, 11, 14);

  String selectedCategory = '관심 공연';
  bool notificationEnabled = false;

  String nickname = '나예진';
  String introduction = '클래식과 함께하는 나의 일상';

  // 실제 공연 데이터
final Map<int, List<Map<String, String>>> performances = {
  13: [
    {
      'title': '사이먼 래틀 & 바이에른 방송교향악단',
      'info': '예술의전당 콘서트홀',
    },
  ],

  14: [
    {
      'title': '이서현 바이올린 독주회',
      'info': '예술의전당 리사이틀홀 · 14:00',
    },
    {
      'title': '베르디 콘서트 오페라',
      'info': '예술의전당 콘서트홀 · 17:00',
    },
    {
      'title': '인디애나대학교 동문 갈라 콘서트',
      'info': '예술의전당 IBK챔버홀',
    },
  ],

  15: [
    {
      'title': '멘델스존, 바흐를 만나다',
      'info': '예술의전당 IBK챔버홀',
    },
  ],

  19: [
    {
      'title': '한화생명과 함께하는 11시 콘서트',
      'info': '예술의전당 콘서트홀 · 11:00',
    },
  ],

  25: [
    {
      'title': '차이콥스키의 낭만',
      'info': '예술의전당 콘서트홀',
    },
  ],

  27: [
    {
      'title': 'KT와 함께하는 마음을 담은 클래식',
      'info': '예술의전당 콘서트홀 · 11:00',
    },
  ],
};

  // 이전 달 / 다음 달
  void changeMonth(int amount) {
    setState(() {
      displayedMonth = DateTime(
        displayedMonth.year,
        displayedMonth.month + amount,
      );

      selectedDate = DateTime(
        displayedMonth.year,
        displayedMonth.month,
        1,
      );
    });
  }

  // 선택한 날짜 표시
  String dateTitle() {
    const weekdays = ['월', '화', '수', '목', '금', '토', '일'];

    return '${selectedDate.month}월 ${selectedDate.day}일 '
        '${weekdays[selectedDate.weekday - 1]}요일';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 30),
          children: [
            // 마이페이지 제목
            Text(
              '마이페이지',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: mainColor,
              ),
            ),

            const SizedBox(height: 20),

            // 프로필 영역
            profileSection(),

            const SizedBox(height: 30),

            // 공연 캘린더 제목
            Text(
              '공연 캘린더',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: mainColor,
              ),
            ),

            const SizedBox(height: 14),

            // 월 이동
            Row(
              children: [
                IconButton(
                  onPressed: () => changeMonth(-1),
                  icon: const Icon(Icons.chevron_left),
                  color: mainColor,
                ),

                Expanded(
                  child: Center(
                    child: Text(
                      '${displayedMonth.year}년 ${displayedMonth.month}월',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: mainColor,
                      ),
                    ),
                  ),
                ),

                IconButton(
                  onPressed: () => changeMonth(1),
                  icon: const Icon(Icons.chevron_right),
                  color: mainColor,
                ),
              ],
            ),

            const SizedBox(height: 15),

            // 공연 카테고리
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  categoryButton('관심 공연'),
                  categoryButton('예매 공연'),
                  categoryButton('관람 일정'),
                  categoryButton('관람 알림'),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // 캘린더
            calendarSection(),

            const SizedBox(height: 25),

            // 선택 날짜 공연 제목
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  dateTitle(),
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: mainColor,
                  ),
                ),

                TextButton(
                  onPressed: () {
                    showNotificationDialog();
                  },
                  child: Text(
                    '알림 설정',
                    style: TextStyle(
                      fontSize: 12,
                      color: mainColor,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            // 공연 목록
            performanceSection(),

            const SizedBox(height: 12),

            // 관람 알림 카드
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: pinkColor,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                '4 관람 전 알림\n공연 2시간 전 · 17:30',
                style: TextStyle(
                  color: mainColor,
                  fontSize: 12,
                  height: 1.6,
                ),
              ),
            ),

            const SizedBox(height: 12),

            // 알림 켜기 버튼
            SizedBox(
              height: 48,
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    notificationEnabled = !notificationEnabled;
                  });

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        notificationEnabled
                            ? '관람 전 알림이 켜졌습니다.'
                            : '관람 전 알림이 꺼졌습니다.',
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: mainColor,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                child: Text(
                  notificationEnabled
                      ? '관람 전 알림 끄기'
                      : '관람 전 알림 켜기',
                ),
              ),
            ),
          ],
        ),
      ),

      // 하단 내비게이션
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 4,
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
          if (index == 1) {
            // 기록 페이지
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const RecordPage(),
              ),
            );
          } else if (index == 2) {
            // 홈 페이지
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const HomePage(),
              ),
            );
          } else if (index == 3) {
            // 커뮤니티 페이지
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const CommunityPage(),
              ),
            );
          }
        },
      ),
    );
  }

  // 프로필 영역
  Widget profileSection() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 32,
            backgroundColor: pinkColor,
            child: Icon(
              Icons.person,
              size: 36,
              color: mainColor,
            ),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  nickname,
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: mainColor,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  introduction,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),

          OutlinedButton(
            onPressed: () async {
              final result =
                  await Navigator.push<Map<String, String>>(
                context,
                MaterialPageRoute(
                  builder: (context) => EditProfilePage(
                    nickname: nickname,
                    introduction: introduction,
                  ),
                ),
              );

              if (result != null && mounted) {
                setState(() {
                  nickname = result['nickname'] ?? nickname;
                  introduction =
                      result['introduction'] ?? introduction;
                });

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('프로필이 수정되었습니다.'),
                  ),
                );
              }
            },
            style: OutlinedButton.styleFrom(
              foregroundColor: mainColor,
              side: BorderSide(color: pinkColor),
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
              ),
            ),
            child: const Text(
              '프로필 수정',
              style: TextStyle(fontSize: 11),
            ),
          ),
        ],
      ),
    );
  }

  // 공연 카테고리 버튼
  Widget categoryButton(String title) {
    final bool isSelected = selectedCategory == title;

    return Padding(
      padding: const EdgeInsets.only(right: 7),
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedCategory = title;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 10,
          ),
          decoration: BoxDecoration(
            color: isSelected ? mainColor : Colors.white,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: isSelected
                  ? mainColor
                  : const Color(0xFFE8DADD),
            ),
          ),
          child: Text(
            title,
            style: TextStyle(
              fontSize: 11,
              color: isSelected ? Colors.white : mainColor,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  // 캘린더
  Widget calendarSection() {
    final int year = displayedMonth.year;
    final int month = displayedMonth.month;

    final int daysInMonth =
        DateTime(year, month + 1, 0).day;

    // 일요일부터 시작하도록 설정
    final int firstWeekday =
        DateTime(year, month, 1).weekday % 7;

    final int totalCells =
        ((firstWeekday + daysInMonth + 6) ~/ 7) * 7;

    return Column(
      children: [
        // 요일 표시
        Row(
          children: [
            for (final day in [
              '일',
              '월',
              '화',
              '수',
              '목',
              '금',
              '토'
            ])
              Expanded(
                child: Center(
                  child: Text(
                    day,
                    style: TextStyle(
                      fontSize: 11,
                      color: Color(0xFF777777),
                    ),
                  ),
                ),
              ),
          ],
        ),

        const SizedBox(height: 10),

        // 날짜 표시
        GridView.builder(
          shrinkWrap: true,
          physics:
              const NeverScrollableScrollPhysics(),
          itemCount: totalCells,
          gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            childAspectRatio: 0.95,
          ),

          itemBuilder: (context, index) {
            final int day =
                index - firstWeekday + 1;

            if (day < 1 || day > daysInMonth) {
              return const SizedBox();
            }

            final bool isSelected =
                selectedDate.year == year &&
                selectedDate.month == month &&
                selectedDate.day == day;

            final bool hasPerformance =
                month == 11 &&
                year == 2026 &&
                performances.containsKey(day);

            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedDate =
                      DateTime(year, month, day);
                });
              },

              child: Container(
                margin: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  color: isSelected
                      ? mainColor
                      : Colors.transparent,
                  shape: BoxShape.circle,
                ),

                child: Column(
                  mainAxisAlignment:
                      MainAxisAlignment.center,
                  children: [
                    Text(
                      '$day',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: isSelected
                            ? FontWeight.bold
                            : FontWeight.normal,
                        color: isSelected
                            ? Colors.white
                            : const Color(0xFF333333),
                      ),
                    ),

                    const SizedBox(height: 3),

                    if (hasPerformance)
                      Container(
                        width: 4,
                        height: 4,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? Colors.white
                              : goldColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  // 공연 목록
  Widget performanceSection() {
    final bool isNovember2026 =
        selectedDate.year == 2026 &&
        selectedDate.month == 11;

    final List<Map<String, String>>
        dailyPerformances = isNovember2026
            ? (performances[selectedDate.day] ?? [])
            : [];

    if (dailyPerformances.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          vertical: 28,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: const Center(
          child: Text(
            '등록된 공연 일정이 없습니다.',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey,
            ),
          ),
        ),
      );
    }

    return Column(
      children: dailyPerformances.map((performance) {
        return Container(
          margin: const EdgeInsets.only(bottom: 9),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
          ),

          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: pinkColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  Icons.music_note_outlined,
                  color: mainColor,
                  size: 22,
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      performance['title'] ?? '',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: mainColor,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      performance['info'] ?? '',
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  // 알림 설정 창
  void showNotificationDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('관람 알림 설정'),
          content: const Text(
            '공연 관람 전 알림을 설정하시겠습니까?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('취소'),
            ),

            TextButton(
              onPressed: () {
                setState(() {
                  notificationEnabled = true;
                });

                Navigator.pop(context);
              },
              child: const Text('설정'),
            ),
          ],
        );
      },
    );
  }
}