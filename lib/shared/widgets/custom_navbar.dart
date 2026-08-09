import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class CustomNavBar extends StatelessWidget {
  final VoidCallback? onHomeTap;
  final VoidCallback? onAppsTap;
  final VoidCallback? onServicesTap;
  final VoidCallback? onAboutTap;
  final VoidCallback? onContactTap;

  const CustomNavBar({
    super.key,
    this.onHomeTap,
    this.onAppsTap,
    this.onServicesTap,
    this.onAboutTap,
    this.onContactTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 60),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'AYZA TECH',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryBlue,
              letterSpacing: 1.5,
            ),
          ),
          Row(
            children: [
              _navItem('Home', onHomeTap),
              _navItem('Apps', onAppsTap),
              _navItem('Services', onServicesTap),
              _navItem('About', onAboutTap),
              _navItem('Contact Us', onContactTap),
            ],
          ),
        ],
      ),
    );
  }

  Widget _navItem(String title, VoidCallback? onTap) {
    return InkWell(
      onTap: onTap,
      hoverColor: Colors.transparent,
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          child: Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
} // የክላሱ መዝጊያ ብሬኬት (ይህ ካለ ስህተቱ ይጠፋል)