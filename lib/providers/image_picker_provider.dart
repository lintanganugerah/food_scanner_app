import 'package:flutter/material.dart';
import 'package:food_scanner_app/constant/app_state_enum.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

class ImagePickerProvider with ChangeNotifier {
  final ImagePicker _picker = ImagePicker();

  ImagePickerState _state = ImagePickerInitial();

  ImagePickerState get state => _state;

  XFile? _imageFile;

  XFile? get imageFile => _imageFile;

  Future<bool> pickImage(ImageSource source) async {
    PermissionStatus status;
    if (source == ImageSource.camera) {
      status = await Permission.camera.request();
    } else {
      status = await Permission.photos.request();
    }

    if (!status.isGranted) {
      _state = ImagePickerError("Izin untuk mengakses ${source.name} ditolak.");
      notifyListeners();
      return false;
    }

    _state = ImagePickerLoading();
    notifyListeners();

    try {
      final pickedFile = await _picker.pickImage(
        source: source,
        maxHeight: 256,
        maxWidth: 256,
      );
      if (pickedFile != null) {
        _imageFile = pickedFile;
        _state = ImagePickerLoaded(pickedFile);
        notifyListeners();
        return true;
      } else {
        // Pengguna membatalkan picker
        _state = ImagePickerInitial();
        notifyListeners();
        return false;
      }
    } catch (e) {
      _state = ImagePickerError("Gagal mengambil gambar: $e");
      notifyListeners();
      return false;
    }
  }

  // Membersihkan state setelah gambar selesai diproses
  void clearImage() {
    _imageFile = null;
    _state = ImagePickerInitial();
    notifyListeners();
  }
}

// Sealed class utama
sealed class ImagePickerState {}

// State Awal, sebelum ada aksi apa pun, dan masih kosong
class ImagePickerInitial extends ImagePickerState {}

// State saat sedang memuat data dari database
class ImagePickerLoading extends ImagePickerState {}

// Berhasil ambil data
class ImagePickerLoaded extends ImagePickerState {
  final XFile imageFile;

  ImagePickerLoaded(this.imageFile);
}

// Terjadi error
class ImagePickerError extends ImagePickerState {
  final String message;

  ImagePickerError(this.message);
}
