import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart'; // Firebase ለማስነሳት የተጨመረ
import 'package:ayza_tech/core/constants/app_colors.dart';
import 'package:ayza_tech/features/home/views/home_page.dart';

// መላው መተግበሪያ የገጽታ ለውጡን በቅጽበት እንዲያውቅ የሚያደርግ Notifier
// መጀመሪያ ገጹ ሲከፈት የሲስተሙን (System) ገጽታ በራሱ ይከተላል
final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.system);

void main() async {
  // የፍሉተር ዊጄቶች መነሳታቸውን ያረጋግጣል
  WidgetsFlutterBinding.ensureInitialized();

  // ዌብሳይቱን ከ Firebase ጋር ያገናኛል (ያንተ እውነተኛ መረጃዎች)
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyBJrG-LapJZo0EC7SuW4E0X6FVn_TqBPNk",
      authDomain: "ayza-web.firebaseapp.com",
      projectId: "ayza-web",
      storageBucket: "ayza-web.firebasestorage.app",
      messagingSenderId: "782357331016",
      appId: "1:782357331016:web:a087765d248389751e6c7d",
    ),
  );

  runApp(const AyzaTechApp());
}

class AyzaTechApp extends StatelessWidget {
  const AyzaTechApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ValueListenableBuilder የ themeNotifier ለውጥን እየጠበቀ መተግበሪያውን ያድሳል
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (_, ThemeMode currentMode, __) {
        return MaterialApp(
          title: 'Ayza Tech | Premium Mobile Apps',
          debugShowCheckedModeBanner: false,
          themeMode: currentMode, // በአዲሱ መቀያየሪያ መሰረት ይለዋወጣል
          theme: _buildLightTheme(),
          darkTheme: _buildDarkTheme(),
          home: const HomePage(),
        );
      },
    );
  }

  // የብሩህ ገፅታ ቅንብር (Light Theme)
  ThemeData _buildLightTheme() {
    return ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.backgroundLight,
      primaryColor: AppColors.primaryBlue,
      cardColor: Colors.white,
      fontFamily: 'Inter',
      useMaterial3: true,
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: AppColors.textPrimaryLight),
        bodyMedium: TextStyle(color: AppColors.textSecondaryLight),
      ),
    );
  }

  // የጨለማ ገፅታ ቅንብር (Dark Theme)
  ThemeData _buildDarkTheme() {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.backgroundDark,
      primaryColor: AppColors.primaryBlue,
      cardColor: const Color(0xFF131B2E),
      fontFamily: 'Inter',
      useMaterial3: true,
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: AppColors.textPrimaryDark),
        bodyMedium: TextStyle(color: AppColors.textSecondaryDark),
      ),
    );
  }
}