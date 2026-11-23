import 'package:flutter/material.dart';

class SaveRecordPage extends StatelessWidget {
  final int rating;
  final String review;
  final List<String> favoriteWorks;

  const SaveRecordPage({
    super.key,
    required this.rating,
    required this.review,
    required this.favoriteWorks,
  });

  @override
  Widget build(BuildContext context) {
    const Color mainColor = Color(0xFF4A0F12);
    const Color backgroundColor = Color(0xFFFBF6F1);
    const Color goldColor = Color(0xFFD0A75A);

    return Scaffold(
      backgroundColor: backgroundColor,

      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const Text(
          '관람 기록',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.bold,
            color: mainColor,
          ),
        ),
        centerTitle: true,
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const Spacer(),

              // 저장 완료 아이콘
              Container(
                width: 85,
                height: 85,
                decoration: BoxDecoration(
                  color: goldColor.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_circle,
                  size: 55,
                  color: goldColor,
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                '관람 기록 작성 완료!',
                style: TextStyle(
                  fontFamily: 'RIDIBatang',
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: mainColor,
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                '소중한 공연의 순간이 기록되었어요.\n나만의 클래식 이야기를 쌓아가 보세요.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  height: 1.7,
                  color: Color(0xFF777777),
                ),
              ),

              const SizedBox(height: 30),

              // 작성한 기록 미리보기
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: const Color(0xFFEADFDA),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '나의 관람 기록',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: mainColor,
                      ),
                    ),

                    const SizedBox(height: 18),

                    // 별점
                    Row(
                      children: [
                        ...List.generate(5, (index) {
                          return Icon(
                            index < rating
                                ? Icons.star
                                : Icons.star_border,
                            color: goldColor,
                            size: 23,
                          );
                        }),
                        const SizedBox(width: 10),
                        Text(
                          '$rating.0 / 5.0',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF777777),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 18),

                    const Divider(color: Color(0xFFEEEEEE)),

                    const SizedBox(height: 12),

                    const Text(
                      '감상평',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: mainColor,
                      ),
                    ),

                    const SizedBox(height: 8),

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
                      const SizedBox(height: 18),
                      const Divider(color: Color(0xFFEEEEEE)),
                      const SizedBox(height: 12),
                      const Text(
                        '선호 작품',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: mainColor,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        favoriteWorks.join(', '),
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF555555),
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              const Spacer(),

              // 내 관람 기록으로 돌아가기
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context, true);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: mainColor,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    '내 관람 기록으로 돌아가기',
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
        ),
      ),
    );
  }
}