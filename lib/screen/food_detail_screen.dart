import 'package:flutter/material.dart';

class FoodDetailScreen extends StatelessWidget {
  const FoodDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Food Detail"), leading: BackButton()),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8,
              children: [
                Text("Nama Makanan", style: TextTheme.of(context).titleLarge),
                Image.asset(
                  "assets/image/image_not_found.png",
                  height: 300,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                SizedBox(height: 16),
                Text("Ingredients"),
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
                // Instructions
                Text("Instructions"),
                Divider(),
                Text("Text full instruction"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
