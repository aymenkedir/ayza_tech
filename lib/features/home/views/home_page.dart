import 'package:flutter/material.dart';
import '../../../shared/widgets/premium_navbar.dart';
import '../widgets/hero_section.dart';
import '../widgets/about_section.dart';
import '../widgets/services_section.dart';
import '../widgets/portfolio_section.dart';
import '../widgets/why_choose_me_section.dart';
import '../widgets/contact_section.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();

  final GlobalKey homeKey = GlobalKey();
  final GlobalKey portfolioKey = GlobalKey();
  final GlobalKey servicesKey = GlobalKey();
  final GlobalKey aboutKey = GlobalKey();
  final GlobalKey contactKey = GlobalKey();

  void _scrollToSection(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  void _scrollToTop() {
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const bool isLoggedIn = false;

    return Scaffold(
      body: Stack(
        children: [
          // 1. Primary Scrollable Canvas
          Positioned.fill(
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                children: [
                  const SizedBox(height: 75),

                  // 1. Home / Hero Section
                  HeroSection(
                    key: homeKey,
                    onHireMeTap: () => _scrollToSection(contactKey),
                    onViewPortfolioTap: () => _scrollToSection(portfolioKey),
                  ),

                  // 2. Portfolio Section
                  PortfolioSection(
                    key: portfolioKey,
                    isLoggedIn: isLoggedIn,
                    onAuthRequired: () {},
                  ),

                  // 3. Services Section
                  ServicesSection(key: servicesKey),

                  // 4. About Section
                  AboutSection(key: aboutKey),

                  // 5. Why Choose Me Section
                  WhyChooseMeSection(
                    isLoggedIn: isLoggedIn,
                    onAuthRequired: () {},
                  ),

                  // 6. Contact Section (Footer)
                  ContactSection(key: contactKey),
                ],
              ),
            ),
          ),

          // 2. High-End Sticky Glassmorphic Navigation Bar
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: PremiumNavBar(
              onHomeTap: _scrollToTop,
              onPortfolioTap: () => _scrollToSection(portfolioKey),
              onServicesTap: () => _scrollToSection(servicesKey),
              onAboutTap: () => _scrollToSection(aboutKey),
              onContactTap: () => _scrollToSection(contactKey),
              isLoggedIn: isLoggedIn,
              onAuthTap: () {},
            ),
          ),
        ],
      ),
    );
  }
}