import 'package:food_scanner_app/screen/cropping_screen.dart';
import 'package:food_scanner_app/screen/food_detail_screen.dart';
import 'package:food_scanner_app/screen/home_screen.dart';
import 'package:food_scanner_app/screen/live_feed_screen.dart';
import 'package:food_scanner_app/screen/prediction_result_screen.dart';
import 'package:food_scanner_app/screen/preview_image_screen.dart';

class AppRouter {
  AppRouter._();

  static get initialRoutes => 'prediction/crop';

  static get routes => {
    '/': (context) => HomeScreen(),
    'prediction/result': (context) => PredictionResultScreen(),
    'prediction/result/foodDetail': (context) => FoodDetailScreen(),
    'prediction/previewImage': (context) => PreviewImageScreen(),
    'liveFeed': (context) => LiveFeedScreen(),
    'prediction/crop': (context) => CroppingScreen(),
  };
}
