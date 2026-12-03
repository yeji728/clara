import 'package:flutter/material.dart';

class ConcertDetailPage extends StatefulWidget {
  final String title;
  final String image;
  final String location;
  final String price;
  final String date;
  final String artist;
  final String duration;
  final String intermission;
  final String description;
  final String address;
  final String program1;
  final String program2;
  final String tags;
  final String mapImage;

  const ConcertDetailPage({
    super.key,
    required this.title,
    required this.image,
    required this.location,
    required this.price,
    this.date = '공연 일시 확인',
    this.artist = '출연진 확인 필요',
    this.duration = '공연 시간 확인 필요',
    this.intermission = '확인 필요',
    this.description = '공연 소개 준비 중',
    this.address = '주소 확인 필요',
    this.program1 = '',
    this.program2 = '',
    this.tags = '',
    this.mapImage = '',
  });

  @override
  State<ConcertDetailPage> createState() =>
      _ConcertDetailPageState();
}

class _ConcertDetailPageState
    extends State<ConcertDetailPage> {

  static const Color mainColor = Color(0xFF4A0F12);
  static const Color backgroundColor = Color(0xFFFBF6F1);
  static const Color goldColor = Color(0xFFD0A75A);

  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // 상단 공연 포스터 및 기본 정보
            Stack(
              children: [

                // 공연 포스터
                SizedBox(
                  width: double.infinity,
                  height: 390,
                  child: Image.asset(
                    widget.image,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: const Color(0xFFB88E94),
                        child: const Center(
                          child: Icon(
                            Icons.music_note,
                            color: Colors.white,
                            size: 60,
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // 포스터 하단 그라데이션
                Container(
                  height: 390,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Color(0x004A0F12),
                        Color(0xFF4A0F12),
                      ],
                      stops: [0.0, 0.5, 1.0],
                    ),
                  ),
                ),

                // 상단 버튼
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      children: [
                        circleButton(
                          Icons.arrow_back_ios_new,
                          () {
                            Navigator.pop(context);
                          },
                        ),

                        const Spacer(),

                        // 좋아요 버튼
                      circleButton(
                        isFavorite
                            ? Icons.favorite
                            : Icons.favorite_border,
                        () {
                          setState(() {
                            isFavorite = !isFavorite;
                          });

                          ScaffoldMessenger.of(context).hideCurrentSnackBar();

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                isFavorite
                                    ? '관심 공연으로 등록되었습니다.'
                                    : '관심 공연이 해제되었습니다.',
                              ),
                              backgroundColor: mainColor,
                              behavior: SnackBarBehavior.floating,
                              duration: const Duration(seconds: 2),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          );
                        },
                      ),

                        const SizedBox(width: 10),

                        // 공유 버튼
                        circleButton(
                          Icons.share_outlined,
                          () {
                            // 추후 공유 기능 연결
                          },
                        ),
                      ],
                    ),
                  ),
                ),

                // 공연 기본 정보 카드
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    24, 270, 24, 0,
                  ),
                  child: concertInfoCard(),
                ),
              ],
            ),

            const SizedBox(height: 18),

            // AI 프로그램 설명
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
              ),
              child: aiDescriptionCard(),
            ),

            const SizedBox(height: 28),

            // 프로그램 순서
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                '프로그램 순서',
                style: TextStyle(
                  fontFamily: 'RIDIBatang',
                  fontSize: 21,
                  color: mainColor,
                ),
              ),
            ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
              ),
              child: Column(
                children: [
                  if (widget.program1.isNotEmpty)
                    programItem('1부', widget.program1, '', true),
                  if (widget.program2.isNotEmpty)
                    programItem('2부', widget.program2, '', widget.program1.isEmpty),
                  if (widget.program1.isEmpty && widget.program2.isEmpty)
                    const Text('공식 프로그램 확인 필요'),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // 공연장 위치
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                '위치',
                style: TextStyle(
                  fontFamily: 'RIDIBatang',
                  fontSize: 21,
                  color: mainColor,
                ),
              ),
            ),

            const SizedBox(height: 18),

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
              ),
              child: locationCard(),
            ),

            const SizedBox(height: 50),
          ],
        ),
      ),

      // 하단 가격 및 예매 버튼
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 16,
          ),
          decoration: const BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Color(0x08000000),
                blurRadius: 10,
                offset: Offset(0, -3),
              ),
            ],
          ),

          child: Row(
            children: [

              // 티켓 가격
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '티켓 가격',
                      style: TextStyle(
                        fontSize: 11,
                        color: Color(0xFFB48F94),
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      widget.price,
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        color: mainColor,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 12),

              // 예매하기 버튼
              Expanded(
                child: SizedBox(
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () {
                      // 추후 예매 사이트 연결
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: mainColor,
                      foregroundColor: goldColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(13),
                      ),
                    ),
                    child: const Text(
                      '예매하러 가기',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 상단 원형 버튼
  Widget circleButton(
    IconData icon,
    VoidCallback onTap,
  ) {
    return Material(
      color: const Color(0x66FFFFFF),
      shape: const CircleBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: 40,
          height: 40,
          child: Icon(
            icon,
            color: icon == Icons.favorite
                ? const Color(0xFFC14B65)
                : mainColor,
            size: 19,
          ),
        ),
      ),
    );
  }

  // 공연 기본 정보 카드
  Widget concertInfoCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        boxShadow: const [
          BoxShadow(
            color: Color(0x22000000),
            blurRadius: 12,
            offset: Offset(0, 7),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const Text(
            'CLASSIC CONCERT',
            style: TextStyle(
              fontSize: 9,
              color: goldColor,
              letterSpacing: 2,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          // 공연명
          Text(
            widget.title,
            style: const TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: mainColor,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            widget.artist,
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFFB48F94),
            ),
          ),

          const SizedBox(height: 20),

          const Divider(
            color: Color(0xFFF1E8E0),
          ),

          const SizedBox(height: 15),

          // 기간 및 공연 시간
          Row(
            children: [
              Expanded(
                child: infoItem(
                  Icons.calendar_month,
                  '기간',
                  widget.date,
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: infoItem(
                  Icons.access_time_filled,
                  '시간',
                  widget.duration,
                ),
              ),
            ],
          ),

          const SizedBox(height: 22),

          // 장소 및 인터미션
          Row(
            children: [
              Expanded(
                child: infoItem(
                  Icons.location_on,
                  '장소',
                  widget.location,
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: infoItem(
                  Icons.hourglass_bottom,
                  '인터미션',
                  widget.intermission,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // 공연 정보 아이콘 및 텍스트
  Widget infoItem(
    IconData icon,
    String label,
    String value,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Container(
          width: 35,
          height: 35,
          decoration: BoxDecoration(
            color: const Color(0xFFF9F5ED),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            icon,
            color: goldColor,
            size: 17,
          ),
        ),

        const SizedBox(width: 9),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 10,
                  color: Color(0xFFB48F94),
                ),
              ),

              const SizedBox(height: 4),

              Text(
                value,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: mainColor,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // AI 프로그램 설명 카드
  Widget aiDescriptionCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF4A0F12),
            Color(0xFF581D19),
          ],
        ),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const Row(
            children: [
              Icon(
                Icons.auto_awesome,
                color: goldColor,
                size: 18,
              ),

              SizedBox(width: 9),

              Text(
                'AI 프로그램 설명',
                style: TextStyle(
                  fontFamily: 'RIDIBatang',
                  fontSize: 18,
                  color: Colors.white,
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          Text(
            widget.description,
            style: const TextStyle(
              fontSize: 13,
              height: 1.9,
              color: Color(0xFFE4CDCD),
            ),
          ),

          const SizedBox(height: 20),

          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ...widget.tags.split('|').where((tag) => tag.trim().isNotEmpty).map((tag) => keywordTag(tag.trim())),
            ],
          ),
        ],
      ),
    );
  }

  // AI 설명 키워드
  Widget keywordTag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: const Color(0x22FFFFFF),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0x33FFFFFF),
        ),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 10,
          color: Colors.white,
        ),
      ),
    );
  }

  // 프로그램 순서 타임라인
  Widget programItem(
    String order,
    String title,
    String description,
    bool isFirst,
  ) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // 타임라인 선과 원
          SizedBox(
            width: 18,
            child: Column(
              children: [
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isFirst
                        ? goldColor
                        : const Color(0xFFECE1CD),
                  ),
                ),

                Expanded(
                  child: Container(
                    width: 1,
                    color: const Color(0xFFECE1CD),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 26),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    order,
                    style: const TextStyle(
                      fontSize: 16,
                      color: mainColor,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 12,
                      color: goldColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    description,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFFB48F94),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 공연장 위치 카드
  Widget locationCard() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color(0x08000000),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),

      clipBehavior: Clip.antiAlias,

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // 지도 이미지
          if (widget.mapImage.isNotEmpty)
          Image.asset(
            widget.mapImage,
            width: double.infinity,
            height: 150,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                width: double.infinity,
                height: 150,
                color: const Color(0xFFECE6D3),
                child: const Center(
                  child: Icon(
                    Icons.location_on,
                    color: mainColor,
                    size: 48,
                  ),
                ),
              );
            },
          ),

          if (widget.mapImage.isEmpty)
            Container(
              width: double.infinity,
              height: 150,
              color: const Color(0xFFECE6D3),
              child: const Center(child: Icon(Icons.location_on, color: mainColor, size: 48)),
            ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  widget.location,
                  style: const TextStyle(
                    fontSize: 16,
                    color: mainColor,
                  ),
                ),

                const SizedBox(height: 7),

                Text(
                  widget.address,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFFB48F94),
                  ),
                ),

                const SizedBox(height: 14),

                GestureDetector(
                  onTap: () {},
                  child: const Text(
                    '크게보기 →',
                    style: TextStyle(
                      fontSize: 12,
                      color: goldColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}