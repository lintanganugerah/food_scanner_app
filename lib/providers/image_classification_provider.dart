import 'package:camera/camera.dart';
import 'package:flutter/widgets.dart';
import 'package:food_scanner_app/services/image_classification_services.dart';

class ImageClassificationViewmodel extends ChangeNotifier {
  final ImageClassificationServices _service;

  // Data mentah dari model
  Map<String, double> _rawClassifications = {};

  Map<String, double> get classifications {
    // Ambil entri yang nilainya (probabilitas) di atas 0.1 (10%)
    var filtered = _rawClassifications.entries
        .where((entry) => entry.value > 0.1)
        .toList();

    // Urut kan secara menurun berdasarkan probabilitas
    filtered.sort((a, b) => b.value.compareTo(a.value));

    // Ambil 3 hasil teratas saja
    var top3 = filtered.take(3);

    // Kembalikan sebagai Map baru
    return Map.fromEntries(top3);
  }

  ImageClassificationViewmodel(this._service) {
    _service.init();
  }

  Future<void> runClassification(CameraImage camera) async {
    _rawClassifications = await _service.inferenceCameraFrame(camera);
    notifyListeners();
  }

  Future<void> close() async {
    await _service.close();
  }
}
