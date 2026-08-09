import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/constants/app_colors.dart';
import 'review_dialog.dart';

class WhyChooseMeSection extends StatelessWidget {
  final bool isLoggedIn;
  final VoidCallback onAuthRequired;

  const WhyChooseMeSection({
    super.key,
    required this.isLoggedIn,
    required this.onAuthRequired,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 900;

    // Premium English Advantages Configuration
    final advantages = [
      {
        'icon': Icons.flash_on_rounded,
        'title': 'Rapid Deployment',
        'desc': 'We follow agile development sprints to deliver functional cross-platform applications swiftly without wasting a single business day.'
      },
      {
        'icon': Icons.high_quality_rounded,
        'title': 'Enterprise Quality',
        'desc': 'Meticulous clean code patterns, optimized repository models, and rigid architecture ensuring flawless application scalability.'
      },
      {
        'icon': Icons.auto_awesome_rounded,
        'title': 'Modern UX Paradigm',
        'desc': 'Interactive animations, fluid gestures, and minimalist interface designs mirroring elite global software products.'
      },
      {
        'icon': Icons.support_agent_rounded,
        'title': 'LTS Post-Launch Support',
        'desc': 'Continuous software lifecycle tracking, direct cloud infrastructure monitoring, and essential OS compatibility upgrades.'
      },
    ];

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: 100,
      ),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05),
            width: 1,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '04 // WHY CHOOSE ME & REVIEWS',
            style: TextStyle(
              color: AppColors.primaryBlue,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Built for Performance.\nTrusted by Visionaries.',
            style: TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.w800,
              color: isDark ? Colors.white : AppColors.textPrimaryLight,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 50),

          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: advantages.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: isMobile ? 1 : 2,
              crossAxisSpacing: 30,
              mainAxisSpacing: 30,
              mainAxisExtent: 160,
            ),
            itemBuilder: (context, index) {
              final item = advantages[index];
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.primaryBlue.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(item['icon'] as IconData, color: AppColors.primaryBlue, size: 24),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item['title'] as String,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.white : AppColors.textPrimaryLight,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          item['desc'] as String,
                          style: TextStyle(
                            fontSize: 14,
                            color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              );
            },
          ),

          const SizedBox(height: 80),
          Divider(color: isDark ? Colors.white.withOpacity(0.1) : Colors.black.withOpacity(0.1)),
          const SizedBox(height: 60),

          // Title and "Write a Review" button row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'What Clients Say',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : AppColors.textPrimaryLight,
                ),
              ),
              ElevatedButton.icon(
                onPressed: () {
                  if (isLoggedIn) {
                    showDialog(
                      context: context,
                      builder: (context) => const ReviewDialog(),
                    );
                  } else {
                    onAuthRequired();
                  }
                },
                icon: const Icon(Icons.rate_review_outlined, size: 16),
                label: const Text('Write a Review'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryBlue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 35),

          // Real-time Reviews StreamBuilder
          StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('reviews')
                .orderBy('createdAt', descending: true)
                .snapshots(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.all(20.0),
                    child: CircularProgressIndicator(color: AppColors.primaryBlue),
                  ),
                );
              }

              if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: Text(
                    'No reviews yet. Be the first to write a review!',
                    style: TextStyle(
                      color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                );
              }

              final docs = snapshot.data!.docs;

              if (isMobile) {
                return Column(
                  children: docs.map((doc) => _buildReviewCard(doc.data() as Map<String, dynamic>, isDark)).toList(),
                );
              } else {
                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: docs.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 20,
                    mainAxisSpacing: 20,
                    mainAxisExtent: 240,
                  ),
                  itemBuilder: (context, index) {
                    final data = docs[index].data() as Map<String, dynamic>;
                    return _buildReviewCard(data, isDark);
                  },
                );
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildReviewCard(Map<String, dynamic> review, bool isDark) {
    final int rating = review['rating'] ?? 5;

    return Container(
      padding: const EdgeInsets.all(35),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.01) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.04),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: List.generate(rating, (index) => const Icon(Icons.star_rounded, color: Colors.amber, size: 18)),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: SingleChildScrollView(
              child: Text(
                '"${review['comment'] ?? ''}"',
                style: TextStyle(
                  fontSize: 15,
                  fontStyle: FontStyle.italic,
                  color: isDark ? Colors.grey.shade300 : AppColors.textSecondaryLight,
                  height: 1.6,
                ),
              ),
            ),
          ),
          const SizedBox(height: 15),
          Text(
            review['client'] ?? 'Anonymous User',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: isDark ? Colors.white : AppColors.textPrimaryLight),
          ),
          const SizedBox(height: 4),
          Text(
            review['role'] ?? 'Verified User',
            style: const TextStyle(fontSize: 13, color: AppColors.primaryBlue, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}