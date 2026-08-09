import 'package:flutter/material.dart';

class ResponsiveWidget extends StatelessWidget {
  final Widget mobile;
  final Widget desktop;

  const ResponsiveWidget({
    super.key,
    required this.mobile,
    required this.desktop,
  });

  // ስክሪኑ ከ 800 ፒክሰል በታች ከሆነ ሞባይል (ስልክ) ነው ብሎ ያስባል
  static bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < 800;
  }

  // ስክሪኑ ከ 800 ፒክሰል በላይ ከሆነ ኮምፒውተር (ዴስክቶፕ) ነው ብሎ ያስባል
  static bool isDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= 800;
  }

  @override
  Widget build(BuildContext context) {
    // LayoutBuilder ስክሪኑ ሲተልቅ እና ሲያንስ ራሱ አውቆ ይቀያይረዋል
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= 800) {
          return desktop; // ለኮምፒውተር የተሰራውን ዲዛይን ያሳያል
        } else {
          return mobile; // ለሞባይል የተሰራውን ዲዛይን ያሳያል
        }
      },
    );
  }
}