import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../utils/app_colors.dart';
import '../widgets/home_widgets.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selected = 'All';

  final regions = [
    'All',
    'Kalsel',
    'Kaltim',
    'Kalteng',
    'Kalbar',
    'Kaltara',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF72C386),
              Color(0xFFA8DDB4),
              Color(0xFFEFFFF6),
            ],
            stops: [0.0, 0.45, 1.0],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 18, 16, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const HomeHeader(),
                const SizedBox(height: 20),
                const ScholarshipBanner(),
                const SizedBox(height: 20),

                SizedBox(
                  height: 42,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: regions.length,
                    itemBuilder: (context, index) {
                      final r = regions[index];
                      final active = selected == r;

                      return Padding(
                        padding: const EdgeInsets.only(right: 27),
                        child: GestureDetector(
                          onTap: () {
                            setState(() => selected = r);
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 22),
                            height: 38,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: active
                              ? AppColors.primary.withOpacity(0.9)
                              : AppColors.primary2.withOpacity(0.75),
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: active
                                  ? [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(.18),
                                        blurRadius: 8,
                                        offset: const Offset(0, 4),
                                      ),
                                    ]
                                  : [],
                            ),
                            child: Text(
                              r,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 20),
                const Text(
                  'New',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 12),

                StreamBuilder<QuerySnapshot>(
                  stream: FirebaseFirestore.instance
                      .collection('beasiswa')
                      .snapshots(),
                  builder: (context, snapshot) {
                    final fallback = [
                      {
                        'title': 'Universitas Lambung Mangkurat',
                        'desc':
                            'Beasiswa diberikan kepada mahasiswa aktif S1 dengan ketentuan semester yang menyesuaikan jenis beasiswa.',
                        'region': 'Kalsel',
                      },
                      {
                        'title': 'Universitas Muhammadiyah',
                        'desc':
                            'Universitas ini menyediakan beberapa jenis beasiswa, seperti KIP Kuliah dan beasiswa prestasi.',
                        'region': 'Kaltim',
                      },
                    ];

                    final data = snapshot.hasData
                        ? snapshot.data!.docs.map((e) {
                            final m = e.data() as Map<String, dynamic>;
                            return {
                              'title': '${m['title'] ?? 'Judul Beasiswa'}',
                              'desc': '${m['desc'] ?? 'Deskripsi beasiswa'}',
                              'region': '${m['region'] ?? 'All'}',
                            };
                          }).toList()
                        : fallback;

                    final filtered = selected == 'All'
                        ? data
                        : data.where((e) => e['region'] == selected).toList();

                    if (filtered.isEmpty) {
                      return const Padding(
                        padding: EdgeInsets.only(top: 40),
                        child: Center(
                          child: Text(
                            'Belum ada beasiswa di daerah ini',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.black54,
                            ),
                          ),
                        ),
                      );
                    }

                    return Column(
                      children: filtered.map((e) {
                        return NewsCard(
                          title: e['title']!,
                          desc: e['desc']!,
                        );
                      }).toList(),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}