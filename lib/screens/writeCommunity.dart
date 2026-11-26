import 'package:flutter/material.dart';

class WriteCommunityPage extends StatefulWidget {
  const WriteCommunityPage({super.key});

  @override
  State<WriteCommunityPage> createState() =>
      _WriteCommunityPageState();
}

class _WriteCommunityPageState
    extends State<WriteCommunityPage> {

  static const Color mainColor = Color(0xFF3B1220);
  static const Color backgroundColor = Color(0xFFFBF6F1);
  static const Color goldColor = Color(0xFFD0A75A);

  final titleController = TextEditingController();
  final contentController = TextEditingController();

  // 게시글 등록 기능
  void submitPost() {
    if (titleController.text.trim().isEmpty ||
        contentController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('제목과 내용을 입력해주세요.'),
        ),
      );
      return;
    }

    Navigator.pop(context, {
      'nickname': '나예진',
      'time': '방금 전',
      'title': titleController.text.trim(),
      'content': contentController.text.trim(),
    });
  }

  @override
  void dispose() {
    titleController.dispose();
    contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      // 상단바
      appBar: AppBar(
        backgroundColor: backgroundColor,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,

        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: mainColor,
            size: 20,
          ),
        ),

        title: const Text(
          '게시글 작성',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: mainColor,
          ),
        ),

        actions: [
          TextButton(
            onPressed: submitPost,
            child: const Text(
              '등록',
              style: TextStyle(
                color: goldColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 10),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // 작성자 프로필
            const Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: Color(0xFFE5DDDA),
                  child: Icon(
                    Icons.person,
                    color: Color(0xFF8A7772),
                    size: 26,
                  ),
                ),

                SizedBox(width: 12),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '나예진',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: mainColor,
                      ),
                    ),

                    SizedBox(height: 5),

                    Text(
                      '클래식의 순간을 공유해 보세요.',
                      style: TextStyle(
                        fontSize: 11,
                        color: Color(0xFFAA9999),
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 24),
            const Divider(color: Color(0xFFE8DFD7)),
            const SizedBox(height: 20),

            // 제목 입력
            const Text(
              '제목',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: mainColor,
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: titleController,
              style: const TextStyle(
                fontSize: 14,
                color: mainColor,
              ),
              decoration: inputDecoration(
                '제목을 입력해주세요.',
              ),
            ),

            const SizedBox(height: 24),

            // 게시글 내용 입력
            const Text(
              '내용',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: mainColor,
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: contentController,
              maxLines: 9,
              maxLength: 500,
              style: const TextStyle(
                fontSize: 13,
                color: mainColor,
                height: 1.7,
              ),
              decoration: inputDecoration(
                '공연 감상이나 클래식에 대한 이야기를\n'
                '자유롭게 작성해주세요.',
              ),
            ),

            const SizedBox(height: 20),

            // 사진 첨부
            const Text(
              '사진 첨부',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: mainColor,
              ),
            ),

            const SizedBox(height: 10),

            // 사진 추가 버튼
            Container(
              width: 85,
              height: 85,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: const Color(0xFFE7DDD5),
                ),
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.add_a_photo_outlined,
                    color: goldColor,
                    size: 26,
                  ),

                  SizedBox(height: 7),

                  Text(
                    '사진 추가',
                    style: TextStyle(
                      fontSize: 10,
                      color: Color(0xFFAA9999),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 36),

            // 게시글 등록 버튼
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: submitPost,
                style: ElevatedButton.styleFrom(
                  backgroundColor: mainColor,
                  foregroundColor: goldColor,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  '게시글 등록하기',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // 공통 입력창 디자인
  InputDecoration inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        fontSize: 12,
        color: Color(0xFFBBAAAA),
      ),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.all(16),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: Color(0xFFE7DDD5),
        ),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: goldColor,
          width: 1.5,
        ),
      ),
    );
  }
}