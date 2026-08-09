import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 900;

    return Container(
      width: double.infinity,
      color: isDark ? const Color(0xFF020617) : Colors.grey.withOpacity(0.03),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: 80,
      ),
      child: Column(
        children: [
          // ==========================================
          // 1. HERO ABOUT SECTION (Text + Mockup + Stats)
          // ==========================================
          if (isMobile)
            Column(
              children: [
                _buildHeroText(isDark),
                const SizedBox(height: 30),
                _buildStatsGrid(isDark),
                const SizedBox(height: 40),
                _buildMockupWithPromise(isDark),
              ],
            )
          else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 5,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHeroText(isDark),
                      const SizedBox(height: 40),
                      _buildStatsGrid(isDark),
                    ],
                  ),
                ),
                const SizedBox(width: 50),
                Expanded(
                  flex: 5,
                  child: _buildMockupWithPromise(isDark),
                ),
              ],
            ),

          const SizedBox(height: 80),

          // ==========================================
          // 2. MISSION & VISION SECTION
          // ==========================================
          if (isMobile)
            Column(
              children: [
                _buildMissionCard(isDark),
                const SizedBox(height: 20),
                _buildVisionCard(isDark),
              ],
            )
          else
            Container(
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF0F172A) : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(isDark ? 0.2 : 0.03),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  )
                ],
              ),
              child: Row(
                children: [
                  Expanded(child: _buildMissionCard(isDark, embed: true)),
                  Container(width: 1, height: 100, color: isDark ? Colors.white10 : Colors.black12),
                  Expanded(child: _buildVisionCard(isDark, embed: true)),
                ],
              ),
            ),

          const SizedBox(height: 90),

          // ==========================================
          // 3. WHO WE ARE & CORE VALUES
          // ==========================================
          if (isMobile)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildWhoWeAreHeader(isDark),
                const SizedBox(height: 30),
                _buildValuesGrid(isDark, isMobile),
              ],
            )
          else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 4,
                  child: _buildWhoWeAreHeader(isDark),
                ),
                const SizedBox(width: 40),
                Expanded(
                  flex: 6,
                  child: _buildValuesGrid(isDark, isMobile),
                ),
              ],
            ),

          const SizedBox(height: 90),

          // ==========================================
          // 4. TRUSTED BY LOGOS
          // ==========================================
          const Text(
            "TRUSTED BY FORWARD-THINKING BUSINESSES",
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
              color: AppColors.primaryBlue,
            ),
          ),
          const SizedBox(height: 25),
          Wrap(
            spacing: 20,
            runSpacing: 15,
            alignment: WrapAlignment.center,
            children: _clientLogos.map((logo) => _buildLogoCard(logo, isDark)).toList(),
          ),
        ],
      ),
    );
  }

  // --- HELPER WIDGETS ---

  Widget _buildHeroText(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "ABOUT AYZA TECH",
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
            color: Colors.deepOrangeAccent,
          ),
        ),
        const SizedBox(height: 12),
        RichText(
          text: TextSpan(
            style: TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.w800,
              height: 1.2,
              color: isDark ? Colors.white : AppColors.textPrimaryLight,
            ),
            children: const [
              TextSpan(text: "We turn ideas into\npowerful "),
              TextSpan(text: "digital ", style: TextStyle(color: Colors.deepOrangeAccent)),
              TextSpan(text: "solutions.", style: TextStyle(color: Colors.purpleAccent)),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text(
          "Ayza Tech is a software development company focused on building high-performance mobile apps, web solutions, and business systems that help companies automate, scale and succeed in the digital world.",
          style: TextStyle(
            fontSize: 15,
            height: 1.6,
            color: isDark ? Colors.grey.shade400 : Colors.grey.shade700,
          ),
        ),
      ],
    );
  }

  Widget _buildStatsGrid(bool isDark) {
    return Row(
      children: [
        _buildStatCard("20+", "Projects Completed", Icons.check_circle_outline, isDark),
        _buildStatCard("15+", "Happy Clients", Icons.sentiment_satisfied_alt_rounded, isDark),
        _buildStatCard("3+", "Years Experience", Icons.verified_user_outlined, isDark),
        _buildStatCard("24/7", "Support Available", Icons.support_agent_rounded, isDark),
      ],
    );
  }

  Widget _buildStatCard(String value, String label, IconData icon, bool isDark) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF0F172A) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isDark ? 0.2 : 0.02),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Column(
          children: [
            Icon(icon, size: 22, color: AppColors.primaryBlue),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : AppColors.textPrimaryLight,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 10,
                color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMockupWithPromise(bool isDark) {
    return Stack(
      children: [
        Container(
          height: 320,
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: isDark
                  ? [const Color(0xFF0F172A), const Color(0xFF1E293B)]
                  : [Colors.blue.shade100, Colors.blue.shade50],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 20,
                offset: const Offset(0, 10),
              )
            ],
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.business_rounded,
                  size: 60,
                  color: AppColors.primaryBlue,
                ),
                const SizedBox(height: 10),
                Text(
                  "</AYZA TECH>",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                    color: isDark ? Colors.white : AppColors.textPrimaryLight,
                  ),
                ),
              ],
            ),
          ),
        ),
        Positioned(
          bottom: 16,
          right: 16,
          child: Container(
            width: 210,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1E293B) : Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 15)],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.orange.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.rocket_launch_rounded, color: Colors.orange, size: 20),
                ),
                const SizedBox(height: 8),
                Text(
                  "Our Promise",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : AppColors.textPrimaryLight,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "We deliver modern, reliable and scalable solutions that drive real business growth.",
                  style: TextStyle(
                    fontSize: 10,
                    color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMissionCard(bool isDark, {bool embed = false}) {
    return Container(
      padding: embed ? const EdgeInsets.all(16) : const EdgeInsets.all(24),
      decoration: embed
          ? null
          : BoxDecoration(
              color: isDark ? const Color(0xFF0F172A) : Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
            ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.purple.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.track_changes_rounded, color: Colors.purple, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Our Mission",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : AppColors.textPrimaryLight,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  "To empower businesses through innovative software solutions that drive growth, improve efficiency and create real impact.",
                  style: TextStyle(
                    fontSize: 12,
                    color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVisionCard(bool isDark, {bool embed = false}) {
    return Container(
      padding: embed ? const EdgeInsets.all(16) : const EdgeInsets.all(24),
      decoration: embed
          ? null
          : BoxDecoration(
              color: isDark ? const Color(0xFF0F172A) : Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
            ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.orange.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.visibility_rounded, color: Colors.orange, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Our Vision",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : AppColors.textPrimaryLight,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  "To become one of Africa's leading software development companies, delivering world-class digital products for clients across the globe.",
                  style: TextStyle(
                    fontSize: 12,
                    color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWhoWeAreHeader(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "WHO WE ARE",
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
            color: Colors.deepOrangeAccent,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          "Passionate. Creative.\nDedicated to Your Success.",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : AppColors.textPrimaryLight,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          "We are a team of developers, designers and problem solvers who love turning complex challenges into simple, beautiful and powerful digital experiences.\n\nWe believe in clean code, modern design and long-term partnerships with our clients.",
          style: TextStyle(
            fontSize: 13,
            height: 1.6,
            color: isDark ? Colors.grey.shade400 : Colors.grey.shade700,
          ),
        ),
      ],
    );
  }

  Widget _buildValuesGrid(bool isDark, bool isMobile) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: isMobile ? 2 : 3,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        mainAxisExtent: 150,
      ),
      itemCount: _valuesData.length,
      itemBuilder: (context, index) {
        final val = _valuesData[index];
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF0F172A) : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: (val['color'] as Color).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(val['icon'] as IconData, color: val['color'] as Color, size: 20),
              ),
              const SizedBox(height: 10),
              Text(
                val['title'] as String,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : AppColors.textPrimaryLight,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                val['desc'] as String,
                style: TextStyle(
                  fontSize: 10,
                  height: 1.3,
                  color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLogoCard(String name, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF0F172A) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
      ),
      child: Text(
        name,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: isDark ? Colors.white70 : AppColors.textPrimaryLight,
        ),
      ),
    );
  }
}

// ==========================================
// DATA MAPPINGS
// ==========================================
final List<Map<String, dynamic>> _valuesData = [
  {
    "title": "Innovation",
    "desc": "We explore new ideas and technologies to build better solutions.",
    "icon": Icons.lightbulb_outlined,
    "color": Colors.orange,
  },
  {
    "title": "Quality",
    "desc": "We follow best practices to deliver reliable and secure software.",
    "icon": Icons.verified_outlined,
    "color": Colors.blue,
  },
  {
    "title": "Integrity",
    "desc": "We believe in honesty, transparency and building trust.",
    "icon": Icons.handshake_outlined,
    "color": Colors.purple,
  },
  {
    "title": "Collaboration",
    "desc": "We work closely with our clients as true technology partners.",
    "icon": Icons.groups_outlined,
    "color": Colors.deepOrange,
  },
  {
    "title": "Customer Focus",
    "desc": "Our client's success is our success.",
    "icon": Icons.star_outline_rounded,
    "color": Colors.lightBlue,
  },
  {
    "title": "Growth Mindset",
    "desc": "We are always learning, improving and growing together.",
    "icon": Icons.trending_up_rounded,
    "color": Colors.pink,
  },
];

final List<String> _clientLogos = [
  "🛡️ TechNova",
  "🔄 ByteFlow",
  "☁️ CloudWay",
  "📊 DataPeak",
  "🧬 NextGen",
  "🌊 SoftPulse",
];