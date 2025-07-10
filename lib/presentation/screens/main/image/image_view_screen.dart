import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class ImageViewScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final filePath = context.getPathParam(pImage);
    final title = context.getPathParam(pTitle);

    logger.fine(filePath);

    return ScaffoldWidget(
      appBar: AppBarWidget(title: title, automaticallyBackButton: true),
      body: InteractiveViewer(child: _ImageSelectorWidget(imagePath: filePath)),
    );
  }
}

/*
class _PDFFileWidget extends StatelessWidget {
  const _PDFFileWidget({required this.filePath});

  final String filePath;

  Future<File> copyFileToCache(String filePath) async {
    final cacheDir = await getTemporaryDirectory();
    final fileName = path.basename(filePath);
    final newFilePath = path.join(cacheDir.path, fileName);
    return await File(filePath).copy(newFilePath);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: copyFileToCache(filePath),
      builder: (context, snapshot) {
        logger.fine(snapshot.data);

        return snapshot.hasData
            ? PdfView(
                controller: PdfController(
                  document: PdfDocument.openFile(snapshot.data?.path ?? ''),
                ),
              )
            : Center(child: LoadingWidget());
      },
    );
  }
}
*/

class _ImageSelectorWidget extends StatelessWidget {
  final String? imagePath;

  const _ImageSelectorWidget({required this.imagePath});

  @override
  Widget build(BuildContext context) {
    if (imagePath == null) {
      return const Center(child: Text('No image provided'));
    }

    if (!imagePath.isLocalFile) {
      return Center(child: _RemoteImageWidget(imageUrl: imagePath!));
    }

    final filePath = imagePath!.startsWith('file://')
        ? imagePath!.replaceFirst('file://', '')
        : imagePath!;
    if (File(filePath).existsSync()) {
      return Center(child: _LocalImageWidget(filePath: filePath));
    }

    return const Center(child: Text('Invalid image path'));
  }
}

class _RemoteImageWidget extends StatelessWidget {
  final String imageUrl;

  const _RemoteImageWidget({required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: imageUrl,
      cacheManager: CachedNetworkImageProvider.defaultCacheManager,
      fit: BoxFit.contain,
      height: double.infinity,
      width: double.infinity,
      progressIndicatorBuilder: (context, url, downloadProgress) {
        return Center(child: LoadingWidget());
      },
      errorWidget: (context, url, error) {
        return const Center(
          child: Icon(Icons.error, size: 48, color: Colors.red),
        );
      },
    );
  }
}

class _LocalImageWidget extends StatelessWidget {
  final String filePath;

  const _LocalImageWidget({required this.filePath});

  @override
  Widget build(BuildContext context) {
    return Image.file(
      File(filePath),
      fit: BoxFit.contain,
      height: double.infinity,
      width: double.infinity,
      errorBuilder: (context, error, stackTrace) {
        return const Center(
          child: Icon(Icons.error, size: 48, color: Colors.red),
        );
      },
    );
  }
}
