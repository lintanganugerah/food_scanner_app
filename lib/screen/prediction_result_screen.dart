import 'package:flutter/material.dart';

class PredictionResultScreen extends StatelessWidget {
  const PredictionResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Result"), leading: BackButton()),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8,
              children: [
                Image.asset(
                  "assets/image/image_not_found.png",
                  height: 300,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(child: Text("Nama Makanan")),
                    Text("Persentase", style: TextTheme.of(context).titleLarge),
                  ],
                ),
                Divider(),
                Text("Nutrition Fact"),
                Divider(),
                //Isi Nutrition Fact
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(child: Text("Calories")),
                    Text("450g"),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(child: Text("Calories")),
                    Text("450g"),
                  ],
                ),
                // End Isi Nutrition Fact
                SizedBox(height: 8),
                // Reference
                Text("Reference"),
                Divider(),
                Row(
                  spacing: 8,
                  children: [
                    Image.asset(
                      "assets/image/image_not_found.png",
                      height: 50,
                      fit: BoxFit.cover,
                    ),
                    Text("Nama Makanan"),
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
