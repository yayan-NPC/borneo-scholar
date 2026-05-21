import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.primary2,
        borderRadius: BorderRadius.circular(13),
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: const Color(0xFFC9FF98),
                child: Text(
                  'N',
                  style: TextStyle(
                    fontSize: 26,
                    color: const Color(0xFF00606E),
                  ),
                ),
              ),

              SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hi, Nazriel',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 18,
                      ),
                    ),

                    Text(
                      'Sudah memikirkan apa yg ingin kamu\ncapai dimasa depan?',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),

              CircleAvatar(
                radius: 23,
                backgroundColor: Colors.white,
                child: Icon(
                  Icons.notifications_none_rounded,
                  color: Colors.black,
                  size: 30,
                ),
              ),
            ],
          ),

          SizedBox(height: 12),

          Container(
            height: 45,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(26),
            ),
            child: TextField(
              style: TextStyle(fontSize: 14),
              decoration: InputDecoration(
                hintText: 'search for info',
                hintStyle: TextStyle(fontSize: 13),
                border: InputBorder.none,
                prefixIcon: Icon(
                  Icons.search,
                  color: Colors.black,
                  size: 28,
                ),
                contentPadding: EdgeInsets.only(top: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ScholarshipBanner extends StatefulWidget {
  const ScholarshipBanner({super.key});

  @override
  State<ScholarshipBanner> createState() => _ScholarshipBannerState();
}

class _ScholarshipBannerState extends State<ScholarshipBanner> {
  late final PageController controller;

  final banners = const [
    'assets/images/banner_1.jpeg',
    'assets/images/banner_2.jpeg',
    'assets/images/banner_3.jpeg',
  ];

  int currentPage = 1000;

  @override
  void initState() {
    super.initState();

    controller = PageController(initialPage: currentPage);

    autoSlide();
  }

  void autoSlide() async {
    while (mounted) {
      await Future.delayed(const Duration(seconds: 3));

      if (!mounted) return;

      currentPage++;

      controller.animateToPage(
        currentPage,
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 128,
      width: double.infinity,
      child: PageView.builder(
        controller: controller,
        onPageChanged: (index) {
          currentPage = index;
        },
        itemBuilder: (context, index) {
          final banner = banners[index % banners.length];

          return ClipRRect(
            borderRadius: BorderRadius.circular(13),
            child: Image.asset(
              banner,
              width: double.infinity,
              height: 128,
              fit: BoxFit.cover,
              alignment: Alignment.center,
            ),
          );
        },
      ),
    );
  }
}

class NewsCard extends StatelessWidget {
  final String title;
  final String desc;

  const NewsCard({
    super.key,
    required this.title,
    required this.desc,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 108,
      margin: EdgeInsets.only(bottom: 18),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.22),
            blurRadius: 7,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 76,
            height: 86,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              gradient: const LinearGradient(
                colors: [
                  Color(0xFFFFF3A8),
                  Color(0xFFFFB25A),
                ],
              ),
            ),
            child: Icon(
              Icons.campaign_rounded,
              size: 44,
              color: AppColors.primary,
            ),
          ),

          SizedBox(width: 12),

          Expanded(
            child: Padding(
              padding: EdgeInsets.only(top: 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                      decoration: TextDecoration.underline,
                    ),
                  ),

                  SizedBox(height: 4),

                  Text(
                    desc,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 10,
                      height: 1.2,
                    ),
                  ),
                ],
              ),
            ),
          ),

          Align(
            alignment: Alignment.bottomRight,
            child: Icon(
              Icons.bookmark_rounded,
              color: AppColors.yellow,
              size: 22,
            ),
          ),
        ],
      ),
    );
  }
}