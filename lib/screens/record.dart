import 'package:flutter/material.dart';
import 'writeRecord.dart';

class RecordPage extends StatefulWidget {
  const RecordPage({super.key});

  @override
  State<RecordPage> createState() => _RecordPageState();
}

class _RecordPageState extends State<RecordPage> {
  final Color mainColor = const Color(0xFF4A0F12);
  final Color backgroundColor = const Color(0xFFFBF6F1);
  final Color goldColor = const Color(0xFFD0A75A);

  // 작성한 관람 기록 목록
  final List<Map<String, dynamic>> records = [];

  // 관람 기록 작성 페이지로 이동
  Future<void> writeRecord() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const WriteRecordPage(),
      ),
    );

    if (!mounted) return;

    if (result is Map) {
      setState(() {
        records.insert(0, Map<String, dynamic>.from(result));
      });
    }
  }

  // 평균 별점 계산
  double get averageRating {
    if (records.isEmpty) return 0;

    int total = 0;

    for (final record in records) {
      total += record['rating'] as int;
    }

    return total / records.length;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        title: const Text(
          '관람 기록',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.bold,
            color: Color(0xFF4A0F12),
          ),
        ),
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            size: 18,
            color: Colors.black,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),

      body: records.isEmpty
          ? emptyRecordPage()
          : myRecordPage(),
    );
  }

  // 기록이 없을 때 표시되는 화면
  Widget emptyRecordPage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Column(
        children: [
          const SizedBox(height: 20),

          Text(
            '아직 관람 기록이 없어요',
            style: TextStyle(
              fontFamily: 'RIDIBatang',
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: mainColor,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            '첫 공연의 감상을 남겨 보세요',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: mainColor,
            ),
          ),

          const SizedBox(height: 14),

          const Text(
            '공연을 본 후 감상을 적어 두면\n'
            '나만의 클래식 취향을 알아갈 수 있어요',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              height: 1.5,
              color: Color(0xFF777777),
            ),
          ),

          const SizedBox(height: 35),

          recordStep(
            number: '1',
            title: '공연 고르기',
            description: '본 공연을 기록에 추가해요',
          ),

          const SizedBox(height: 14),

          recordStep(
            number: '2',
            title: '감상 적기',
            description: '나만의 기록을 작성해 주세요',
          ),

          const SizedBox(height: 14),

          recordStep(
            number: '3',
            title: '기록 모아보기',
            description: '소중한 공연의 순간을 간직해요',
          ),

          const SizedBox(height: 24),

          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: writeRecord,
              style: ElevatedButton.styleFrom(
                backgroundColor: mainColor,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('첫 기록 남기기'),
            ),
          ),
        ],
      ),
    );
  }

  // 기록이 있을 때 표시되는 화면
  Widget myRecordPage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),

          Text(
            '나의 관람 기록',
            style: TextStyle(
              fontFamily: 'RIDIBatang',
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: mainColor,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            '음악과 함께한 순간을 기록해요',
            style: TextStyle(
              fontSize: 12,
              color: Color(0xFF777777),
            ),
          ),

          const SizedBox(height: 25),

          // 관람 통계
          Row(
            children: [
              Expanded(
                child: statisticCard(
                  title: '총 관람 기록',
                  value: '${records.length}회',
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: statisticCard(
                  title: '평균 별점',
                  value: averageRating.toStringAsFixed(1),
                ),
              ),
            ],
          ),

          const SizedBox(height: 30),

          Text(
            '최근 관람 기록',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: mainColor,
            ),
          ),

          const SizedBox(height: 15),

          // 작성한 기록 목록
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: records.length,
            itemBuilder: (context, index) {
              final record = records[index];

              return recordCard(record);
            },
          ),

          const SizedBox(height: 20),

          // 새 기록 작성 버튼
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: writeRecord,
              style: ElevatedButton.styleFrom(
                backgroundColor: mainColor,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                '+ 새로운 관람 기록 작성하기',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(height: 25),
        ],
      ),
    );
  }

  // 통계 카드
  Widget statisticCard({
    required String title,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF777777),
            ),
          ),

          const SizedBox(height: 10),

          Text(
            value,
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: mainColor,
            ),
          ),
        ],
      ),
    );
  }

  // 관람 기록 카드
  Widget recordCard(Map<String, dynamic> record) {
    final int rating = record['rating'] as int;
    final String review = record['review'] as String;
    final List<String> favoriteWorks =
        List<String>.from(record['favoriteWorks'] as List);

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: const Color(0xFFEADFDA),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '나의 관람 기록',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: mainColor,
            ),
          ),

          const SizedBox(height: 12),

          // 별점 표시
          Row(
            children: List.generate(5, (index) {
              return Icon(
                index < rating
                    ? Icons.star
                    : Icons.star_border,
                color: goldColor,
                size: 22,
              );
            }),
          ),

          const SizedBox(height: 14),

          // 감상평
          Text(
            review.trim().isEmpty
                ? '작성한 감상평이 없어요.'
                : review,
            style: const TextStyle(
              fontSize: 13,
              height: 1.6,
              color: Color(0xFF555555),
            ),
          ),

          if (favoriteWorks.isNotEmpty) ...[
            const SizedBox(height: 14),

            const Divider(color: Color(0xFFEEEEEE)),

            const SizedBox(height: 8),

            Text(
              '선호 작품: ${favoriteWorks.join(', ')}',
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF777777),
              ),
            ),
          ],
        ],
      ),
    );
  }

  // 단계별 안내 카드
  Widget recordStep({
    required String number,
    required String title,
    required String description,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 17,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: mainColor,
              shape: BoxShape.circle,
            ),
            child: Text(
              number,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(width: 12),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                description,
                style: const TextStyle(
                  fontSize: 11,
                  color: Color(0xFF777777),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}