import 'package:flutter/material.dart';

class CommunityDetailPage extends StatefulWidget {
  final String nickname;
  final String time;
  final String title;
  final String content;
  final String? imagePath;

  // 좋아요 및 댓글 연동
  final bool initialIsLiked;
  final List<String> initialComments;
  final ValueChanged<bool>? onLikeChanged;
  final ValueChanged<List<String>>? onCommentsChanged;

  const CommunityDetailPage({
    super.key,
    required this.nickname,
    required this.time,
    required this.title,
    required this.content,
    this.imagePath,
    this.initialIsLiked = false,
    this.initialComments = const [],
    this.onLikeChanged,
    this.onCommentsChanged,
  });

  @override
  State<CommunityDetailPage> createState() =>
      _CommunityDetailPageState();
}

class _CommunityDetailPageState
    extends State<CommunityDetailPage> {

  static const Color mainColor = Color(0xFF3B1220);
  static const Color backgroundColor = Color(0xFFFBF6F1);
  static const Color goldColor = Color(0xFFD0A75A);

  // 좋아요 상태
  bool isLiked = false;
  int likeCount = 0;

  // 임시 댓글 목록
  final List<String> comments = [];

  final TextEditingController commentController =
        TextEditingController();

  @override
  void initState() {
    super.initState();

    isLiked = widget.initialIsLiked;
    likeCount = isLiked ? 1 : 0;

    comments.addAll(widget.initialComments);
  }

  @override
  void dispose() {
    commentController.dispose();
    super.dispose();
  }

  // 좋아요 버튼
  void toggleLike() {
    setState(() {
      isLiked = !isLiked;
      likeCount = isLiked ? 1 : 0;
    });

    widget.onLikeChanged?.call(isLiked);
  }

  // 댓글 등록
  void addComment() {
    final comment = commentController.text.trim();

    if (comment.isEmpty) {
      return;
    }

    setState(() {
      comments.add(comment);
      commentController.clear();
    });

    widget.onCommentsChanged?.call(
      List<String>.from(comments),
    );

    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      appBar: AppBar(
        backgroundColor: backgroundColor,
        foregroundColor: mainColor,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          '게시글 상세',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Column(
        children: [

          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [

                // 게시글 본문
                postSection(),

                const SizedBox(height: 24),

                Text(
                  '댓글 ${comments.length}개',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: mainColor,
                  ),
                ),

                const SizedBox(height: 14),

                // 댓글이 없을 때
                if (comments.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: 30,
                    ),
                    child: Center(
                      child: Column(
                        children: [
                          Icon(
                            Icons.chat_bubble_outline,
                            size: 36,
                            color: goldColor,
                          ),
                          SizedBox(height: 12),
                          Text(
                            '아직 작성된 댓글이 없어요.',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            '첫 번째 댓글을 남겨보세요!',
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                // 작성된 댓글 목록
                ...comments.map(
                  (comment) => Padding(
                    padding: const EdgeInsets.only(
                      bottom: 12,
                    ),
                    child: commentCard(comment),
                  ),
                ),
              ],
            ),
          ),

          // 하단 댓글 입력창
          commentInput(),
        ],
      ),
    );
  }

  // 게시글 본문 영역
  Widget postSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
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
                radius: 20,
                backgroundColor: Color(0xFFE5DDDA),
                child: Icon(
                  Icons.person,
                  color: Color(0xFF8A7772),
                ),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.nickname,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: mainColor,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      widget.time,
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFF999999),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 22),

          // 게시글 제목
          Text(
            widget.title,
            style: const TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: mainColor,
            ),
          ),

          const SizedBox(height: 14),

          // 게시글 내용
          Text(
            widget.content,
            style: const TextStyle(
              fontSize: 14,
              height: 1.7,
              color: Color(0xFF777777),
            ),
          ),

          // 게시글 이미지
          if (widget.imagePath != null &&
              widget.imagePath!.isNotEmpty) ...[

            const SizedBox(height: 18),

            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                widget.imagePath!,
                width: double.infinity,
                fit: BoxFit.contain,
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

          const SizedBox(height: 18),

          const Divider(
            color: Color(0xFFF0E5DD),
          ),

          // 좋아요 및 댓글 수
          Row(
            children: [
              IconButton(
                onPressed: toggleLike,
                icon: Icon(
                  isLiked
                      ? Icons.favorite
                      : Icons.favorite_border,
                  color: isLiked
                      ? const Color(0xFFC14B65)
                      : goldColor,
                  size: 23,
                ),
              ),

              Text(
                '$likeCount',
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(width: 20),

              const Icon(
                Icons.chat_bubble_outline,
                color: goldColor,
                size: 21,
              ),

              const SizedBox(width: 8),

              Text(
                '${comments.length}',
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // 댓글 카드
  Widget commentCard(String comment) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const CircleAvatar(
            radius: 16,
            backgroundColor: Color(0xFFE5DDDA),
            child: Icon(
              Icons.person,
              size: 18,
              color: Color(0xFF8A7772),
            ),
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [

                const Text(
                  '나예진',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: mainColor,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  comment,
                  style: const TextStyle(
                    fontSize: 13,
                    height: 1.5,
                    color: Color(0xFF777777),
                  ),
                ),

                const SizedBox(height: 6),

                const Text(
                  '방금 전',
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 댓글 입력창
  Widget commentInput() {
    return Container(
      color: Colors.white,

      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 12,
          ),

          child: Row(
            children: [

              Expanded(
                child: TextField(
                  controller: commentController,
                  textInputAction: TextInputAction.send,
                  onSubmitted: (_) => addComment(),

                  decoration: InputDecoration(
                    hintText: '댓글을 입력해주세요.',
                    hintStyle: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                    filled: true,
                    fillColor: backgroundColor,
                    contentPadding:
                        const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    border: OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(25),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 10),

              ElevatedButton(
                onPressed: addComment,

                style: ElevatedButton.styleFrom(
                  backgroundColor: mainColor,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(25),
                  ),
                ),

                child: const Text(
                  '등록',
                  style: TextStyle(fontSize: 12),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}