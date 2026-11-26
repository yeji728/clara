import 'package:flutter/material.dart';

class MyCommunityPage extends StatelessWidget {
  final List<Map<String, String>> posts;

  const MyCommunityPage({
    super.key,
    required this.posts,
  });

  static const Color mainColor = Color(0xFF3B1220);
  static const Color backgroundColor = Color(0xFFFBF6F1);
  static const Color goldColor = Color(0xFFD0A75A);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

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
          '내가 작성한 글',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: mainColor,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.fromLTRB(
          24, 20, 24, 0,
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              '나의 이야기',
              style: TextStyle(
                fontFamily: 'RIDIBatang',
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: mainColor,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              '클래식과 함께한 순간들을 확인해 보세요.',
              style: TextStyle(
                fontSize: 12,
                color: Color(0xFF9C8386),
              ),
            ),

            const SizedBox(height: 30),

            // 전체 게시글 개수
            Row(
              children: [
                Text(
                  '전체 게시글 ${posts.length}개',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: mainColor,
                  ),
                ),

                const Spacer(),

                const Text(
                  '최신순',
                  style: TextStyle(
                    fontSize: 12,
                    color: Color(0xFF9C8386),
                  ),
                ),

                const SizedBox(width: 4),

                const Icon(
                  Icons.keyboard_arrow_down,
                  size: 16,
                  color: Color(0xFF9C8386),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // 게시글이 있는 경우와 없는 경우
            Expanded(
              child: posts.isEmpty
                  ? emptyPage(context)
                  : ListView.builder(
                      itemCount: posts.length,
                      itemBuilder: (context, index) {
                        return postCard(posts[index]);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  // 게시글 카드
  Widget postCard(Map<String, String> post) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color(0x08000000),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Row(
            children: [
              Text(
                post['time'] ?? '방금 전',
                style: const TextStyle(
                  fontSize: 11,
                  color: Color(0xFF9C8386),
                ),
              ),

              const Spacer(),

              const Icon(
                Icons.more_horiz,
                color: mainColor,
                size: 22,
              ),
            ],
          ),

          const SizedBox(height: 14),

          Text(
            post['title'] ?? '',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: mainColor,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            post['content'] ?? '',
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 13,
              height: 1.6,
              color: Color(0xFF887777),
            ),
          ),

          const SizedBox(height: 14),
          const Divider(color: Color(0xFFF0E8E1)),
          const SizedBox(height: 8),

          const Row(
            children: [
              Icon(
                Icons.favorite_border,
                size: 18,
                color: goldColor,
              ),

              SizedBox(width: 5),

              Text(
                '0',
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFF9C8386),
                ),
              ),

              SizedBox(width: 16),

              Icon(
                Icons.chat_bubble_outline,
                size: 17,
                color: goldColor,
              ),

              SizedBox(width: 5),

              Text(
                '0',
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFF9C8386),
                ),
              ),

              Spacer(),

              Text(
                '상세보기 ›',
                style: TextStyle(
                  fontSize: 11,
                  color: goldColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // 작성한 게시글이 없는 경우
  Widget emptyPage(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Container(
            width: 90,
            height: 90,
            decoration: const BoxDecoration(
              color: Color(0xFFF2E9DA),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.edit_note,
              size: 45,
              color: goldColor,
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            '아직 작성한 글이 없어요',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: mainColor,
            ),
          ),

          const SizedBox(height: 12),

          const Text(
            '클래식에 대한 나만의 이야기를\n'
            '커뮤니티에 공유해 보세요.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              height: 1.7,
              color: Color(0xFF9C8386),
            ),
          ),

          const SizedBox(height: 26),

          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: mainColor,
              foregroundColor: goldColor,
              elevation: 0,
              padding: const EdgeInsets.symmetric(
                horizontal: 30,
                vertical: 14,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('커뮤니티 돌아가기'),
          ),
        ],
      ),
    );
  }
}