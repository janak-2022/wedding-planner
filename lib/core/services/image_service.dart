import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:perfect_wedding_planner/core/utils/platform_utils.dart';

class ImageService {
  static final ImagePicker _picker = ImagePicker();
  
  /// Pick image from gallery or camera based on platform capabilities
  static Future<Uint8List?> pickImage({
    bool preferCamera = false,
  }) async {
    try {
      XFile? pickedFile;
      
      if (PlatformUtils.isWeb) {
        // Web only supports gallery/file picker
        pickedFile = await _picker.pickImage(
          source: ImageSource.gallery,
          maxWidth: 1920,
          maxHeight: 1080,
          imageQuality: 85,
        );
      } else {
        // Mobile supports both camera and gallery
        final source = preferCamera && PlatformUtils.canUseCamera
            ? ImageSource.camera
            : ImageSource.gallery;
            
        pickedFile = await _picker.pickImage(
          source: source,
          maxWidth: 1920,
          maxHeight: 1080,
          imageQuality: 85,
        );
      }
      
      if (pickedFile != null) {
        return await pickedFile.readAsBytes();
      }
      
      return null;
    } catch (e) {
      if (kDebugMode) {
        print('Error picking image: $e');
      }
      return null;
    }
  }
  
  /// Pick multiple images (web and mobile compatible)
  static Future<List<Uint8List>> pickMultipleImages() async {
    try {
      final List<XFile> pickedFiles = await _picker.pickMultiImage(
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );
      
      final List<Uint8List> imageBytes = [];
      for (final file in pickedFiles) {
        final bytes = await file.readAsBytes();
        imageBytes.add(bytes);
      }
      
      return imageBytes;
    } catch (e) {
      if (kDebugMode) {
        print('Error picking multiple images: $e');
      }
      return [];
    }
  }
  
  /// Show image source selection dialog (mobile only)
  static Future<ImageSource?> showImageSourceDialog(BuildContext context) async {
    if (PlatformUtils.isWeb) {
      return ImageSource.gallery; // Web only supports gallery
    }
    
    return showDialog<ImageSource>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Select Image Source'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text('Camera'),
              onTap: () => Navigator.of(context).pop(ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Gallery'),
              onTap: () => Navigator.of(context).pop(ImageSource.gallery),
            ),
          ],
        ),
      ),
    );
  }
}