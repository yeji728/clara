import 'package:flutter/material.dart';
import 'record.dart';
import 'homepage.dart';
import 'profile.dart';
import 'explore.dart';
import 'writeCommunity.dart';
import 'myCommunity.dart';
import 'communityDetail.dart';

class CommunityPage extends StatefulWidget {
  const CommunityPage({super.key});

  @override
  State<CommunityPage> createState() =>
      _CommunityPageState();
}

class _CommunityPageState extends State<CommunityPage> {

  final List<Map<String, String>> posts = [];
  final Map<String, bool> likedPosts = {};
  final Map<String, List<String>> postComments = {};

  @override
  Widget build(BuildContext context) {
    const Color mainColor = Color(0xFF3B1220);
    const Color backgroundColor = Color(0xFFFBF6F1);
    const Color goldColor = Color(0xFFD0A75A);

    return Scaffold(
      backgroundColor: backgroundColor,

      // 상단 제목
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const Text(
          '커뮤니티',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MyCommunityPage(
                    posts: posts,
                  ),
                ),
              );
            },
            child: const Text(
              '내 글 보기',
              style: TextStyle(
                fontSize: 12,
                color: Color(0xFF777777),
              ),
            ),
          ),
          const SizedBox(width: 12),
        ],
      ),

      body: ListView(
        padding: const EdgeInsets.symmetric(
          horizontal: 24,
          vertical: 12,
        ),
        children: [
          // 새로 작성한 게시글
          ...posts.map((post) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: communityCard(
                context: context,
                nickname: post['nickname'] ?? '',
                time: post['time'] ?? '',
                title: post['title'] ?? '',
                content: post['content'] ?? '',
                mainColor: mainColor,
                goldColor: goldColor,
              ),
            );
          }),
          // 첫 번째 게시글
          communityCard(
            context: context,
            nickname: '나예진',
            time: '5분 전',
            title: '슈만 곡 연습!',
            content: '카니발 연습 시작했어요!',
            imagePath: 'images/c1.jpg',
            mainColor: mainColor,
            goldColor: goldColor,
          ),

          const SizedBox(height: 14),

          // 두 번째 게시글
          communityCard(
            context: context,
            nickname: '홍길동',
            time: '10분 전',
            title: '오늘의 클래식 추천',
            content: 'Scriabin Piano Fantasy in b minor, Op.28',
            mainColor: mainColor,
            goldColor: goldColor,
          ),
        ],
      ),

      // 글쓰기 버튼
      floatingActionButton: FloatingActionButton(
          onPressed: () async {
            final result = await Navigator.push<Map<String, String>>(
              context,
              MaterialPageRoute(
                builder: (context) => const WriteCommunityPage(),
              ),
            );

            if (result != null && mounted) {
              setState(() {
                posts.insert(0, result);
              });
            }
          },
        backgroundColor: goldColor,
        foregroundColor: mainColor,
        shape: const CircleBorder(),
        child: const Icon(Icons.add),
      ),

      // 하단 내비게이션
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 3,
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
          if (index == 0) {
            // 탐색 페이지
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const ExplorePage(),
              ),
            );
          } else if (index == 1) {
            // 기록 페이지
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const RecordPage(),
              ),
            );
          } else if (index == 2) {
            // 홈 페이지
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const HomePage(),
              ),
            );
          } else if (index == 4) {
            // 프로필 페이지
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

  // 커뮤니티 게시글 카드
  Widget communityCard({
    required BuildContext context,
    required String nickname,
    required String time,
    required String title,
    required String content,
    String? imagePath,
    required Color mainColor,
    required Color goldColor,
  }) {
    final postKey = '$nickname|$time|$title|$content';
    final isLiked = likedPosts[postKey] ?? false;
    final comments = postComments[postKey] ?? [];

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CommunityDetailPage(
              nickname: nickname,
              time: time,
              title: title,
              content: content,
              imagePath: imagePath,

              // 기존 좋아요 및 댓글 불러오기
              initialIsLiked: isLiked,
              initialComments: comments,

              // 좋아요 변경 시 메인 화면 반영
              onLikeChanged: (value) {
                if (!mounted) return;

                setState(() {
                  likedPosts[postKey] = value;
                });
              },

              // 댓글 변경 시 메인 화면 반영
              onCommentsChanged: (value) {
                if (!mounted) return;

                setState(() {
                  postComments[postKey] = value;
                });
              },
            ),
          ),
        );
      },
  child: Container(
    width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 작성자 정보
          Row(
            children: [
              const CircleAvatar(
                radius: 16,
                backgroundColor: Color(0xFFE5DDDA),
                child: Icon(
                  Icons.person,
                  color: Color(0xFF8A7772),
                  size: 20,
                ),
              ),

              const SizedBox(width: 8),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    nickname,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: mainColor,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    time,
                    style: const TextStyle(
                      fontSize: 10,
                      color: Color(0xFF999999),
                    ),
                  ),
                ],
              ),

              const Spacer(),

              IconButton(
                onPressed: () {
                  // 추후 게시글 메뉴 연결
                },
                icon: const Icon(
                  Icons.more_horiz,
                  color: Color(0xFFD0A75A),
                  size: 20,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // 게시글 제목
          Text(
            title,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: mainColor,
            ),
          ),

          const SizedBox(height: 6),

          // 게시글 내용
          Text(
            content,
            style: const TextStyle(
              fontSize: 12,
              height: 1.6,
              color: Color(0xFF777777),
            ),
          ),

          // 게시글 이미지
          if (imagePath != null) ...[
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                imagePath,
                width: double.infinity,
                height: 180,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 180,
                    color: const Color(0xFFF1EAE5),
                    child: const Center(
                      child: Icon(
                        Icons.image_outlined,
                        size: 40,
                        color: Colors.grey,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],

          const SizedBox(height: 14),

          // 좋아요, 댓글, 공유
          Row(
            children: [
              // 좋아요 버튼
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  setState(() {
                    likedPosts[postKey] = !isLiked;
                  });
                },
                child: Row(
                  children: [
                    Icon(
                      isLiked
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: isLiked
                          ? const Color(0xFFC14B65)
                          : goldColor,
                      size: 18,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      isLiked ? '1' : '0',
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFF999999),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 15),

              // 댓글 아이콘
              Icon(
                Icons.chat_bubble_outline,
                color: goldColor,
                size: 17,
              ),

              const SizedBox(width: 5),

              Text(
                '${comments.length}',
                style: const TextStyle(
                  fontSize: 11,
                  color: Color(0xFF999999),
                ),
              ),

              const Spacer(),

              // 공유 아이콘
              Icon(
                Icons.share_outlined,
                color: goldColor,
                size: 18,
              ),
            ],
          ),
        ],
      ),
      ),
    );
  }
}