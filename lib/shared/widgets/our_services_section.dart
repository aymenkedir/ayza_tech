import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/glass_card.dart';

class OurServicesSection extends StatelessWidget {
  const OurServicesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(60),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // የላይኛው ክፍል፡ ፅሁፍ እና የላፕቶፕ Mockup ማሳያ
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // የግራ ክፍል - ፅሁፎች
              Expanded(
                flex: 1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.widgets_outlined, color: AppColors.primaryBlue),
                    const SizedBox(height: 10),
                    const Text('WHAT WE OFFER', style: TextStyle(color: AppColors.primaryBlue, letterSpacing: 1.5)),
                    const SizedBox(height: 10),
                    const Text('Our Services', style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 15),
                    const Text(
                      'We provide end-to-end solutions to help your business\nsucceed in the digital world.',
                      style: TextStyle(color: Colors.grey, fontSize: 16, height: 1.5),
                    ),
                  ],
                ),
              ),
              // የቀኝ ክፍል - የላፕቶፕ Mockup
              Expanded(
                flex: 1,
                child: Center(
                  child: Container(
                    width: 320,
                    height: 180,
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.black26, width: 6),
                    ),
                    child: const Center(child: Icon(Icons.laptop, size: 50, color: AppColors.primaryBlue)),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 50),

          // የመሃል ክፍል፡ የServices ካርዶች
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildServiceCard(Icons.phone_android, 'Mobile App Development', 'We build high-quality cross-platform\nmobile apps using Flutter.'),
              _buildServiceCard(Icons.language, 'Web Development', 'Modern, responsive and fast websites\nthat represent your brand.'),
              _buildServiceCard(Icons.brush, 'UI/UX Design', 'Beautiful and user-friendly designs\nthat provide great experiences.'),
            ],
          ),
          const SizedBox(height: 25),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildServiceCard(Icons.cloud_queue, 'Backend Development', 'Scalable and secure backend\nsolutions and APIs.'),
              _buildServiceCard(Icons.build_circle_outlined, 'App Maintenance', 'We provide ongoing support and\nmaintenance for your apps.'),
              _buildServiceCard(Icons.psychology_outlined, 'Consulting', 'Get expert advice to grow your idea\nand improve your product.'),
            ],
          ),

          const SizedBox(height: 60),

          // የበታችኛው ክፍል፡ የሰማያዊ ስታቲስቲክስ (Stats) ባር (const ተነስቶለታል)
          Container(
            padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 40),
            decoration: BoxDecoration(
              color: const Color(0xFF1E40AF),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem('20+', 'Projects Completed'),
                _buildStatItem('10+', 'Happy Clients'),
                _buildStatItem('5+', 'Years Experience'),
                _buildStatItem('99%', 'Client Satisfaction'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceCard(IconData icon, String title, String desc) {
    return GlassCard(
      width: 360,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: Colors.blue.shade50, borderRadius: BorderRadius.circular(8)),
            child: Icon(icon, color: AppColors.primaryBlue, size: 24),
          ),
          const SizedBox(height: 15),
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Text(desc, style: const TextStyle(color: Colors.grey, fontSize: 13, height: 1.4)),
        ],
      ),
    );
  }

  Widget _buildStatItem(String number, String label) {
    return Row(
      children: [
        Text(number, style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
        const SizedBox(width: 10),
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 14)),
      ],
    );
  }
}