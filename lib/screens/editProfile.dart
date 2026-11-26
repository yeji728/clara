import 'package:flutter/material.dart';

class EditProfilePage extends StatefulWidget {
  final String nickname;
  final String introduction;

  const EditProfilePage({
    super.key,
    required this.nickname,
    required this.introduction,
  });

  @override
  State<EditProfilePage> createState() =>
      _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {

  static const Color mainColor = Color(0xFF3B1220);
  static const Color backgroundColor = Color(0xFFFBF6F1);
  static const Color goldColor = Color(0xFFD0A75A);
  static const Color pinkColor = Color(0xFFF3E3E7);

  late TextEditingController nicknameController;
  late TextEditingController introductionController;

  // 기존 프로필 정보 가져오기
  @override
  void initState() {
    super.initState();

    nicknameController = TextEditingController(
      text: widget.nickname,
    );

    introductionController = TextEditingController(
      text: widget.introduction,
    );
  }

  // 수정한 프로필 정보 저장
  void saveProfile() {
    if (nicknameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('닉네임을 입력해주세요.'),
        ),
      );
      return;
    }

    Navigator.pop(context, {
      'nickname': nicknameController.text.trim(),
      'introduction': introductionController.text.trim(),
    });
  }

  @override
  void dispose() {
    nicknameController.dispose();
    introductionController.dispose();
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
          '프로필 수정',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: mainColor,
          ),
        ),

        actions: [
          TextButton(
            onPressed: saveProfile,
            child: const Text(
              '저장',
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

            // 프로필 사진
            Center(
              child: Column(
                children: [
                  Stack(
                    children: [

                      const CircleAvatar(
                        radius: 50,
                        backgroundColor: pinkColor,
                        child: Icon(
                          Icons.person,
                          size: 60,
                          color: mainColor,
                        ),
                      ),

                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: goldColor,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: backgroundColor,
                              width: 2,
                            ),
                          ),
                          child: const Icon(
                            Icons.camera_alt_outlined,
                            size: 17,
                            color: mainColor,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    '프로필 사진 변경',
                    style: TextStyle(
                      fontSize: 12,
                      color: Color(0xFF9C8386),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 36),

            // 닉네임
            const Text(
              '닉네임',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: mainColor,
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: nicknameController,
              maxLength: 15,
              style: const TextStyle(
                fontSize: 14,
                color: mainColor,
              ),
              decoration: inputDecoration(
                '닉네임을 입력해주세요.',
              ),
            ),

            const SizedBox(height: 20),

            // 자기소개
            const Text(
              '자기소개',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: mainColor,
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: introductionController,
              maxLength: 100,
              maxLines: 4,
              style: const TextStyle(
                fontSize: 14,
                height: 1.6,
                color: mainColor,
              ),
              decoration: inputDecoration(
                '자신을 소개해주세요.',
              ),
            ),

            const SizedBox(height: 16),

            // 안내 문구
            const Row(
              children: [
                Icon(
                  Icons.info_outline,
                  size: 16,
                  color: Color(0xFF9C8386),
                ),

                SizedBox(width: 7),

                Expanded(
                  child: Text(
                    '수정한 정보는 내 프로필에 반영됩니다.',
                    style: TextStyle(
                      fontSize: 11,
                      color: Color(0xFF9C8386),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 36),

            // 저장 버튼
            SizedBox(
              width: double.infinity,
              height: 50,

              child: ElevatedButton(
                onPressed: saveProfile,
                style: ElevatedButton.styleFrom(
                  backgroundColor: mainColor,
                  foregroundColor: goldColor,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),

                child: const Text(
                  '변경사항 저장하기',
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

  // 입력창 공통 디자인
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