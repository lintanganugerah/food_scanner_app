import 'package:flutter/material.dart';
import 'package:food_scanner_app/constant/app_state_enum.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../providers/image_picker_provider.dart';
import 'live_feed_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Food Recognizer App"),
        leading: const SizedBox.shrink(),
      ),
      body: SafeArea(
        child: Center(
          child: Consumer<ImagePickerProvider>(
            builder: (context, provider, child) {
              switch (provider.state) {
                case ImagePickerLoaded(imageFile: final _):
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    Navigator.pushNamed(context, 'prediction/previewImage');
                  });
                  return const Center(child: CircularProgressIndicator());

                case ImagePickerLoading():
                  return CircularProgressIndicator(color: Colors.white);

                case ImagePickerInitial():
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Card(
                          elevation: 1,
                          clipBehavior: Clip.antiAlias,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(20.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Text(
                                  'Prediksi Statis',
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleMedium
                                      ?.copyWith(fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(height: 8),
                                const Text(
                                  'Upload atau ambil gambar dari perangkat Anda.',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(color: Colors.black54),
                                ),
                                const SizedBox(height: 20),
                                // Tombol terhubung ke provider
                                ElevatedButton.icon(
                                  onPressed: () {
                                    Provider.of<ImagePickerProvider>(
                                      context,
                                      listen: false,
                                    ).pickImage(ImageSource.camera);
                                  },
                                  icon: const Icon(Icons.camera_alt_outlined),
                                  label: const Text("Ambil dari kamera"),
                                ),
                                const SizedBox(height: 12),
                                // Tombol terhubung ke provider
                                ElevatedButton.icon(
                                  onPressed: () {
                                    Provider.of<ImagePickerProvider>(
                                      context,
                                      listen: false,
                                    ).pickImage(ImageSource.gallery);
                                  },
                                  icon: const Icon(Icons.image_outlined),
                                  label: const Text("Pilih dari galeri"),
                                ),
                              ],
                            ),
                          ),
                        ),

                        // --- Divider ---
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 20.0),
                          child: Row(
                            children: const [
                              Expanded(child: Divider()),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 8.0),
                                child: Text(
                                  "ATAU",
                                  style: TextStyle(color: Colors.grey),
                                ),
                              ),
                              Expanded(child: Divider()),
                            ],
                          ),
                        ),

                        // --- Card Prediksi Live ---
                        Card(
                          elevation: 1,
                          clipBehavior: Clip.antiAlias,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(20.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Text(
                                  'Prediksi Live',
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleMedium
                                      ?.copyWith(fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(height: 8),
                                const Text(
                                  'Gunakan kamera secara langsung untuk deteksi objek.',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(color: Colors.black54),
                                ),
                                const SizedBox(height: 20),
                                // Tombol terhubung ke navigasi
                                ElevatedButton.icon(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            const LiveFeedScreen(),
                                      ),
                                    );
                                  },
                                  icon: const Icon(Icons.stream),
                                  label: const Text("Mulai Live Feed"),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  );

                default:
                  return SizedBox.shrink();
              }
            },
          ),
        ),
      ),
    );
  }
}
