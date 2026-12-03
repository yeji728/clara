import 'package:flutter/material.dart';

class DictionarySearchPage extends StatefulWidget {
  final String initialQuery;

  const DictionarySearchPage({
    super.key,
    this.initialQuery = '',
  });

  @override
  State<DictionarySearchPage> createState() =>
      _DictionarySearchPageState();
}

class _DictionarySearchPageState
    extends State<DictionarySearchPage> {
  static const Color mainColor = Color(0xFF4A0F12);
  static const Color backgroundColor = Color(0xFFFBF6F1);
  static const Color goldColor = Color(0xFFD0A75A);

  final searchController = TextEditingController();
  String query = '';

  // 검색용 예시 용어
  final List<List<String>> terms = [
    ['Allegro', '알레그로', '빠르고 경쾌하게 연주하라는 뜻입니다.'],
    ['Allegretto', '알레그레토', 'Allegro보다 조금 느리고 가볍게 연주하는 것을 의미합니다.'],
    ['Vivace', '비바체', '빠르고 생기 있게 연주하라는 뜻입니다.'],
    ['Allegro assai', '알레그로 아사이', '매우 빠르게 연주하라는 뜻입니다.'],
    ['Piano', '피아노', '건반을 눌러 현을 울리는 악기입니다.'],
    ['Violin', '바이올린', '활로 현을 마찰시켜 소리를 내는 현악기입니다.'],
    ['Cello', '첼로', '깊고 풍부한 음색을 가진 현악기입니다.'],
    ['Bach', '바흐', '바로크 시대를 대표하는 작곡가입니다.'],
    ['Mozart', '모차르트', '고전주의 시대를 대표하는 작곡가입니다.'],
    ['Beethoven', '베토벤', '고전주의와 낭만주의를 연결한 작곡가입니다.'],
    ['Symphony', '교향곡', '오케스트라를 위한 대규모 음악 작품입니다.'],
    ['Concerto', '협주곡', '독주 악기와 오케스트라가 함께 연주하는 곡입니다.'],
    ['Sonata', '소나타', '주로 독주 또는 이중주를 위한 기악곡입니다.'],
    ['Baroque', '바로크', '화려한 장식과 대위법이 발달한 시대입니다.'],
    ['Classical', '고전주의', '균형과 형식미를 중시한 시대입니다.'],
    ['Romantic', '낭만주의', '개인의 감정과 표현을 중시한 시대입니다.'],
  ];

  @override
  void initState() {
    super.initState();
    query = widget.initialQuery;
    searchController.text = query;
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    // 검색어가 포함된 용어만 가져오기
    final results = terms.where((term) {
      return term.join(' ')
          .toLowerCase()
          .contains(query.trim().toLowerCase());
    }).toList();

    return Scaffold(
      backgroundColor: backgroundColor,

      appBar: AppBar(
        backgroundColor: backgroundColor,
        foregroundColor: mainColor,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          '클래식 용어 검색',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // 검색창
            TextField(
              controller: searchController,
              onChanged: (value) {
                setState(() {
                  query = value;
                });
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
                ),
                suffixIcon: IconButton(
                  icon: const Icon(
                    Icons.close,
                    color: Color(0xFFB99A9A),
                  ),
                  onPressed: () {
                    searchController.clear();
                    setState(() {
                      query = '';
                    });
                  },
                ),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 24),

            Text(
              '검색 결과 ${results.length}개',
              style: const TextStyle(
                fontSize: 13,
                color: Color(0xFFAA8888),
              ),
            ),

            const SizedBox(height: 14),

            // 검색 결과
            Expanded(
              child: results.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment:
                            MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.search_off,
                            size: 48,
                            color: goldColor,
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            '검색 결과가 없어요.',
                            style: TextStyle(
                              color: mainColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            '다른 용어를 검색해 보세요.',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: results.length,
                      itemBuilder: (context, index) {
                        final term = results[index];

                        return termCard(
                          term[0],
                          term[1],
                          term[2],
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  // 검색 결과 카드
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