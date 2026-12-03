import 'package:flutter/material.dart';
import 'concertDetail.dart';

class AiRecommendationPage extends StatefulWidget {
  final List<Map<String, String>> concerts;

  const AiRecommendationPage({
    super.key,
    required this.concerts,
  });

  @override
  State<AiRecommendationPage> createState() =>
      _AiRecommendationPageState();
}

class _AiRecommendationPageState
    extends State<AiRecommendationPage> {

  static const Color mainColor = Color(0xFF3B1220);
  static const Color backgroundColor = Color(0xFFFBF6F1);
  static const Color goldColor = Color(0xFFD0A75A);

  String selectedCategory = '전체';

  // 카테고리별 추천 이유
  String recommendationReason(Map<String, String> concert) {
    switch (concert['category']) {
      case '합창':
        return '웅장한 합창과 오케스트라의 조화를 느껴보세요.';
      case '오페라':
        return '음악과 함께 특별한 공연을 경험해 보세요.';
      case '오케스트라':
        return '익숙한 선율을 통해 클래식의 매력을 느껴보세요.';
      case '피아노':
        return '피아노의 섬세한 선율과 깊은 감성을 느껴보세요.';
      default:
        return '클래식 입문자에게 추천하는 공연입니다.';
    }
  }

  // 공연 상세정보 페이지 이동
  void openConcertDetail(Map<String, String> concert) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ConcertDetailPage(
          title: concert['title'] ?? '',
          image: concert['image'] ?? '',
          location: concert['location'] ?? '',
          price: concert['price'] ?? '',
          date: concert['date'] ??
              "${concert['month'] ?? ''} ${concert['day'] ?? ''}일",
          artist: concert['artist'] ?? '출연진 확인 필요',
          duration: concert['duration'] ?? '확인 필요',
          intermission: concert['intermission'] ?? '확인 필요',
          description: concert['description'] ?? '',
          address: concert['address'] ?? '주소 확인 필요',
          program1: concert['program1'] ?? '',
          program2: concert['program2'] ?? '',
          tags: concert['tags'] ?? '',
          mapImage: concert['mapImage'] ?? '',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    // 기존 공연 데이터에서 카테고리 가져오기
    final categories = [
      '전체',
      ...widget.concerts
          .map((concert) => concert['category'] ?? '')
          .where((category) => category.isNotEmpty)
          .toSet(),
    ];

    // 선택한 카테고리에 해당하는 공연만 표시
    final filteredConcerts = widget.concerts.where((concert) {
      return selectedCategory == '전체' ||
          concert['category'] == selectedCategory;
    }).toList();

    return Scaffold(
      backgroundColor: backgroundColor,

      appBar: AppBar(
        backgroundColor: backgroundColor,
        foregroundColor: mainColor,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'AI 추천 공연',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 30),
          children: [

            const Text(
              'C U R A T E D  F O R  Y O U',
              style: TextStyle(
                fontSize: 10,
                color: goldColor,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              '당신을 위한 클래식',
              style: TextStyle(
                fontFamily: 'RIDIBatang',
                fontSize: 26,
                color: mainColor,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              '새로운 클래식 공연을 만나보세요.',
              style: TextStyle(
                fontSize: 12,
                color: Color(0xFF998184),
              ),
            ),

            const SizedBox(height: 24),

            // 카테고리 선택 버튼
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: categories.map((category) {
                return categoryButton(category);
              }).toList(),
            ),

            const SizedBox(height: 24),

            Text(
              '추천 공연 ${filteredConcerts.length}개',
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF998184),
              ),
            ),

            const SizedBox(height: 12),

            // 추천 공연 목록
            if (filteredConcerts.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 50),
                child: Center(
                  child: Text(
                    '추천 공연이 없습니다.',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              )
            else
              ...filteredConcerts.map(
                (concert) => Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: concertCard(concert),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // 카테고리 버튼
  Widget categoryButton(String category) {
    final bool isSelected = selectedCategory == category;

    return ChoiceChip(
      label: Text(category),
      selected: isSelected,
      showCheckmark: false,
      selectedColor: mainColor,
      backgroundColor: Colors.white,
      labelStyle: TextStyle(
        fontSize: 12,
        color: isSelected ? Colors.white : mainColor,
      ),
      side: const BorderSide(
        color: Color(0xFFE8DCD4),
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      onSelected: (selected) {
        setState(() {
          selectedCategory = category;
        });
      },
    );
  }

  // 추천 공연 카드
  Widget concertCard(Map<String, String> concert) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => openConcertDetail(concert),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: const Color(0xFFF0E6DE),
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // 공연 포스터
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  concert['image'] ?? '',
                  width: 85,
                  height: 125,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 85,
                      height: 125,
                      color: const Color(0xFFF3E3E7),
                      child: const Icon(
                        Icons.music_note,
                        color: mainColor,
                        size: 30,
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(width: 14),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // 공연 날짜
                    Text(
                      "${concert['month'] ?? ''} ${concert['day'] ?? ''}",
                      style: const TextStyle(
                        color: goldColor,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 5),

                    // 공연 제목
                    Text(
                      concert['title'] ?? '',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: mainColor,
                      ),
                    ),

                    const SizedBox(height: 5),

                    // 공연 장소
                    Text(
                      concert['location'] ?? '',
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFF998184),
                      ),
                    ),

                    const SizedBox(height: 10),

                    // 추천 이유
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(9),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF9F3E9),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          const Row(
                            children: [
                              Icon(
                                Icons.auto_awesome,
                                size: 12,
                                color: goldColor,
                              ),
                              SizedBox(width: 5),
                              Text(
                                '추천 이유',
                                style: TextStyle(
                                  fontSize: 10,
                                  color: goldColor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 5),

                          Text(
                            recommendationReason(concert),
                            style: const TextStyle(
                              fontSize: 11,
                              color: mainColor,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 10),

                    const Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          '상세보기',
                          style: TextStyle(
                            fontSize: 11,
                            color: goldColor,
                          ),
                        ),
                        Icon(
                          Icons.chevron_right,
                          size: 16,
                          color: goldColor,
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
}