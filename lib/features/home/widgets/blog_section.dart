import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/glass_card.dart';

class BlogSection extends StatelessWidget {
  const BlogSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(60),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // የላይኛው ክፍል፡ ርዕስ እና የሰርች (Search) ባር በ Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'LATEST NEWS',
                    style: TextStyle(
                      color: AppColors.primaryBlue,
                      letterSpacing: 1.5,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Our Blog',
                    style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
                  ),
                ],
              ),

              // በቀኝ በኩል የሚቀመጥ ውብ የሰርች ባር (Search Bar)
              Container(
                width: 300,
                decoration: BoxDecoration(
                  color: Colors.grey.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: const TextField(
                  decoration: InputDecoration(
                    hintText: 'Search articles...',
                    border: InputBorder.none,
                    icon: Icon(Icons.search, color: Colors.grey),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 40),

          // የመሃል ክፍል፡ 3 የብሎግ ካርዶች (Blog Cards)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildBlogCard(
                context,
                'Why Flutter is the Future of Mobile Development',
                'Discover how Flutter is transforming cross-platform app development in 2026.',
                'June 15, 2026',
              ),
              _buildBlogCard(
                context,
                '10 UI/UX Trends for Modern Applications',
                'Clean, glassmorphic, and minimal designs that users love today.',
                'June 10, 2026',
              ),
              _buildBlogCard(
                context,
                'Integrating Firebase Auth Safely',
                'A step-by-step security guide to secure your Flutter backend services.',
                'June 02, 2026',
              ),
            ],
          ),
        ],
      ),
    );
  }

  // የብሎግ ካርዶችን ለመስራት የሚያገለግል ረዳት ዊጄት
  Widget _buildBlogCard(BuildContext context, String title, String excerpt, String date) {
    return GlassCard(
      width: 360,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // የብሎግ ምስል መሳይ ግራጫ ቦክስ
          Container(
            height: 180,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(
              child: Icon(Icons.image_outlined, size: 40, color: AppColors.primaryBlue),
            ),
          ),
          const SizedBox(height: 15),

          // ቀን
          Text(
            date,
            style: const TextStyle(color: Colors.grey, fontSize: 12),
          ),
          const SizedBox(height: 10),

          // ርዕስ
          Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 10),

          // አጭር ማብራሪያ
          Text(
            excerpt,
            style: const TextStyle(color: Colors.grey, fontSize: 13, height: 1.4),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 15),

          // "Read More" ሊንክ በተን
          TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Read More ', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.primaryBlue)),
                Icon(Icons.arrow_forward_rounded, size: 16, color: AppColors.primaryBlue),
              ],
            ),
          )
        ],
      ),
    );
  }
}