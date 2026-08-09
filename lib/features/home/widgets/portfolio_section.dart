import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/constants/app_colors.dart';
import '../../../../shared/utils/responsive.dart'; // የፈጠርነው Responsive ፋይል

class PortfolioSection extends StatelessWidget {
  final bool isLoggedIn;
  final VoidCallback onAuthRequired;

  const PortfolioSection({
    super.key,
    required this.isLoggedIn,
    required this.onAuthRequired,
  });

  // Safe Url Opener for External Links
  Future<void> _launchURL(String urlString, BuildContext context) async {
    if (urlString.isEmpty) return;
    final Uri url = Uri.parse(urlString);
    try {
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
      } else {
        throw 'Could not launch $urlString';
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open the requested link. Please try again.')),
        );
      }
    }
  }

  // Helper to dynamically map string keys to Material Icons
  IconData _getIconData(String iconName) {
    switch (iconName) {
      case 'point_of_sale':
        return Icons.point_of_sale_rounded;
      case 'shopping_bag':
        return Icons.shopping_bag_rounded;
      case 'wallet':
        return Icons.account_balance_wallet_rounded;
      case 'chat':
        return Icons.chat_bubble_rounded;
      case 'shipping':
        return Icons.local_shipping_rounded;
      case 'fitness':
        return Icons.fitness_center_rounded;
      case 'calculate':
        return Icons.calculate_rounded;
      case 'school':
        return Icons.school_rounded;
      default:
        return Icons.phone_android_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isMobile = ResponsiveWidget.isMobile(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: 100,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '03 // PORTFOLIO',
            style: TextStyle(
              color: AppColors.primaryBlue,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Production-Ready Engineering.\nFeatured Applications.',
            style: TextStyle(
              fontSize: isMobile ? 28 : 42,
              fontWeight: FontWeight.w900,
              color: isDark ? Colors.white : AppColors.textPrimaryLight,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 60),

          // Real-time Stream from Firebase Firestore 'apps' collection
          StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('apps')
                .orderBy('createdAt', descending: true)
                .snapshots(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.all(40.0),
                    child: CircularProgressIndicator(color: AppColors.primaryBlue),
                  ),
                );
              }

              if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 40),
                    child: Text(
                      'No applications published yet. Add apps in Firestore under "apps" collection!',
                      style: TextStyle(
                          color: isDark ? Colors.grey : Colors.black54,
                          fontStyle: FontStyle.italic
                      ),
                    ),
                  ),
                );
              }

              final appsDocs = snapshot.data!.docs;

              return ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: appsDocs.length,
                separatorBuilder: (context, index) => const SizedBox(height: 100), // በየአፖቹ መሃል ሰፋ ያለ ቦታ
                itemBuilder: (context, index) {
                  final app = appsDocs[index].data() as Map<String, dynamic>;
                  final bool isReversed = index % 2 != 0; // ፎቶ እና ፅሁፉን ለማፈራረቅ

                  return _buildAppCard(
                    context: context,
                    app: app,
                    isDark: isDark,
                    isMobile: isMobile,
                    isReversed: isReversed,
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildAppCard({
    required BuildContext context,
    required Map<String, dynamic> app,
    required bool isDark,
    required bool isMobile,
    required bool isReversed,
  }) {
    final String iconName = app['icon'] ?? '';
    final String imageUrl = app['imageUrl'] ?? ''; // አዲስ: የፎቶ ሊንክ ከ Firestore
    final double rating = (app['rating'] ?? 5.0).toDouble(); // አዲስ: ሬቲንግ
    final int reviewCount = app['reviewCount'] ?? 0; // አዲስ: የሪቪው ብዛት

    // ፎቶ የሚያሳየው ክፍል (Image Section)
    Widget imageSection = Container(
      height: isMobile ? 300 : 450,
      width: double.infinity,
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.02) : Colors.grey.shade50,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05),
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: imageUrl.isNotEmpty
            ? Image.network(
          imageUrl,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => _buildFallbackIcon(iconName, isDark),
        )
            : _buildFallbackIcon(iconName, isDark),
      ),
    );

    // ፅሁፍ የሚያሳየው ክፍል (Text Section)
    Widget textSection = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Star Rating
        Row(
          children: [
            const Icon(Icons.star_rounded, color: Colors.amber, size: 24),
            const SizedBox(width: 5),
            Text(
              rating.toStringAsFixed(1),
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black),
            ),
            const SizedBox(width: 8),
            Text(
              '($reviewCount reviews)',
              style: TextStyle(color: isDark ? Colors.grey.shade500 : Colors.grey.shade600, fontSize: 14),
            ),
          ],
        ),
        const SizedBox(height: 20),

        Text(
          app['tags'] ?? 'Flutter • Firebase',
          style: const TextStyle(
            color: AppColors.primaryBlue,
            fontSize: 14,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.0,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          app['name'] ?? 'Untitled App',
          style: TextStyle(
            fontSize: isMobile ? 32 : 40,
            fontWeight: FontWeight.w800,
            color: isDark ? Colors.white : AppColors.textPrimaryLight,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 20),
        Text(
          app['desc'] ?? 'No description available for this application.',
          style: TextStyle(
            fontSize: 16,
            color: isDark ? Colors.grey.shade400 : Colors.grey.shade700,
            height: 1.6,
          ),
        ),
        const SizedBox(height: 35),

        // Buttons
        Wrap(
          spacing: 16,
          runSpacing: 16,
          children: [
            ElevatedButton.icon(
              onPressed: () => _launchURL(app['apkUrl'] ?? '', context),
              icon: const Icon(Icons.download_rounded, size: 20, color: Colors.white),
              label: const Text('Download App', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white)),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryBlue,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 0,
              ),
            ),
            OutlinedButton.icon(
              onPressed: () => _launchURL(app['videoUrl'] ?? '', context),
              icon: Icon(Icons.play_circle_fill_rounded, size: 22, color: isDark ? Colors.white : Colors.black),
              label: Text('Watch Demo', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: isDark ? Colors.white : Colors.black)),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                side: BorderSide(color: isDark ? Colors.white.withOpacity(0.2) : Colors.black.withOpacity(0.1)),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ],
        ),
      ],
    );

    // በስልክ ጊዜ ፎቶ ከላይ፣ ፅሁፍ ከታች
    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          imageSection,
          const SizedBox(height: 30),
          textSection,
        ],
      );
    }

    // በኮምፒውተር ጊዜ ጎን ለጎን በማፈራረቅ (Alternating)
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: isReversed
          ? [
        Expanded(flex: 5, child: textSection),
        const SizedBox(width: 80),
        Expanded(flex: 6, child: imageSection),
      ]
          : [
        Expanded(flex: 6, child: imageSection),
        const SizedBox(width: 80),
        Expanded(flex: 5, child: textSection),
      ],
    );
  }

  // ፎቶ ከሌለ Icon የሚያሳየው ዊጅት
  Widget _buildFallbackIcon(String iconName, bool isDark) {
    return Center(
      child: Icon(
        _getIconData(iconName),
        size: 80,
        color: AppColors.primaryBlue.withOpacity(0.3),
      ),
    );
  }
}