import 'package:flutter/material.dart';
import 'package:food_scanner_app/constant/app_router.dart';
import 'package:food_scanner_app/constant/app_theme.dart';
import 'package:food_scanner_app/providers/image_classification_provider.dart';
import 'package:food_scanner_app/providers/image_picker_provider.dart';
import 'package:food_scanner_app/providers/live_feed_provider.dart';
import 'package:food_scanner_app/services/image_classification_services.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ImagePickerProvider()),
        ChangeNotifierProvider(create: (_) => LiveFeedProvider()),
        Provider(create: (context) => ImageClassificationServices()),
        ChangeNotifierProvider(
          create: (context) => ImageClassificationViewmodel(
            context.read<ImageClassificationServices>(),
          ),
        ),
      ],
      child: const FoodRecognizerApp(),
    ),
  );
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
