import 'dart:io';
import 'package:flutter/material.dart';
import 'package:food_scanner_app/providers/image_picker_provider.dart';
import 'package:provider/provider.dart';

class PreviewImageScreen extends StatelessWidget {
  const PreviewImageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (bool didPop, dynamic result) {
        // Bersihkan state jika pop berhasil
        if (didPop) {
          Provider.of<ImagePickerProvider>(context, listen: false).clearImage();
        }
      },
      child: Scaffold(
        appBar: AppBar(title: const Text("Preview Gambar")),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            // Gunakan Consumer untuk mendapatkan state gambar dari provider
            child: Consumer<ImagePickerProvider>(
              builder: (context, provider, child) {
                switch (provider.state) {
                  case ImagePickerLoading():
                    return const Center(child: CircularProgressIndicator());

                  case ImagePickerLoaded(imageFile: final image):
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: Image.file(
                            File(image.path),
                            fit: BoxFit.contain,
                          ),
                        ),
                        const SizedBox(height: 24),
                        ElevatedButton(
                          onPressed: () {
                            // Logika Analyze
                          },
                          child: const Text("Analyze"),
                        ),
                        const SizedBox(height: 8),
                        ElevatedButton(
                          onPressed: () {
                            // Logika Crop
                            // Panggil provider crop image
                            Provider.of<ImagePickerProvider>(
                              context,
                              listen: false,
                            ).cropImage();
                          },
                          child: const Text("Crop Image"),
                        ),
                      ],
                    );

                  case ImagePickerError(message: final msg):
                    return Center(
                      child: Column(
                        children: [
                          Text(msg),
                          ElevatedButton(
                            onPressed: () => {
                              Navigator.pushReplacementNamed(context, '/'),
                            },
                            child: child,
                          ),
                        ],
                      ),
                    );

                  default:
                    return const SizedBox.shrink();
                }
              },
            ),
          ),
        ),
      ),
    );
  }
}
