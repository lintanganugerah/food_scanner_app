import 'package:flutter/material.dart';

class PreviewImageScreen extends StatelessWidget {
  const PreviewImageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Preview Gambar"),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
        leading: BackButton(),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 8,
            children: [
              Image.asset(
                "assets/image/image_not_found.png",
                height: 300,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              SizedBox(height: 16),
              ElevatedButton(onPressed: () {}, child: Text("Analyze")),
              ElevatedButton(onPressed: () {}, child: Text("Crop Image")),
            ],
          ),
        ),
      ),
    );
  }
}
