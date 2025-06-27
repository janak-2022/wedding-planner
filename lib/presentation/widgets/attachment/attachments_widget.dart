import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:perfect_wedding_planner/index.dart';

class AttachmentWidget extends StatelessWidget {
  const AttachmentWidget({
    required this.attachments,
    required this.onDelete,
    this.onCreate,
    this.borderColor,
    this.foregroundColor,
  });

  final Color? borderColor;
  final Color? foregroundColor;
  final ValueNotifier<List<String>> attachments;
  final void Function(String value, int index) onDelete;
  final void Function(String value, int index)? onCreate;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ValueListenableBuilder(
          valueListenable: attachments,
          builder: (context, snapshot, _) {
            return snapshot.isNotEmpty
                ? ListView.separated(
                    itemCount: snapshot.length,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    separatorBuilder: (_, __) => SizedBox(height: 10),
                    padding: EdgeInsets.only(bottom: 16),
                    itemBuilder: (context, index) {
                      final item = snapshot[index];

                      return _AttachmentItemWidget(
                        key: ValueKey(item),
                        index: index,
                        filePath: item,
                        onView: () => ImageViewRoutes(
                          item,
                          '${context.strings.attachment} ${index + 1}',
                        ).push<void>(context),
                        onDelete: () => onDelete.call(item, index),
                      );
                    },
                  )
                : SizedBox.shrink();
          },
        ),
        DashButtonWidget(
          text: context.strings.addAttachment,
          autoResize: false,
          borderColor: borderColor,
          foregroundColor: foregroundColor,
          prefixIcon: Icon(Icons.add_circle_outline_rounded, size: 24),
          onPressed: () => onSelectImage(context),
        ),
      ],
    );
  }

  Future<void> onSelectImage(BuildContext context) async {
    final result = await showImagePick(context);

    if ([ImageType.camera, ImageType.gallery].contains(result)) {
      final file = await ImagePicker().pickImage(
        source: result == ImageType.gallery ? ImageSource.gallery : ImageSource.camera,
      );

      if (file != null) {
        attachments.value = [...attachments.value, file.path];
        onCreate?.call(file.path, attachments.value.length);
      }
    }
  }
}

class _AttachmentItemWidget extends StatelessWidget {
  const _AttachmentItemWidget({
    super.key,
    required this.filePath,
    required this.index,
    required this.onView,
    required this.onDelete,
  });

  final String filePath;
  final int index;
  final VoidCallback onView;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      padding: EdgeInsets.symmetric(vertical: 6, horizontal: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: Container(
              color: AppColors.cDivider,
              child: _AttachmentImageWidget(filePath: filePath),
            ),
          ),
          SizedBox(width: 14),
          Text(
            '${context.strings.attachment} ${index + 1}',
            style: context.textStyles.textStyle16.copyWith(
              fontWeight: FontWeight.w500,
              height: 1,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          Spacer(),
          IconButton(
            icon: SvgPicture.asset(AppIcons.icPasswordVisible),
            style: IconButton.styleFrom(
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 6),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            onPressed: onView,
          ),
          IconButton(
            icon: SvgPicture.asset(AppIcons.icDelete),
            style: IconButton.styleFrom(
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            onPressed: onDelete,
          ),
        ],
      ),
    );
  }
}

class _AttachmentImageWidget extends StatelessWidget {
  const _AttachmentImageWidget({required this.filePath});

  final String filePath;

  @override
  Widget build(BuildContext context) {
    if (!filePath.isLocalFile) {
      return CachedNetworkImage(
        imageUrl: filePath,
        fit: BoxFit.cover,
        height: 40,
        width: 40,
        cacheManager: CachedNetworkImageProvider.defaultCacheManager,
        progressIndicatorBuilder: (context, url, downloadProgress) {
          return Center(child: LoadingWidget(size: ProgressSize.small));
        },
        errorWidget: (context, url, error) {
          return const Center(
            child: Icon(Icons.error, size: 26, color: Colors.red),
          );
        },
      );
    }

    return Image.file(
      File(filePath),
      width: 40,
      height: 40,
      fit: BoxFit.cover,
      errorBuilder: (context, url, error) {
        return SizedBox(
          width: 40,
          height: 40,
          child: const Center(
            child: Icon(Icons.error, size: 26, color: Colors.red),
          ),
        );
      },
    );
  }
}
