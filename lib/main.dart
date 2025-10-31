import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'splash_screen.dart';
import 'login.dart';
import 'homepage.dart';
import 'profile.dart';
import 'profile_setting.dart';
import 'edit_profil.dart';
import 'change_pass.dart';
import 'language.dart';
import 'notif_setting.dart';
import 'permission.dart';
import 'subscription.dart';
import 'Privacy.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Set preferred orientations
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ARCultural',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF650109),
          primary: const Color(0xFF650109),
        ),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
      // Router Page Navigasi
      routes: {
        '/splash': (context) => const SplashScreen(),
        '/login': (context) => const LoginPage(),
        '/home': (context) => const HomePage(),
        '/profile': (context) => const ProfilePage(),
        '/subscription': (context) => const SubscriptionPage(),
        '/profile_setting': (context) => const ProfileSettingPage(),
        '/edit_profil': (context) => const EditProfilPage(),
        '/change_pass': (context) => const ChangePassPage(),
        '/language': (context) => const LanguagePage(),
        '/notif_setting': (context) => const NotifSettingPage(),
        '/permission': (context) => const PermissionPage(),
        '/privacy': (context) => const Privacy(),
      },
    );
  }
}
