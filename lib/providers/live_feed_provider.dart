// lib/providers/live_feed_provider.dart
import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';

class LiveFeedProvider with ChangeNotifier {
  CameraController? _controller;

  CameraController? get controller => _controller;

  bool _isInitialized = false;

  bool get isInitialized => _isInitialized;

  bool _isProcessing = false;

  Future<void> initializeCamera() async {
    final cameras = await availableCameras();
    if (cameras.isEmpty) return;

    final camera = cameras.firstWhere(
      (cam) => cam.lensDirection == CameraLensDirection.back,
      orElse: () => cameras.first,
    );

    _controller = CameraController(
      camera,
      ResolutionPreset.high,
      enableAudio: false,
    );

    try {
      await _controller!.initialize();
      _isInitialized = true;
      notifyListeners();
      startImageStream();
    } catch (e) {
      debugPrint("Error initializing camera: $e");
    }
  }

  void startImageStream() {
    if (_controller == null || !_controller!.value.isInitialized) return;

    _controller!.startImageStream((image) {
      if (_isProcessing) return;
      _isProcessing = true;

      // TODO: Kirim 'image' (CameraImage) ke layanan ML Anda di sini

      // Throttling sederhana untuk mencegah pemrosesan berlebihan
      Future.delayed(const Duration(milliseconds: 500)).then((_) {
        _isProcessing = false;
      });
    });
  }

  void disposeCamera() {
    _controller?.stopImageStream();
    _controller?.dispose();
    _controller = null;
    _isInitialized = false;
    notifyListeners();
  }
}
