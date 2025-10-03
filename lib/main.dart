import 'package:flutter/material.dart';
import 'package:food_scanner_app/constant/app_router.dart';
import 'package:food_scanner_app/constant/app_theme.dart';

void main() {
  runApp(const FoodRecognizerApp());
}

class FoodRecognizerApp extends StatelessWidget {
  const FoodRecognizerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Food Recognizer App',
      theme: AppTheme.themeData,
      initialRoute: AppRouter.initialRoutes,
      routes: AppRouter.routes,
    );
  }
}
