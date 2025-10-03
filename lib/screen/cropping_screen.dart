import 'package:flutter/material.dart';

class CroppingScreen extends StatelessWidget {
  const CroppingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Digunakan untuk width agar gambar tidak terlalu lebar di layar besar
    final double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red[700],
        foregroundColor: Colors.white,
        elevation: 0,
        leading: GestureDetector(
          onTap: () {
            Navigator.of(context).pop();
          },
          child: const Icon(Icons.close),
        ),
        title: const Text("Cropper"),
        centerTitle: false,
        actions: [
          GestureDetector(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Cropping dikonfirmasi!')),
              );
            },
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Icon(Icons.check),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48.0),
          child: Container(
            color: Colors.white,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildRatioOption(context, "Original", false),
                _buildRatioOption(context, "Square", true),
                _buildRatioOption(context, "4x3", false),
              ],
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: Container(
                    // height: imageHeight, // <-- FIX #2: Properti height dihapus
                    width: screenWidth, // Lebar bisa disesuaikan
                    child: Image.asset(
                      "assets/image/image_not_found.png",
                      fit: BoxFit
                          .contain, // Contain lebih baik untuk preview cropping
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        color: Colors.blueGrey[800],
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildBottomBarButton(context, Icons.crop, "Crop", true),
              _buildBottomBarButton(
                context,
                Icons.rotate_right,
                "Rotate",
                false,
              ),
              _buildBottomBarButton(context, Icons.aspect_ratio, "Fit", false),
            ],
          ),
        ),
      ),
    );
  }

  // Helper method untuk membangun opsi rasio aspek (TIDAK BERUBAH)
  Widget _buildRatioOption(BuildContext context, String text, bool isSelected) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Rasio aspek: $text')));
        },
        child: Container(
          color: Colors.transparent,
          padding: const EdgeInsets.symmetric(vertical: 12.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                text,
                style: TextStyle(
                  color: isSelected ? Colors.red[700] : Colors.black87,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
              if (isSelected)
                Padding(
                  padding: const EdgeInsets.only(top: 4.0),
                  child: Container(
                    width: 6.0,
                    height: 6.0,
                    decoration: BoxDecoration(
                      color: Colors.red[700],
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper method untuk membangun tombol di BottomAppBar
  Widget _buildBottomBarButton(
    BuildContext context,
    IconData icon,
    String label,
    bool isSelected,
  ) {
    return Flexible(
      child: GestureDetector(
        onTap: () {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Aksi: $label')));
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Expanded(
              child: Icon(
                icon,
                color: isSelected ? Colors.red[700] : Colors.white70,
                size: 28,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.red[700] : Colors.white70,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
