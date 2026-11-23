import 'package:flutter/material.dart';
import 'saveRecord.dart';

class WriteRecordPage extends StatefulWidget {
  const WriteRecordPage({super.key});

  @override
  State<WriteRecordPage> createState() => _WriteRecordPageState();
}

class _WriteRecordPageState extends State<WriteRecordPage> {
  final Color mainColor = const Color(0xFF4A0F12);
  final Color backgroundColor = const Color(0xFFFBF6F1);

  int selectedRating = 0;
  final TextEditingController reviewController = TextEditingController();

  // 선호 작품 목록
  List<String> favoriteWorks = [];

  @override
  void dispose() {
    reviewController.dispose();
    super.dispose();
  }

  // 선호 작품 추가
  void addFavoriteWork() {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('선호 작품 등록'),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(
              hintText: '음악 제목을 입력해 주세요',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('취소'),
            ),
            TextButton(
              onPressed: () {
                if (controller.text.trim().isNotEmpty) {
                  setState(() {
                    favoriteWorks.add(controller.text.trim());
                  });
                  Navigator.pop(dialogContext);
                }
              },
              child: const Text('추가'),
            ),
          ],
        );
      },
    );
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
            color: Colors.black,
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

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const SizedBox(height: 16),

            // 공연 정보 카드
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: mainColor,
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '공연명',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    '작곡가명',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    '공연장 위치 · 00월 00일',
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // 별점
            Text(
              '별점',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: mainColor,
              ),
            ),

            const SizedBox(height: 12),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                return IconButton(
                  onPressed: () {
                    setState(() {
                      selectedRating = index + 1;
                    });
                  },
                  icon: Icon(
                    index < selectedRating
                        ? Icons.star
                        : Icons.star_border,
                    color: const Color(0xFFD0A75A),
                    size: 32,
                  ),
                );
              }),
            ),

            Center(
              child: Text(
                selectedRating == 0
                    ? '별을 탭해 평가해 주세요'
                    : '$selectedRating.0 / 5.0',
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF777777),
                ),
              ),
            ),

            const SizedBox(height: 26),

            // 감상평
            Text(
              '감상평',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: mainColor,
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: reviewController,
              maxLines: 5,
              maxLength: 300,
              decoration: InputDecoration(
                hintText: '느낀 점을 자유롭게 적어주세요',
                hintStyle: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF999999),
                ),
                filled: true,
                fillColor: Colors.white,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(
                    color: Color(0xFFC8A5A5),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(color: mainColor),
                ),
              ),
            ),

            const SizedBox(height: 22),

            // 선호 작품 등록
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '선호 작품 등록',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: mainColor,
                  ),
                ),
                TextButton(
                  onPressed: addFavoriteWork,
                  child: const Text(
                    '추가',
                    style: TextStyle(
                      fontSize: 12,
                      color: Color(0xFFD0A75A),
                    ),
                  ),
                ),
              ],
            ),

            // 선호 작품 목록
            if (favoriteWorks.isEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  '아직 등록된 작품이 없어요',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ),

            ...favoriteWorks.map((work) {
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.music_note,
                      color: Color(0xFF4A0F12),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        work,
                        style: const TextStyle(fontSize: 13),
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        setState(() {
                          favoriteWorks.remove(work);
                        });
                      },
                      icon: const Icon(
                        Icons.close,
                        size: 18,
                      ),
                    ),
                  ],
                ),
              );
            }),

            const SizedBox(height: 22),

            // 기록 저장하기 버튼
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: () async {
                  if (selectedRating == 0) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('별점을 선택해 주세요'),
                      ),
                    );
                    return;
                  }

                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SaveRecordPage(
                        rating: selectedRating,
                        review: reviewController.text,
                        favoriteWorks: List<String>.from(favoriteWorks),
                      ),
                    ),
                  );

                  if (!mounted) return;

                  if (result == true) {
                    Navigator.pop(context, {
                      'rating': selectedRating,
                      'review': reviewController.text,
                      'favoriteWorks': List<String>.from(favoriteWorks),
                    });
                  }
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
                  '기록 저장하기',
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
    );
  }
}