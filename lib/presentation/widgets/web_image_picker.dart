import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/core/services/image_service.dart';
import 'package:perfect_wedding_planner/core/theme/app_colors.dart';
import 'package:perfect_wedding_planner/core/theme/text_styles.dart';
import 'package:perfect_wedding_planner/core/utils/platform_utils.dart';

class WebImagePicker extends StatelessWidget {
  final Function(Uint8List) onImageSelected;
  final String? buttonText;
  final IconData? icon;
  final bool allowMultiple;
  final Function(List<Uint8List>)? onMultipleImagesSelected;
  
  const WebImagePicker({
    Key? key,
    required this.onImageSelected,
    this.buttonText,
    this.icon,
    this.allowMultiple = false,
    this.onMultipleImagesSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: () => _pickImage(context),
      icon: Icon(icon ?? Icons.image),
      label: Text(buttonText ?? (allowMultiple ? 'Select Images' : 'Select Image')),
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
  
  Future<void> _pickImage(BuildContext context) async {
    try {
      if (allowMultiple && onMultipleImagesSelected != null) {
        final images = await ImageService.pickMultipleImages();
        if (images.isNotEmpty) {
          onMultipleImagesSelected!(images);
        }
      } else {
        final image = await ImageService.pickImage();
        if (image != null) {
          onImageSelected(image);
        }
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error selecting image: ${e.toString()}'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }
}

class WebImageDisplay extends StatelessWidget {
  final Uint8List? imageBytes;
  final String? imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final Widget? placeholder;
  final Widget? errorWidget;
  
  const WebImageDisplay({
    Key? key,
    this.imageBytes,
    this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.placeholder,
    this.errorWidget,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Widget imageWidget;
    
    if (imageBytes != null) {
      imageWidget = Image.memory(
        imageBytes!,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (context, error, stackTrace) {
          return errorWidget ?? _buildErrorWidget();
        },
      );
    } else if (imageUrl != null && imageUrl!.isNotEmpty) {
      imageWidget = Image.network(
        imageUrl!,
        width: width,
        height: height,
        fit: fit,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return placeholder ?? _buildLoadingWidget();
        },
        errorBuilder: (context, error, stackTrace) {
          return errorWidget ?? _buildErrorWidget();
        },
      );
    } else {
      imageWidget = placeholder ?? _buildPlaceholderWidget();
    }
    
    if (borderRadius != null) {
      return ClipRRect(
        borderRadius: borderRadius!,
        child: imageWidget,
      );
    }
    
    return imageWidget;
  }
  
  Widget _buildLoadingWidget() {
    return Container(
      width: width,
      height: height,
      color: Colors.grey[200],
      child: const Center(
        child: CircularProgressIndicator(
          color: AppColors.primary,
        ),
      ),
    );
  }
  
  Widget _buildErrorWidget() {
    return Container(
      width: width,
      height: height,
      color: Colors.grey[200],
      child: const Center(
        child: Icon(
          Icons.error_outline,
          color: AppColors.error,
          size: 32,
        ),
      ),
    );
  }
  
  Widget _buildPlaceholderWidget() {
    return Container(
      width: width,
      height: height,
      color: Colors.grey[200],
      child: const Center(
        child: Icon(
          Icons.image_outlined,
          color: AppColors.textMedium,
          size: 32,
        ),
      ),
    );
  }
}