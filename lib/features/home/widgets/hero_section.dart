import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/constants/app_colors.dart';

class HeroSection extends StatelessWidget {
  final VoidCallback onHireMeTap;
  final VoidCallback onViewPortfolioTap;

  const HeroSection({
    super.key,
    required this.onHireMeTap,
    required this.onViewPortfolioTap,
  });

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
          const SnackBar(
            content: Text('Could not open the requested link. Please try again.'),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 1000;
    const String businessEmail = "ayzatech.dev@gmail.com";

    return Container(
      width: double.infinity,
      color: isDark ? const Color(0xFF030712) : Colors.white,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: isMobile ? 60 : 90,
      ),
      child: isMobile
          ? Column(
              children: [
                _buildTextContent(isDark, isMobile, businessEmail, context),
                const SizedBox(height: 50),
                _buildDashboardMockup(isDark, isMobile),
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  flex: 5,
                  child: _buildTextContent(isDark, isMobile, businessEmail, context),
                ),
                const SizedBox(width: 40),
                Expanded(
                  flex: 5,
                  child: _buildDashboardMockup(isDark, isMobile),
                ),
              ],
            ),
    );
  }

  // የግራ ወገን ፅሁፎች እና በተኖች
  Widget _buildTextContent(
      bool isDark, bool isMobile, String businessEmail, BuildContext context) {
    return Column(
      crossAxisAlignment: isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        // Top Badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1E1B4B) : AppColors.primaryBlue.withOpacity(0.08),
            borderRadius: BorderRadius.circular(100),
            border: Border.all(
              color: isDark ? const Color(0xFF312E81) : AppColors.primaryBlue.withOpacity(0.2),
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.bolt_rounded,
                color: isDark ? const Color(0xFF818CF8) : AppColors.primaryBlue,
                size: 16,
              ),
              const SizedBox(width: 8),
              Text(
                'AYZA TECH • Software & Digital Solutions',
                style: TextStyle(
                  color: isDark ? const Color(0xFFC7D2FE) : AppColors.primaryBlue,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 25),

        // Headline
        RichText(
          textAlign: isMobile ? TextAlign.center : TextAlign.start,
          text: TextSpan(
            style: TextStyle(
              fontSize: isMobile ? 36 : 52,
              fontWeight: FontWeight.w900,
              height: 1.15,
              fontFamily: 'Inter',
              letterSpacing: -1.0,
            ),
            children: [
              TextSpan(
                text: 'We Build Digital Products That ',
                style: TextStyle(color: isDark ? Colors.white : const Color(0xFF0F172A)),
              ),
              const TextSpan(
                text: 'Move Businesses Forward.',
                style: TextStyle(color: Color(0xFFFF6B00)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 25),

        // Subtitle & Short Intro (የተስተካከለው ጽሁፍ)
        Text(
          'Modern mobile applications, web platforms, SaaS products, and custom business solutions — designed to turn ideas into reliable, scalable, and user-friendly digital experiences.\n\nFrom early-stage ideas to complete digital products, we combine modern technology, thoughtful design, and clean development to create solutions that solve real-world problems and help businesses grow.',
          textAlign: isMobile ? TextAlign.center : TextAlign.start,
          style: TextStyle(
            fontSize: isMobile ? 15 : 17,
            color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF475569),
            height: 1.6,
          ),
        ),
        const SizedBox(height: 35),

        // Action Buttons
        Wrap(
          spacing: 16,
          runSpacing: 16,
          alignment: WrapAlignment.center,
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                gradient: const LinearGradient(
                  colors: [Color(0xFFFF6B00), Color(0xFFFF8800)],
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFF6B00).withOpacity(0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 6),
                  )
                ],
              ),
              child: ElevatedButton(
                onPressed: onViewPortfolioTap,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 22),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Explore My Work',
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward_rounded, size: 16),
                  ],
                ),
              ),
            ),
            OutlinedButton(
              onPressed: () {
                onHireMeTap();
                _launchURL('mailto:$businessEmail?subject=Business%20Inquiry', context);
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: isDark ? Colors.white : const Color(0xFF0F172A),
                side: BorderSide(
                  color: isDark ? Colors.white.withOpacity(0.15) : Colors.black.withOpacity(0.15),
                  width: 1.5,
                ),
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 22),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.chat_bubble_outline_rounded, size: 16),
                  SizedBox(width: 8),
                  Text("Let's Talk", style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  // በቀኝ በኩል ያለው Modern Dashboard / Code Window Mockup
  Widget _buildDashboardMockup(bool isDark, bool isMobile) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF0F172A) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? const Color(0xFF1E293B) : Colors.grey.shade300,
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF6B00).withOpacity(0.15),
            blurRadius: 40,
            spreadRadius: 2,
            offset: const Offset(0, 15),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Window Top Header Dots
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1E293B) : Colors.grey.shade100,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
            ),
            child: Row(
              children: [
                _buildDot(Colors.redAccent),
                const SizedBox(width: 6),
                _buildDot(Colors.amber),
                const SizedBox(width: 6),
                _buildDot(Colors.green),
                const SizedBox(width: 16),
                Text(
                  "ayza_tech_workspace.dart",
                  style: TextStyle(
                    fontSize: 12,
                    fontFamily: 'monospace',
                    color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
                  ),
                )
              ],
            ),
          ),
          // Mockup Content Body
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "Building High-Performance",
                          style: TextStyle(fontSize: 13, color: Colors.grey),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "Digital Solutions",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFFF6B00),
                          ),
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.circle, color: Colors.green, size: 8),
                          SizedBox(width: 6),
                          Text(
                            "Live Production",
                            style: TextStyle(
                              color: Colors.green,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Mock Analytics Grid
                Row(
                  children: [
                    Expanded(
                      child: _buildMiniStatCard("8+", "Active Projects", isDark),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildMiniStatCard("100%", "Client Satisfaction", isDark),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _buildMiniStatCard("3+ Yrs", "Development Exp.", isDark),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildMiniStatCard("24/7", "System Uptime", isDark),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDot(Color color) {
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }

  Widget _buildMiniStatCard(String value, String label, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF020617) : Colors.grey.shade50,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: isDark ? Colors.white10 : Colors.black12,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : const Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }
}