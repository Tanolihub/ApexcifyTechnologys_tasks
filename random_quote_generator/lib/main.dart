import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'view_models/quote_view_model.dart';
import 'core/theme/app_theme.dart';
import 'views/home_view.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ChangeNotifierProvider(
      create: (_) => QuoteViewModel(),
      child: const QuoteApp(),
    ),
  );
}

class QuoteApp extends StatelessWidget {
  const QuoteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quote Generator',
      
      debugShowCheckedModeBanner: false,
      theme: AppTheme.zenDark,
      home: const HomeView(),
    );
  }
}
