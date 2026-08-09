import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:http/http.dart' as http;
import '../../../core/constants/app_colors.dart';
import '../../../../shared/utils/responsive.dart';

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  // ፎርም መሙያ ኮንትሮለሮች
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _subjectController = TextEditingController();
  final _messageController = TextEditingController();

  bool _isSending = false;

  // የአንተ ኢሜይል አድራሻዎች
  static const String _myEmailAddress1 = "ayzatech.dev@gmail.com";
  static const String _myEmailAddress2 = "aymennay3@gmail.com";

  // ሶሻል ሚዲያ ሊንኮች
  static const String _facebookUrl = "https://www.facebook.com/share/1FbV2xsoG7/";
  static const String _linkedinUrl = "https://www.linkedin.com/in/ayzatech";
  static const String _youtubeUrl = "https://youtube.com/@ayzatech1";
  static const String _githubUrl = "https://github.com/ayimenkedirr-eng";

  // Formspree Endpoint
  static const String _formspreeUrl = "https://formspree.io/f/mzdnprog";

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _subjectController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _launchURL(String urlString) async {
    if (urlString.isEmpty) return;
    final Uri url = Uri.parse(urlString);
    try {
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open the requested link.')),
        );
      }
    }
  }

  Future<void> _sendMessage() async {
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final subject = _subjectController.text.trim();
    final message = _messageController.text.trim();

    if (name.isEmpty || email.isEmpty || message.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all required fields.')),
      );
      return;
    }

    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid email address.')),
      );
      return;
    }

    setState(() {
      _isSending = true;
    });

    try {
      final response = await http.post(
        Uri.parse(_formspreeUrl),
        headers: {'Accept': 'application/json'},
        body: {
          'name': name,
          'email': email,
          'subject': subject,
          'message': message,
        },
      );

      if (response.statusCode == 200) {
        _nameController.clear();
        _emailController.clear();
        _subjectController.clear();
        _messageController.clear();

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Message sent successfully! We will get back to you soon.'),
              backgroundColor: Colors.green,
            ),
          );
        }
      } else {
        throw Exception('Failed');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Failed to send message. Please try again.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSending = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isMobile = ResponsiveWidget.isMobile(context);

    return Container(
      width: double.infinity,
      color: isDark ? const Color(0xFF020617) : const Color(0xFFF8FAFC),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: 80,
      ),
      child: Column(
        children: [
          // =========================================================
          // 📍 MAIN HERO CONTACT SECTION (በግራ መረጃ፣ በቀኝ ፎርሙ እንደ ምስሉ)
          // =========================================================
          isMobile
              ? Column(
                  children: [
                    _buildLeftContactInfo(isDark),
                    const SizedBox(height: 50),
                    _buildRightMessageForm(isDark, isMobile),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 5,
                      child: Padding(
                        padding: const EdgeInsets.only(right: 40),
                        child: _buildLeftContactInfo(isDark),
                      ),
                    ),
                    Expanded(
                      flex: 6,
                      child: _buildRightMessageForm(isDark, isMobile),
                    ),
                  ],
                ),

          const SizedBox(height: 80),
          Divider(color: isDark ? Colors.white.withOpacity(0.06) : Colors.black.withOpacity(0.06)),
          const SizedBox(height: 60),

          // ==========================================
          // 🏢 FOOTER SECTION
          // ==========================================
          isMobile
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: _buildFooterSections(isDark),
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 3, child: _buildCompanyIntro(isDark)),
                    const SizedBox(width: 50),
                    Expanded(flex: 2, child: _buildServicesList(isDark)),
                    const SizedBox(width: 50),
                    Expanded(flex: 2, child: _buildQuickLinks(isDark)),
                    const SizedBox(width: 50),
                    Expanded(flex: 3, child: _buildFooterContact(isDark)),
                  ],
                ),

          const SizedBox(height: 80),
          Divider(color: isDark ? Colors.white.withOpacity(0.06) : Colors.black.withOpacity(0.06)),
          const SizedBox(height: 40),

          // ==========================================
          // 🛡️ TRUST BADGES & COPYRIGHT
          // ==========================================
          isMobile
              ? Column(
                  children: [
                    _buildTrustBadges(isDark, isMobile),
                    const SizedBox(height: 25),
                    _buildCopyrightText(isDark),
                  ],
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildCopyrightText(isDark),
                    _buildTrustBadges(isDark, isMobile),
                  ],
                ),
        ],
      ),
    );
  }

  // =========================================================
  // 👈 LEFT SIDE: TEXT + EMAILS + SOCIAL ICONS (ከምስሉ ጋር የሚመሳሰል)
  // =========================================================
  Widget _buildLeftContactInfo(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "GET IN TOUCH",
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
            color: AppColors.primaryBlue,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          "Let's Build Something\nAmazing Together",
          style: TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.w900,
            height: 1.2,
            color: isDark ? Colors.white : const Color(0xFF0F172A),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          "Have a project in mind or want to work together? We'd love to hear from you. Send us a message and we'll get back to you as soon as possible.",
          style: TextStyle(
            fontSize: 15,
            height: 1.6,
            color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
          ),
        ),
        const SizedBox(height: 35),

        // ✉️ EMAIL 1
        _buildInfoTile(
          icon: Icons.email_outlined,
          label: "Email",
          value: _myEmailAddress1,
          isDark: isDark,
          onTap: () => _launchURL('mailto:$_myEmailAddress1'),
        ),
        const SizedBox(height: 16),

        // ✉️ EMAIL 2
        _buildInfoTile(
          icon: Icons.email_outlined,
          label: "Email",
          value: _myEmailAddress2,
          isDark: isDark,
          onTap: () => _launchURL('mailto:$_myEmailAddress2'),
        ),

        const SizedBox(height: 35),
        const Text(
          "CONNECT WITH US",
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 14),

        // 🌐 SOCIAL MEDIA ICONS
        Row(
          children: [
            _buildSocialIconBtn(Icons.facebook_rounded, 'Facebook', _facebookUrl, isDark),
            _buildSocialIconBtn(Icons.business_center_rounded, 'LinkedIn', _linkedinUrl, isDark),
            _buildSocialIconBtn(Icons.video_library_rounded, 'YouTube', _youtubeUrl, isDark),
            _buildSocialIconBtn(Icons.code_rounded, 'GitHub', _githubUrl, isDark),
          ],
        ),
      ],
    );
  }

  Widget _buildInfoTile({
    required IconData icon,
    required String label,
    required String value,
    required bool isDark,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF0F172A) : Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.02),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(icon, color: AppColors.primaryBlue, size: 20),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: isDark ? Colors.white54 : Colors.black45,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : const Color(0xFF0F172A),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSocialIconBtn(IconData icon, String tooltip, String url, bool isDark) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF0F172A) : Colors.white,
        shape: BoxShape.circle,
        border: Border.all(color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Tooltip(
        message: tooltip,
        child: IconButton(
          icon: Icon(icon, size: 18, color: AppColors.primaryBlue),
          onPressed: () => _launchURL(url),
        ),
      ),
    );
  }

  // =========================================================
  // 👉 RIGHT SIDE: MESSAGE FORM CARD (ልክ እንደ ምስሉ)
  // =========================================================
  Widget _buildRightMessageForm(bool isDark, bool isMobile) {
    return Container(
      padding: EdgeInsets.all(isMobile ? 24 : 40),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF0F172A) : Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.primaryBlue.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.send_rounded,
                  color: AppColors.primaryBlue,
                  size: 22,
                ),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Send Us a Message",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : const Color(0xFF0F172A),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    "We're here to help you bring your ideas to life.",
                    style: TextStyle(
                      fontSize: 13,
                      color: isDark ? Colors.white60 : Colors.black54,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 30),

          if (!isMobile)
            Row(
              children: [
                Expanded(child: _buildFormField("Your Name", "Enter your full name", _nameController, false, isDark)),
                const SizedBox(width: 16),
                Expanded(child: _buildFormField("Email Address", "Enter your email", _emailController, false, isDark)),
              ],
            )
          else ...[
            _buildFormField("Your Name", "Enter your full name", _nameController, false, isDark),
            const SizedBox(height: 16),
            _buildFormField("Email Address", "Enter your email", _emailController, false, isDark),
          ],

          const SizedBox(height: 16),
          _buildFormField("Subject", "What is this regarding?", _subjectController, false, isDark),
          const SizedBox(height: 16),
          _buildFormField("Your Message", "Tell us about your project or idea...", _messageController, true, isDark),

          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: _isSending ? null : _sendMessage,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryBlue,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
              child: _isSending
                  ? const SizedBox(height: 22, width: 22, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                  : const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.send_rounded, size: 18),
                        SizedBox(width: 8),
                        Text(
                          "Send Message",
                          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
            ),
          ),
          const SizedBox(height: 14),
          Center(
            child: Text(
              "We usually reply within a few hours.",
              style: TextStyle(
                fontSize: 12,
                color: isDark ? Colors.white54 : Colors.black45,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFormField(String label, String hint, TextEditingController controller, bool isMessage, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white70 : const Color(0xFF0F172A),
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          maxLines: isMessage ? 4 : 1,
          style: TextStyle(
            fontSize: 14,
            color: isDark ? Colors.white : Colors.black87,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              fontSize: 13,
              color: isDark ? Colors.white38 : Colors.black38,
            ),
            filled: true,
            fillColor: isDark ? const Color(0xFF020617) : const Color(0xFFF8FAFC),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: isDark ? Colors.white12 : Colors.black.withOpacity(0.05)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.primaryBlue, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }

  // ==========================================
  // FOOTER HELPER WIDGETS
  // ==========================================
  List<Widget> _buildFooterSections(bool isDark) {
    return [
      _buildCompanyIntro(isDark),
      const SizedBox(height: 40),
      _buildServicesList(isDark),
      const SizedBox(height: 40),
      _buildQuickLinks(isDark),
      const SizedBox(height: 40),
      _buildFooterContact(isDark),
    ];
  }

  Widget _buildCompanyIntro(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.blur_on_rounded, color: AppColors.primaryBlue, size: 32),
            const SizedBox(width: 8),
            Text(
              'AYZA TECH',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w900,
                color: isDark ? Colors.white : Colors.black,
                letterSpacing: 1.0,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          "We build high-performance mobile apps, web solutions, and digital products that help businesses grow, automate, and succeed in the digital world.",
          style: TextStyle(
            color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
            fontSize: 13,
            height: 1.6,
          ),
        ),
      ],
    );
  }

  Widget _buildServicesList(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle("SERVICES", isDark),
        const SizedBox(height: 20),
        _buildServiceItem("Mobile App Development", Icons.phone_android_rounded, isDark),
        _buildServiceItem("Web Development", Icons.language_rounded, isDark),
        _buildServiceItem("POS & Business Solutions", Icons.point_of_sale_rounded, isDark),
        _buildServiceItem("SaaS Development", Icons.cloud_done_rounded, isDark),
        _buildServiceItem("UI/UX Design", Icons.brush_rounded, isDark),
      ],
    );
  }

  Widget _buildServiceItem(String title, IconData icon, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        children: [
          Icon(icon, size: 16, color: AppColors.primaryBlue.withOpacity(0.6)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickLinks(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle("QUICK LINKS", isDark),
        const SizedBox(height: 20),
        _buildLinkText("Home", isDark),
        _buildLinkText("About Us", isDark),
        _buildLinkText("Services", isDark),
        _buildLinkText("Portfolio", isDark),
      ],
    );
  }

  Widget _buildLinkText(String label, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        children: [
          const Icon(Icons.chevron_right_rounded, size: 14, color: Colors.grey),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooterContact(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle("CONTACT INFO", isDark),
        const SizedBox(height: 20),
        _buildContactItem(Icons.email_outlined, _myEmailAddress1, () => _launchURL('mailto:$_myEmailAddress1')),
        _buildContactItem(Icons.email_outlined, _myEmailAddress2, () => _launchURL('mailto:$_myEmailAddress2')),
      ],
    );
  }

  Widget _buildContactItem(IconData icon, String text, VoidCallback? onTap) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: InkWell(
        onTap: onTap,
        child: Row(
          children: [
            Icon(icon, size: 16, color: AppColors.primaryBlue.withOpacity(0.7)),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                text,
                style: const TextStyle(fontSize: 13),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          width: 30,
          height: 2,
          color: AppColors.primaryBlue,
        )
      ],
    );
  }

  Widget _buildTrustBadges(bool isDark, bool isMobile) {
    final textColor = isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B);
    return Wrap(
      spacing: isMobile ? 15 : 24,
      runSpacing: 12,
      children: [
        _buildBadge(Icons.verified_user_rounded, "100% Secure", textColor),
        _buildBadge(Icons.workspace_premium_rounded, "Quality Assured", textColor),
        _buildBadge(Icons.timer_rounded, "On-Time Delivery", textColor),
        _buildBadge(Icons.headset_mic_rounded, "24/7 Support", textColor),
      ],
    );
  }

  Widget _buildBadge(IconData icon, String label, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: AppColors.primaryBlue),
        const SizedBox(width: 6),
        Text(label, style: TextStyle(fontSize: 12, color: color)),
      ],
    );
  }

  Widget _buildCopyrightText(bool isDark) {
    return Text(
      "© 2026 AYZA TECH. All rights reserved.",
      style: TextStyle(
        fontSize: 12,
        color: isDark ? const Color(0xFF64748B) : const Color(0xFF94A3B8),
      ),
    );
  }
}