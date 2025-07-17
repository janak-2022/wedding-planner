part of 'gallery_cubit.dart';

@freezed
class GalleryState with _$GalleryState {
  const factory GalleryState.initial() = _Initial;

  const factory GalleryState.loading() = _Loading;

  const factory GalleryState.success(List<GalleryImage> items) = _Success;

  const factory GalleryState.failed() = _Failed;
}
