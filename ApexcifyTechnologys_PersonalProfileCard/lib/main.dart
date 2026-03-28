import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'views/profile_card_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Set system UI overlay style for a seamless look
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));

  runApp(const ApexcifyProfileApp());
}

class ApexcifyProfileApp extends StatelessWidget {
  const ApexcifyProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Personal Profile Card',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
        primaryColor: const Color(0xFFDAA520), // Accent Gold
        scaffoldBackgroundColor: const Color(0xFF001F3F), // Deep Navy
      ),
      home: const ProfileCardScreen(),
    );
  }
}
