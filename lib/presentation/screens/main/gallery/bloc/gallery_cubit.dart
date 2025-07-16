import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'gallery_cubit.freezed.dart';
part 'gallery_state.dart';

class GalleryCubit extends Cubit<GalleryState> {
  GalleryCubit(this._getStaticGalleryUC) : super(const GalleryState.initial());

  final GetStaticGalleryUC _getStaticGalleryUC;

  final selected = ValueNotifier<String?>(null);

  void init(BuildContext context) {
    selected.value = context.getExtras<String>();
    _getGallery();
  }

  Future<void> _getGallery() async {
    emit(GalleryState.loading());
    (await _getStaticGalleryUC()).fold(
      (error) => emit(GalleryState.success([])),
      (response) => emit(GalleryState.success(response)),
    );
  }

  Future<void> onTakeImage(
    BuildContext context, {
    required MediaType source,
  }) async {
    final file = await ImagePicker().pickImage(
      source: source == MediaType.gallery
          ? ImageSource.gallery
          : ImageSource.camera,
    );

    if (file != null) {
      context.pop(file.path);
    }
  }
}
