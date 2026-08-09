import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  // ማህበራዊ ሚዲያዎችን የሚከፍት ፈንክሽን
  Future<void> _launchURL(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $urlString';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF0F172A), // Slate Dark Blue (ፕሮፌሽናል ፉተር ከለር)
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 40),
      child: Column(
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 20,
            runSpacing: 30,
            children: [
              // የግራ ክፍል - የድርጅቱ ስም እና አጭር መግለጫ
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'AYZA TECH',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Building next-generation digital products with Flutter.',
                    style: TextStyle(color: Colors.grey.shade400, fontSize: 14),
                  ),
                ],
              ),

              // የቀኝ ክፍል - ሶሻል ሚዲያ አይኮኖች (Social Icons)
              Wrap(
                spacing: 15, // በአይኮኖች መካከል ያለው ክፍተት
                runSpacing: 15,
                children: [
                  _buildSocialIcon(FontAwesomeIcons.facebookF, 'https://facebook.com/yourprofile'),
                  _buildSocialIcon(FontAwesomeIcons.telegram, 'https://t.me/yourusername'),
                  _buildSocialIcon(FontAwesomeIcons.instagram, 'https://instagram.com/yourprofile'),
                  _buildSocialIcon(FontAwesomeIcons.xTwitter, 'https://twitter.com/yourprofile'),
                  _buildSocialIcon(FontAwesomeIcons.whatsapp, 'https://wa.me/251900000000'), // ስልክ ቁጥርህን አስገባ
                  _buildSocialIcon(FontAwesomeIcons.linkedinIn, 'https://linkedin.com/in/yourprofile'),
                  _buildSocialIcon(FontAwesomeIcons.github, 'https://github.com/yourusername'),
                ],
              ),
            ],
          ),

          const SizedBox(height: 30),
          Divider(color: Colors.grey.shade800, thickness: 1),
          const SizedBox(height: 20),

          // የታችኛው ክፍል - የካፒራይት መግለጫ
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 20,
            runSpacing: 10,
            children: [
              Text(
                '© 2026 Ayza Tech. All rights reserved.',
                style: TextStyle(color: Colors.grey.shade500, fontSize: 13),
              ),
              Wrap(
                spacing: 20,
                children: [
                  _buildFooterLink('Privacy Policy'),
                  _buildFooterLink('Terms of Service'),
                ],
              )
            ],
          ),
        ],
      ),
    );
  }

  // የሶሻል ሚዲያ አይኮን መስሪያ ረዳት ዊጄት (እረሩ እዚህ ጋር በ dynamic ተስተካክሏል)
  Widget _buildSocialIcon(dynamic icon, String url) {
    return InkWell(
      onTap: () => _launchURL(url),
      borderRadius: BorderRadius.circular(50),
      hoverColor: Colors.blue.withOpacity(0.2), // ሲነካ የሚያሳየው ቀለም
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.grey.withOpacity(0.05),
          shape: BoxShape.circle,
          border: Border.all(color: Colors.grey.shade800),
        ),
        child: FaIcon(icon, color: Colors.white70, size: 18),
      ),
    );
  }

  // የሊንኮች መስሪያ ረዳት ዊጄት
  Widget _buildFooterLink(String text) {
    return InkWell(
      onTap: () {
        // ወደ ፊት የ Privacy Policy ገፅ ስትሰራ እዚህ ታገናኘዋለህ
      },
      child: Text(
        text,
        style: TextStyle(color: Colors.grey.shade500, fontSize: 13),
      ),
    );
  }
}