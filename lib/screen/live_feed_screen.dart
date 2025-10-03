import 'package:flutter/material.dart';

class LiveFeedScreen extends StatelessWidget {
  const LiveFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;
    final double imageHeight = screenHeight * 0.8;
    return Scaffold(
      appBar: AppBar(title: Text("Live Feed"), leading: BackButton()),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  "assets/image/image_not_found.png",
                  height: imageHeight,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        "Nama Hasil Prediksi",
                        style: TextTheme.of(context).titleLarge,
                      ),
                    ),
                    Text("Confidence Level"),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
