import 'package:flutter/material.dart';

class DictionaryCategoryPage extends StatefulWidget {
  final String category;

  const DictionaryCategoryPage({
    super.key,
    required this.category,
  });

  @override
  State<DictionaryCategoryPage> createState() =>
      _DictionaryCategoryPageState();
}

class _DictionaryCategoryPageState
    extends State<DictionaryCategoryPage> {
  static const Color mainColor = Color(0xFF4A0F12);
  static const Color backgroundColor = Color(0xFFFBF6F1);
  static const Color goldColor = Color(0xFFD0A75A);

  late String selectedCategory;

  @override
  void initState() {
    super.initState();
    selectedCategory = widget.category;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      appBar: AppBar(
        backgroundColor: backgroundColor,
        foregroundColor: mainColor,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          '클래식 용어 사전',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(
            selectedCategory,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: mainColor,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            '클래식을 알아가는 첫걸음',
            style: TextStyle(
              fontSize: 13,
              color: Color(0xFFAA8888),
            ),
          ),

          const SizedBox(height: 24),

          // 카테고리 선택 버튼
          Row(
            children: [
              categoryButton('악기'),
              categoryButton('작곡가'),
              categoryButton('종류'),
              categoryButton('시대'),
            ],
          ),

          const SizedBox(height: 24),

          const Text(
            '전체 3개',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 14),

          // 악기
          if (selectedCategory == '악기') ...[
            termCard(
              'Piano',
              '피아노',
              '건반을 눌러 현을 울리는 악기입니다.',
            ),
            termCard(
              'Violin',
              '바이올린',
              '활로 현을 마찰시켜 소리를 내는 현악기입니다.',
            ),
            termCard(
              'Cello',
              '첼로',
              '깊고 풍부한 음색을 가진 현악기입니다.',
            ),
          ],

          // 작곡가
          if (selectedCategory == '작곡가') ...[
            termCard(
              'Bach',
              '바흐',
              '바로크 시대를 대표하는 작곡가입니다.',
            ),
            termCard(
              'Mozart',
              '모차르트',
              '고전주의 시대를 대표하는 작곡가입니다.',
            ),
            termCard(
              'Beethoven',
              '베토벤',
              '고전주의와 낭만주의를 연결한 작곡가입니다.',
            ),
          ],

          // 종류
          if (selectedCategory == '종류') ...[
            termCard(
              'Symphony',
              '교향곡',
              '오케스트라를 위한 대규모 음악 작품입니다.',
            ),
            termCard(
              'Concerto',
              '협주곡',
              '독주 악기와 오케스트라가 함께 연주하는 곡입니다.',
            ),
            termCard(
              'Sonata',
              '소나타',
              '주로 독주 또는 이중주를 위한 기악곡입니다.',
            ),
          ],

          // 시대
          if (selectedCategory == '시대') ...[
            termCard(
              'Baroque',
              '바로크',
              '화려한 장식과 대위법이 발달한 시대입니다.',
            ),
            termCard(
              'Classical',
              '고전주의',
              '균형과 형식미를 중시한 시대입니다.',
            ),
            termCard(
              'Romantic',
              '낭만주의',
              '개인의 감정과 표현을 중시한 시대입니다.',
            ),
          ],
        ],
      ),
    );
  }

  // 카테고리 버튼
  Widget categoryButton(String title) {
    final bool isSelected = selectedCategory == title;

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 3),
        child: GestureDetector(
          onTap: () {
            setState(() {
              selectedCategory = title;
            });
          },
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: isSelected ? mainColor : Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: isSelected ? Colors.white : mainColor,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // 용어 카드
  Widget termCard(
    String english,
    String korean,
    String description,
  ) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  english,
                  style: const TextStyle(
                    fontFamily: 'PlayfairDisplay',
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    color: mainColor,
                  ),
                ),
              ),
              CircleAvatar(
                radius: 14,
                backgroundColor: backgroundColor,
                child: Text(
                  english[0],
                  style: const TextStyle(
                    fontSize: 12,
                    color: goldColor,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 6),

          Text(
            korean,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: goldColor,
            ),
          ),

          const SizedBox(height: 12),

          Text(
            description,
            style: const TextStyle(
              fontSize: 13,
              height: 1.6,
              color: Color(0xFFAA8888),
            ),
          ),
        ],
      ),
    );
  }
}