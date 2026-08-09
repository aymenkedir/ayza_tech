import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 700;
    final isTablet = size.width >= 700 && size.width < 1100;

    int crossAxisCount = 4;
    if (isMobile) {
      crossAxisCount = 1;
    } else if (isTablet) {
      crossAxisCount = 2;
    }

    return Container(
      width: double.infinity,
      color: isDark ? const Color(0xFF020617) : const Color(0xFFF8FAFC),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: 80,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // ==========================================
          // 1. SERVICES GRID SECTION (12 CARDS)
          // ==========================================
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _servicesData.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              crossAxisSpacing: 20,
              mainAxisSpacing: 20,
              mainAxisExtent: 220,
            ),
            itemBuilder: (context, index) {
              final service = _servicesData[index];
              return _ServiceCard(
                serviceData: service,
                isDark: isDark,
              );
            },
          ),

          const SizedBox(height: 90),

          // ==========================================
          // 2. TECHNOLOGIES WE USE SECTION
          // ==========================================
          const Text(
            "TECHNOLOGIES WE USE",
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
              color: AppColors.primaryBlue,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Built With Modern Technologies",
            style: TextStyle(
              fontSize: isMobile ? 22 : 30,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : AppColors.textPrimaryLight,
            ),
          ),
          const SizedBox(height: 28),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            alignment: WrapAlignment.center,
            children: _techStack
                .map((tech) => _TechBadge(name: tech, isDark: isDark))
                .toList(),
          ),

          const SizedBox(height: 90),

          // ==========================================
          // 3. OUR DEVELOPMENT PROCESS SECTION
          // ==========================================
          const Text(
            "OUR PROCESS",
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
              color: AppColors.primaryBlue,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Our Development Process",
            style: TextStyle(
              fontSize: isMobile ? 22 : 30,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : AppColors.textPrimaryLight,
            ),
          ),
          const SizedBox(height: 45),

          if (isMobile)
            Column(
              children: _processSteps
                  .map((step) => _ProcessStepWidget(
                        step: step,
                        isDark: isDark,
                        isMobile: true,
                      ))
                  .toList(),
            )
          else
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: _processSteps.asMap().entries.map((entry) {
                final index = entry.key;
                final step = entry.value;
                final isLast = index == _processSteps.length - 1;

                return Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _ProcessStepWidget(
                          step: step,
                          isDark: isDark,
                          isMobile: false,
                        ),
                      ),
                      if (!isLast)
                        Container(
                          margin: const EdgeInsets.only(top: 22),
                          width: 30,
                          height: 1,
                          color: isDark ? Colors.white24 : Colors.black12,
                        ),
                    ],
                  ),
                );
              }).toList(),
            ),
        ],
      ),
    );
  }
}

// ==========================================
// SERVICE CARD WIDGET
// ==========================================
class _ServiceCard extends StatefulWidget {
  final Map<String, dynamic> serviceData;
  final bool isDark;

  const _ServiceCard({
    required this.serviceData,
    required this.isDark,
  });

  @override
  State<_ServiceCard> createState() => _ServiceCardState();
}

class _ServiceCardState extends State<_ServiceCard> {
  bool isHovered = false;

  void _showDetailsDialog(BuildContext context) {
    final service = widget.serviceData;
    final iconColor = service['iconColor'] as Color;

    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: widget.isDark ? AppColors.backgroundDark : Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 550),
            padding: const EdgeInsets.all(28),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top Header & Close Button
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: iconColor.withOpacity(0.12),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(service['icon'] as IconData, color: iconColor, size: 24),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            service['title'] as String,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: widget.isDark ? Colors.white : AppColors.textPrimaryLight,
                            ),
                          ),
                        ],
                      ),
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.close_rounded),
                        color: widget.isDark ? Colors.white60 : Colors.black54,
                      ),
                    ],
                  ),
                  const Divider(height: 28),

                  // Modal Main Title
                  Text(
                    service['fullTitle'] as String,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: widget.isDark ? Colors.white : AppColors.textPrimaryLight,
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Full Description
                  Text(
                    service['fullDescription'] as String,
                    style: TextStyle(
                      fontSize: 13,
                      height: 1.5,
                      color: widget.isDark
                          ? AppColors.textSecondaryDark
                          : AppColors.textSecondaryLight,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // What We Provide Section
                  Text(
                    'What we provide:',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: iconColor,
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Feature List
                  ...((service['features'] as List<String>).map(
                    (feature) => Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.check_circle_outline_rounded,
                              size: 16, color: iconColor),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              feature,
                              style: TextStyle(
                                fontSize: 13,
                                color: widget.isDark
                                    ? Colors.white.withOpacity(0.8)
                                    : Colors.black87,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )),

                  // Tech Stack Banner (If Available)
                  if (service['technology'] != null) ...[
                    const SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: widget.isDark ? Colors.white10 : Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'Technology: ${service['technology']}',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: widget.isDark ? AppColors.primaryBlue : AppColors.primaryBlue,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final title = widget.serviceData['title'] as String;
    final description = widget.serviceData['description'] as String;
    final icon = widget.serviceData['icon'] as IconData;
    final iconColor = widget.serviceData['iconColor'] as Color;

    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: widget.isDark ? AppColors.backgroundDark : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isHovered
                ? iconColor
                : widget.isDark
                    ? Colors.white.withOpacity(0.06)
                    : Colors.black.withOpacity(0.04),
            width: isHovered ? 1.5 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: isHovered
                  ? iconColor.withOpacity(0.12)
                  : Colors.black.withOpacity(widget.isDark ? 0.2 : 0.02),
              blurRadius: isHovered ? 16 : 10,
              offset: const Offset(0, 6),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: iconColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: iconColor, size: 22),
                ),
                const SizedBox(height: 12),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: widget.isDark ? Colors.white : AppColors.textPrimaryLight,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  description,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.4,
                    color: widget.isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondaryLight,
                  ),
                ),
              ],
            ),
            InkWell(
              onTap: () => _showDetailsDialog(context),
              borderRadius: BorderRadius.circular(4),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 2.0),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Learn More",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: iconColor,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(Icons.arrow_forward_rounded, size: 14, color: iconColor),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// TECH BADGE WIDGET
// ==========================================
class _TechBadge extends StatelessWidget {
  final String name;
  final bool isDark;

  const _TechBadge({required this.name, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: isDark ? AppColors.backgroundDark : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDark ? Colors.white.withOpacity(0.08) : Colors.black.withOpacity(0.08),
        ),
      ),
      child: Text(
        name,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: isDark ? Colors.white70 : Colors.black87,
        ),
      ),
    );
  }
}

// ==========================================
// PROCESS STEP WIDGET
// ==========================================
class _ProcessStepWidget extends StatelessWidget {
  final Map<String, dynamic> step;
  final bool isDark;
  final bool isMobile;

  const _ProcessStepWidget({
    required this.step,
    required this.isDark,
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: isMobile ? 25 : 0),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: (step['color'] as Color).withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(step['icon'] as IconData, color: step['color'] as Color, size: 22),
          ),
          const SizedBox(height: 10),
          Text(
            step['number'] as String,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white54 : Colors.black54,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            step['title'] as String,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : AppColors.textPrimaryLight,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            step['desc'] as String,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 11,
              height: 1.4,
              color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
            ),
          ),
        ],
      ),
    );
  }
}

// ==========================================
// DATA MAPPINGS (12 SERVICES WITH FULL DETAILS)
// ==========================================
final List<Map<String, dynamic>> _servicesData = [
  {
    "title": "Flutter App Development",
    "description": "Cross-platform mobile apps for Android & iOS using Flutter.",
    "icon": Icons.phone_iphone_rounded,
    "iconColor": const Color(0xFF8B5CF6),
    "fullTitle": "Build Powerful Mobile Experiences",
    "fullDescription":
        "We design and develop fast, scalable mobile applications with Flutter. From idea to production, we focus on clean UI, smooth performance, secure APIs, and a great user experience.",
    "features": [
      "Android & iOS applications",
      "Modern UI/UX",
      "REST API integration",
      "Authentication & user accounts",
      "Push notifications",
      "Payment integration",
      "App deployment & maintenance"
    ],
    "technology": "Flutter • Dart • Firebase • REST API",
  },
  {
    "title": "Web Development",
    "description": "Modern, fast and responsive websites using modern technologies.",
    "icon": Icons.language_rounded,
    "iconColor": const Color(0xFF3B82F6),
    "fullTitle": "Modern Websites Built to Perform",
    "fullDescription":
        "We create responsive and high-performance websites designed to represent your brand, attract users, and support your business goals.",
    "features": [
      "Business websites",
      "Portfolio websites",
      "Landing pages",
      "Admin dashboards",
      "Responsive design",
      "API integration"
    ],
    "technology": "HTML • CSS • JavaScript • React • Node.js",
  },
  {
    "title": "Backend Development",
    "description": "Secure APIs and backend systems with Node.js, Express & Firebase.",
    "icon": Icons.dns_rounded,
    "iconColor": const Color(0xFF6366F1),
    "fullTitle": "Reliable Systems Behind Your Product",
    "fullDescription":
        "We build secure and scalable backend systems that power mobile apps, websites, SaaS platforms, and business applications.",
    "features": [
      "REST APIs",
      "Authentication",
      "Database architecture",
      "Admin APIs",
      "Cloud integration",
      "Security & performance optimization"
    ],
  },
  {
    "title": "UI/UX Engineering",
    "description": "Crafting visually stunning, user-centric interfaces & interactions.",
    "icon": Icons.palette_rounded,
    "iconColor": const Color(0xFFEC4899),
    "fullTitle": "Design That Feels Simple",
    "fullDescription":
        "We transform ideas into clean, modern, and intuitive digital interfaces. Every screen is designed with usability, consistency, and user experience in mind.",
    "features": [
      "UI/UX design",
      "Mobile app interfaces",
      "Web interfaces",
      "Design systems",
      "Interactive prototypes",
      "Responsive layouts"
    ],
  },
  {
    "title": "Database Solutions",
    "description": "SQL & NoSQL databases designed for high performance.",
    "icon": Icons.storage_rounded,
    "iconColor": const Color(0xFF10B981),
    "fullTitle": "Data Structured for Growth",
    "fullDescription":
        "We design efficient database architectures that keep applications fast, reliable, and ready to scale.",
    "features": [
      "Database design",
      "SQL databases",
      "Data modeling",
      "Performance optimization",
      "Secure data management",
      "Backup strategies"
    ],
  },
  {
    "title": "Firebase Architecture",
    "description": "Deploying real-time databases, cloud functions & authentication.",
    "icon": Icons.local_fire_department_rounded,
    "iconColor": const Color(0xFFF59E0B),
    "fullTitle": "Build Faster With Modern Cloud Infrastructure",
    "fullDescription":
        "We use Firebase to build real-time, scalable application infrastructure without unnecessary complexity.",
    "features": [
      "Firebase Authentication",
      "Firestore",
      "Cloud Storage",
      "Push Notifications",
      "Analytics",
      "Cloud Functions"
    ],
  },
  {
    "title": "E-Commerce Solutions",
    "description": "Complete e-commerce platforms with secure payment gateways.",
    "icon": Icons.shopping_cart_outlined,
    "iconColor": const Color(0xFFEF4444),
    "fullTitle": "Turn Your Business Into a Digital Store",
    "fullDescription":
        "We build modern e-commerce platforms that make it easier for businesses to sell products and manage customers online.",
    "features": [
      "Product management",
      "Shopping cart",
      "Checkout",
      "Payment integration",
      "Order management",
      "Admin dashboard"
    ],
  },
  {
    "title": "POS System Development",
    "description": "Powerful POS systems for retail, restaurants and enterprise.",
    "icon": Icons.point_of_sale_rounded,
    "iconColor": const Color(0xFF06B6D4),
    "fullTitle": "Smart Tools for Modern Businesses",
    "fullDescription":
        "We develop customized POS solutions that help businesses manage sales, products, inventory, customers, and daily operations efficiently.",
    "features": [
      "Sales management",
      "Inventory management",
      "Barcode scanning",
      "Receipt printing",
      "Product management",
      "Reports & analytics",
      "Offline support"
    ],
  },
  {
    "title": "AI Integration",
    "description": "Integrate smart AI features like chatbots, OCR and automation.",
    "icon": Icons.smart_toy_outlined,
    "iconColor": const Color(0xFF8B5CF6),
    "fullTitle": "Make Your Products Smarter",
    "fullDescription":
        "We integrate practical AI capabilities into applications to automate tasks, improve user experiences, and create smarter digital products.",
    "features": [
      "AI assistants",
      "AI-powered search",
      "Text analysis",
      "Recommendation systems",
      "Automation",
      "AI API integration"
    ],
  },
  {
    "title": "Advanced API Integration",
    "description": "Connecting enterprise REST/GraphQL backends & SaaS APIs.",
    "icon": Icons.api_rounded,
    "iconColor": const Color(0xFF3B82F6),
    "fullTitle": "Connect Your Product to the Digital World",
    "fullDescription":
        "We integrate third-party services and APIs to extend the capabilities of your applications.",
    "features": [
      "Payment APIs",
      "Maps & location",
      "Authentication",
      "AI services",
      "SMS & email",
      "Social platforms"
    ],
  },
  {
    "title": "LTS App Maintenance",
    "description": "Bug fixes, OS compliance upgrades, and ongoing optimization.",
    "icon": Icons.build_circle_rounded,
    "iconColor": const Color(0xFF10B981),
    "fullTitle": "Keep Your Application Fast, Secure & Reliable",
    "fullDescription":
        "We continuously improve existing applications by fixing issues, optimizing performance, updating dependencies, and adding new features.",
    "features": [
      "Bug fixing",
      "Performance optimization",
      "Security updates",
      "Feature development",
      "API updates",
      "App store updates"
    ],
  },
  {
    "title": "IT Consulting",
    "description": "Strategic technology consulting to scale your digital products.",
    "icon": Icons.person_outline_rounded,
    "iconColor": const Color(0xFF6366F1),
    "fullTitle": "From Idea to Digital Product",
    "fullDescription":
        "Not sure what technology your business needs? We help turn your idea into a practical digital solution.",
    "features": [
      "Product planning",
      "Technology selection",
      "MVP strategy",
      "System architecture",
      "Development roadmap",
      "Digital transformation"
    ],
  },
];

final List<String> _techStack = [
  "⚡ Flutter",
  "🎯 Dart",
  "⚛️ React",
  "▲ Next.js",
  "🟩 Node.js",
  "🔥 Firebase",
  "🍃 MongoDB",
  "🐘 PostgreSQL",
  "☁️ AWS",
  "🐳 Docker",
];

final List<Map<String, dynamic>> _processSteps = [
  {
    "icon": Icons.edit_note_rounded,
    "color": const Color(0xFFF59E0B),
    "number": "01. Plan",
    "title": "Plan",
    "desc": "We analyze your needs and create a roadmap."
  },
  {
    "icon": Icons.draw_rounded,
    "color": const Color(0xFF8B5CF6),
    "number": "02. Design",
    "title": "Design",
    "desc": "We design wireframes and prototypes."
  },
  {
    "icon": Icons.code_rounded,
    "color": const Color(0xFF6366F1),
    "number": "03. Develop",
    "title": "Develop",
    "desc": "We build your solution with clean code."
  },
  {
    "icon": Icons.fact_check_rounded,
    "color": const Color(0xFF10B981),
    "number": "04. Test",
    "title": "Test",
    "desc": "We test thoroughly for quality."
  },
  {
    "icon": Icons.rocket_launch_rounded,
    "color": const Color(0xFFEF4444),
    "number": "05. Launch",
    "title": "Launch",
    "desc": "We deploy and support your product."
  },
];