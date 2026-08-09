import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; // ፋይሉን ለማውረድ
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/glass_card.dart';

class OurAppsSection extends StatelessWidget {
  const OurAppsSection({super.key});

  // ፋይሉን ቀጥታ ለማውረድ (Direct Download) የሚያገለግል ፊውቸር
  Future<void> _downloadAppFile(String fileUrl) async {
    final Uri url = Uri.parse(fileUrl);
    // LaunchMode.externalApplication ብሮውዘሩ ፋይሉን ራሱ እንዲያወርደው ያስገድደዋል
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      debugPrint('Could not download $fileUrl');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(60),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // የላይኛው Header እና Mockups ክፍል
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // የግራ ክፍል - ፅሁፎች
              Expanded(
                flex: 1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('WHAT WE BUILD', style: TextStyle(color: AppColors.primaryBlue, letterSpacing: 1.5)),
                    const SizedBox(height: 10),
                    const Text('Our Apps »', style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 15),
                    const Text(
                      'Powerful mobile applications built\nwith modern technologies to simplify your\ndaily tasks and grow your business.',
                      style: TextStyle(color: Colors.grey, fontSize: 16, height: 1.5),
                    ),
                    const SizedBox(height: 30),
                    // ታጎች (Tags)
                    Wrap(
                      spacing: 10,
                      children: ['All Apps', 'Business', 'Productivity', 'Utilities']
                          .map((tag) => Chip(
                        label: Text(tag),
                        backgroundColor: tag == 'All Apps' ? AppColors.primaryBlue : Colors.transparent,
                        labelStyle: TextStyle(color: tag == 'All Apps' ? Colors.white : Colors.black),
                      ))
                          .toList(),
                    ),
                  ],
                ),
              ),

              // የቀኝ ክፍል - 3ቱ የስልክ Mockups
              Expanded(
                flex: 1,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildMockupPhone('Dashboard\n\n\$24,560', Colors.blue.shade50),
                    const SizedBox(width: 15),
                    _buildMockupPhone('Calculator\n\n9,570', Colors.grey.shade100),
                    const SizedBox(width: 15),
                    _buildMockupPhone('Chat App\n\nHi Ayza!', Colors.blue.shade100),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 60),

          // የበታችኛው ክፍል - የአፖች ዝርዝር ካርዶች
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // የመጨረሻውን ፓራሜትር (link) ትክክለኛ የ APK ፋይልህን ማስቀመጫ ሊንክ ታደርገዋለህ
              _buildAppCard(Icons.store, 'POS System', 'Business', '⭐⭐⭐⭐', '10K+ Downloads', 'https://yoursite.com/downloads/pos_system.apk'),
              _buildAppCard(Icons.calculate, 'Calculator', 'Utilities', '⭐⭐⭐⭐', '5K+ Downloads', 'https://yoursite.com/downloads/calculator.apk'),
              _buildAppCard(Icons.chat, 'Chat App', 'Communication', '⭐⭐⭐⭐', '8K+ Downloads', 'https://yoursite.com/downloads/chat_app.apk'),
              _buildAppCard(Icons.shopping_bag, 'Ayza Market', 'Shopping', '⭐⭐⭐⭐', '12K+ Downloads', 'https://yoursite.com/downloads/ayza_market.apk'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMockupPhone(String text, Color bgColor) {
    return Container(
      width: 150,
      height: 300,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.black12, width: 4),
      ),
      padding: const EdgeInsets.all(16),
      child: Center(child: Text(text, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold))),
    );
  }

  // የ Download በተንን ያካተተ አዲስ የካርድ ዲዛይን
  Widget _buildAppCard(IconData icon, String title, String category, String stars, String downloads, String apkUrl) {
    return GlassCard(
      width: 260, // ትንሽ ሰፋ አድርገነዋል
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: AppColors.primaryBlue, size: 35),
              Text(stars, style: const TextStyle(fontSize: 12)),
            ],
          ),
          const SizedBox(height: 15),
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          Text(category, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          const SizedBox(height: 10),
          Text(downloads, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
          const SizedBox(height: 20),

          // ቀጥታ ማውረጃ በተን (Direct Download Button)
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => _downloadAppFile(apkUrl), // ሲነካ ፋይሉን ያወርዳል
              icon: const Icon(Icons.download_rounded, size: 18),
              label: const Text('Download APK'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryBlue.withOpacity(0.1),
                foregroundColor: AppColors.primaryBlue,
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}