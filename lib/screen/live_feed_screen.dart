import 'package:flutter/material.dart';
import 'package:food_scanner_app/providers/image_classification_provider.dart';
import 'package:food_scanner_app/widgets/camera_view.dart';
import 'package:food_scanner_app/widgets/classification_item.dart';
import 'package:provider/provider.dart';

class LiveFeedScreen extends StatefulWidget {
  const LiveFeedScreen({super.key});

  @override
  State<LiveFeedScreen> createState() => _LiveFeedScreenState();
}

class _LiveFeedScreenState extends State<LiveFeedScreen> {
  late final ImageClassificationViewmodel _viewmodel;

  @override
  void initState() {
    super.initState();
    _viewmodel = context.read<ImageClassificationViewmodel>();
  }

  @override
  void dispose() {
    Future.microtask(() async => await _viewmodel.close());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CameraView(
          onImage: (cameraImage) async {
            await _viewmodel.runClassification(cameraImage);
          },
        ),
        Positioned(
          bottom: 0,
          right: 0,
          left: 0,
          child: Consumer<ImageClassificationViewmodel>(
            builder: (_, updateViewmodel, __) {
              final classifications = updateViewmodel.classifications.entries;
              if (classifications.isEmpty) {
                return const SizedBox.shrink();
              }
              return SingleChildScrollView(
                child: Column(
                  children: classifications
                      .map(
                        (classification) => ClassificationItem(
                          item: classification.key,
                          value: classification.value.toStringAsFixed(2),
                        ),
                      )
                      .toList(),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

// import 'package:flutter/material.dart';
//
// class LiveFeedScreen extends StatelessWidget {
//   const LiveFeedScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final double screenHeight = MediaQuery.of(context).size.height;
//     final double imageHeight = screenHeight * 0.8;
//     return Scaffold(
//       appBar: AppBar(title: Text("Live Feed"), leading: BackButton()),
//       body: SingleChildScrollView(
//         child: SafeArea(
//           child: Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 Image.asset(
//                   "assets/image/image_not_found.png",
//                   height: imageHeight,
//                   width: double.infinity,
//                   fit: BoxFit.cover,
//                 ),
//                 const SizedBox(height: 16),
//                 Row(
//                   children: [
//                     Expanded(
//                       child: Text(
//                         "Nama Hasil Prediksi",
//                         style: TextTheme.of(context).titleLarge,
//                       ),
//                     ),
//                     Text("Confidence Level"),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
