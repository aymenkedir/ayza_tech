import 'dart:ui';
import 'package:flutter/material.dart';
import '../utils/responsive.dart';

class PremiumNavBar extends StatelessWidget {
  final VoidCallback onHomeTap;
  final VoidCallback onPortfolioTap;
  final VoidCallback onServicesTap;
  final VoidCallback onAboutTap;
  final VoidCallback onContactTap;
  final bool isLoggedIn;
  final VoidCallback onAuthTap;

  const PremiumNavBar({
    super.key,
    required this.onHomeTap,
    required this.onPortfolioTap,
    required this.onServicesTap,
    required this.onAboutTap,
    required this.onContactTap,
    required this.isLoggedIn,
    required this.onAuthTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isMobile = ResponsiveWidget.isMobile(context);

    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          height: 75,
          padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 40),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF0F172A).withOpacity(0.8) : Colors.white.withOpacity(0.8),
            border: Border(
              bottom: BorderSide(
                color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05),
              ),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // የድርጅቱ ስም
              const Text(
                'AYZA TECH',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                  color: Color(0xFF3B82F6),
                ),
              ),

              // ለሞባይል ብቻ የሚታይ የ Dropdown ሜኑ (☰)
              if (isMobile)
                PopupMenuButton<int>(
                  icon: Icon(
                    Icons.menu,
                    color: isDark ? Colors.white : Colors.black,
                    size: 30,
                  ),
                  color: isDark ? const Color(0xFF1E293B) : Colors.white,
                  onSelected: (value) {
                    switch (value) {
                      case 0: onHomeTap(); break;
                      case 1: onPortfolioTap(); break;
                      case 2: onServicesTap(); break;
                      case 3: onAboutTap(); break;
                      case 4: onContactTap(); break;
                    }
                  },
                  itemBuilder: (context) => [
                    const PopupMenuItem(value: 0, child: Text('Home')),
                    const PopupMenuItem(value: 1, child: Text('Portfolio')),
                    const PopupMenuItem(value: 2, child: Text('Services')),
                    const PopupMenuItem(value: 3, child: Text('About')),
                    const PopupMenuItem(value: 4, child: Text('Contact')),
                  ],
                ),

              // ለኮምፒውተር ብቻ የሚታዩ የናቭባር ሊንኮች
              if (!isMobile)
                Row(
                  children: [
                    _buildNavButton('Home', onHomeTap),
                    _buildNavButton('Portfolio', onPortfolioTap),
                    _buildNavButton('Services', onServicesTap),
                    _buildNavButton('About', onAboutTap),
                    _buildNavButton('Contact', onContactTap),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavButton(String title, VoidCallback onTap) {
    return TextButton(
      onPressed: onTap,
      child: Text(title, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.w500)),
    );
  }
}