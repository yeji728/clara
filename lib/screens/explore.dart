import 'package:flutter/material.dart';
import 'homepage.dart';
import 'record.dart';
import 'community.dart';
import 'profile.dart';
import 'concertDetail.dart';
import 'aiRecommendation.dart';

class ExplorePage extends StatefulWidget {
  const ExplorePage({super.key});

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  static const Color mainColor = Color(0xFF3B1220);
  static const Color backgroundColor = Color(0xFFFBF6F1);
  static const Color goldColor = Color(0xFFD0A75A);

  final TextEditingController searchController = TextEditingController();

  String searchText = '';
  bool showFilters = false;
  String selectedFilter = '전체';

  // 공연 데이터
  final List<Map<String, String>> concerts = [
    {
      'day': '24',
      'month': 'DEC',
      'weekday': 'THU',
      'title': 'KBS교향악단 70주년 기념 송년음악회〈합창〉',
      'location': '예술의전당 콘서트홀',
      'price': 'R석 150,000원',
      'image': 'images/p3.png',
      'category': '합창',
      'artist': 'KBS교향악단',
      'duration': '확인 필요',
      'intermission': '확인 필요',
      'description': '합창과 오케스트라가 함께하는 송년음악회입니다.',
      'address': '주소 확인 필요',
      'program1': '',
      'program2': '',
      'tags': '# 합창|# 송년음악회',
      'mapImage': '',
    },
    {
      'day': '31',
      'month': 'DEC',
      'weekday': 'THU',
      'title': '2026 성남아트센터 송년음악회',
      'location': '성남아트센터 오페라하우스',
      'price': 'R석 60,000원',
      'image': 'images/p1.png',
      'category': '오페라',
      'artist': '출연진 확인 필요',
      'duration': '확인 필요',
      'intermission': '확인 필요',
      'description': '성남아트센터에서 열리는 송년음악회입니다.',
      'address': '주소 확인 필요',
      'program1': '',
      'program2': '',
      'tags': '# 송년음악회',
      'mapImage': '',
    },
    {
      'day': '24',
      'month': 'JAN',
      'weekday': 'SUN',
      'title': '월드 애니메이션 OST 콘서트',
      'location': '롯데콘서트홀',
      'price': 'R석120,000원',
      'image': 'images/p2.png',
      'category': '오케스트라',
      'artist': '출연진 확인 필요',
      'duration': '확인 필요',
      'intermission': '확인 필요',
      'description': '애니메이션 OST를 감상하는 콘서트입니다.',
      'address': '주소 확인 필요',
      'program1': '',
      'program2': '',
      'tags': '# 애니메이션|# OST',
      'mapImage': '',
    },
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void openConcertDetail(Map<String, String> concert) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ConcertDetailPage(
          title: concert['title'] ?? '',
          image: concert['image'] ?? '',
          location: concert['location'] ?? '',
          price: concert['price'] ?? '',
          date: concert['date'] ?? "${concert['month'] ?? ''} ${concert['day'] ?? ''}일",
          artist: concert['artist'] ?? '출연진 확인 필요',
          duration: concert['duration'] ?? '확인 필요',
          intermission: concert['intermission'] ?? '확인 필요',
          description: concert['description'] ?? '공연 소개 준비 중',
          address: concert['address'] ?? '주소 확인 필요',
          program1: concert['program1'] ?? '',
          program2: concert['program2'] ?? '',
          tags: concert['tags'] ?? '',
          mapImage: concert['mapImage'] ?? '',
        ),
      ),
    );
  }

  void showConcertDetail(String title) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: backgroundColor,
          title: Text(
            title,
            style: const TextStyle(
              color: mainColor,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: const Text(
            '추천 공연 화면입니다.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                '확인',
                style: TextStyle(color: mainColor),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // 검색 및 카테고리 필터 적용
    final filteredConcerts = concerts.where((concert) {
      final keyword = searchText.toLowerCase();

      final matchesSearch =
          concert['title']!.toLowerCase().contains(keyword) ||
          concert['location']!.toLowerCase().contains(keyword) ||
          concert['category']!.toLowerCase().contains(keyword);

      final matchesFilter =
          selectedFilter == '전체' ||
          concert['category'] == selectedFilter;

      return matchesSearch && matchesFilter;
    }).toList();

    return Scaffold(
      backgroundColor: backgroundColor,

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 30, 24, 30),
          children: [
            // 상단 제목 및 프로필
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  '공연 추천',
                  style: TextStyle(
                    fontSize: 22,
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
                    radius: 19,
                    backgroundColor: Color(0xFFF0E4DA),
                    child: Icon(
                      Icons.person,
                      color: mainColor,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 38),

            // 검색창
            Container(
              height: 48,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: const Color(0xFFF0E8DD),
                ),
              ),
              child: TextField(
                controller: searchController,
                onChanged: (value) {
                  setState(() {
                    searchText = value;
                  });
                },
                decoration: const InputDecoration(
                  hintText: 'Search',
                  hintStyle: TextStyle(
                    color: Color(0xFFA9A9A9),
                    fontSize: 13,
                  ),
                  prefixIcon: Icon(
                    Icons.search,
                    color: goldColor,
                    size: 21,
                  ),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 14,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            // AI 추천 영역
            const Text(
              'C U R A T E D',
              style: TextStyle(
                fontSize: 10,
                color: goldColor,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
            ),

            const SizedBox(height: 5),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'AI 추천',
                  style: TextStyle(
                    fontFamily: 'RIDIBatang',
                    fontSize: 21,
                    color: mainColor,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AiRecommendationPage(
                          concerts: concerts,
                        ),
                      ),
                    );
                  },
                  child: const Text(
                    '더 추천받기',
                    style: TextStyle(
                      fontSize: 11,
                      color: goldColor,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // AI 추천 공연 배너
            recommendedConcertCard(),

            const SizedBox(height: 32),

            // 다가오는 공연
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  '다가오는 공연',
                  style: TextStyle(
                    fontFamily: 'RIDIBatang',
                    fontSize: 20,
                    color: mainColor,
                  ),
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      showFilters = !showFilters;
                    });
                  },
                  icon: const Icon(
                    Icons.tune,
                    size: 20,
                    color: mainColor,
                  ),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.white,
                    side: const BorderSide(
                      color: Color(0xFFF0E8DD),
                    ),
                  ),
                ),
              ],
            ),

            // 필터 선택
            if (showFilters) ...[
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  filterChip('전체'),
                  filterChip('오케스트라'),
                  filterChip('피아노'),
                ],
              ),
            ],

            const SizedBox(height: 16),

            // 공연 목록
            if (filteredConcerts.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 40),
                child: Center(
                  child: Text(
                    '검색 결과가 없습니다.',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              )
            else
              ...filteredConcerts.map(
                (concert) => Padding(
                  padding: const EdgeInsets.only(bottom: 18),
                  child: upcomingConcertCard(concert),
                ),
              ),
          ],
        ),
      ),

      // 하단 내비게이션
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 0,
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
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const RecordPage(),
              ),
            );
          } else if (index == 2) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const HomePage(),
              ),
            );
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

  // AI 추천 공연 카드
  Widget recommendedConcertCard() {
    return Container(
      height: 300,
      decoration: BoxDecoration(
        color: const Color(0xFF8C445B),
        borderRadius: BorderRadius.circular(16),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          // 공연 이미지
          Positioned.fill(
            child: Image.asset(
              'images/p4.png',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return const ColoredBox(
                  color: Color(0xFFB97E91),
                  child: Center(
                    child: Icon(
                      Icons.music_note,
                      size: 70,
                      color: Colors.white54,
                    ),
                  ),
                );
              },
            ),
          ),

          // 하단 그라데이션
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    mainColor.withValues(alpha: 0.15),
                    mainColor.withValues(alpha: 0.95),
                  ],
                  stops: const [0.35, 0.55, 1.0],
                ),
              ),
            ),
          ),

          // 공연 정보
          Positioned(
            left: 16,
            right: 16,
            bottom: 18,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '김선욱 베토벤 피아노 소나타 전곡 시리즈 Ⅱ (1.17)',
                  style: TextStyle(
                    fontSize: 29,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 4),

                const Text(
                  '예술의전당 콘서트홀',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 12),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Expanded(
                      child: Text(
                        'AI 추천 이유\n피아니스트 김선욱의 깊이 있는 해석으로 베토벤 피아노 소나타의 매력을 생생하게 느낄 수 있는 공연입니다.',
                        style: TextStyle(
                          fontSize: 12,
                          height: 1.3,
                          color: Colors.white,
                        ),
                      ),
                    ),

                    ElevatedButton(
                      onPressed: () {
                        openConcertDetail({
                          'title': '김선욱 베토벤 피아노 소나타 전곡 시리즈 Ⅱ (1.17)',
                          'location': '예술의전당 콘서트홀',
                          'image': 'images/p4.png',
                          'price': '가격 확인 필요',
                          'date': '1월 17일',
                          'artist': '피아니스트 김선욱',
                          'description': '베토벤 피아노 소나타를 감상하는 독주회입니다.',
                          'tags': '# 베토벤|# 피아노',
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: goldColor,
                        foregroundColor: mainColor,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '구매하러 가기',
                            style: TextStyle(fontSize: 11),
                          ),
                          SizedBox(width: 4),
                          Icon(Icons.arrow_forward_ios, size: 11),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 필터 버튼
  Widget filterChip(String label) {
    final isSelected = selectedFilter == label;

    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) {
        setState(() {
          selectedFilter = label;
        });
      },
      selectedColor: mainColor,
      backgroundColor: Colors.white,
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : mainColor,
        fontSize: 11,
      ),
      side: const BorderSide(
        color: Color(0xFFEADDE0),
      ),
      showCheckmark: false,
    );
  }

  // 다가오는 공연 카드
  Widget upcomingConcertCard(Map<String, String> concert) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // 공연 날짜
        SizedBox(
          width: 52,
          child: Column(
            children: [
              Text(
                concert['month'] ?? '',
                style: const TextStyle(
                  fontSize: 10,
                  color: goldColor,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),

              const SizedBox(height: 3),

              Text(
                concert['day'] ?? '',
                style: const TextStyle(
                  fontFamily: 'RIDIBatang',
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: mainColor,
                ),
              ),

              Text(
                concert['weekday'] ?? '',
                style: const TextStyle(
                  fontSize: 10,
                  color: Color(0xFFB79C9B),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(width: 12),

        // 공연 정보 카드
        Expanded(
          child: Container(
            height: 104,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x0A000000),
                  blurRadius: 3,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    concert['image'] ?? '',
                    width: 70,
                    height: 84,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: 70,
                        height: 84,
                        color: const Color(0xFFF3E3E7),
                        child: const Icon(
                          Icons.music_note,
                          color: mainColor,
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        concert['title'] ?? '',
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: mainColor,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),

                      const SizedBox(height: 5),

                      Row(
                        children: [
                          const Icon(
                            Icons.location_on_outlined,
                            size: 11,
                            color: Color(0xFFB48F94),
                          ),
                          const SizedBox(width: 2),
                          Expanded(
                            child: Text(
                              concert['location'] ?? '',
                              style: const TextStyle(
                                fontSize: 10,
                                color: Color(0xFFB48F94),
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),

                      const Spacer(),

                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              concert['price'] ?? '',
                              style: const TextStyle(
                                fontSize: 11,
                                color: mainColor,
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () => openConcertDetail(concert),
                            child: const Text(
                              '상세보기 ›',
                              style: TextStyle(
                                fontSize: 10,
                                color: goldColor,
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
      ],
    );
  }
}