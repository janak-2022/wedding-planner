import 'package:freezed_annotation/freezed_annotation.dart';

part 'gallery_image.freezed.dart';
part 'gallery_image.g.dart';

@freezed
abstract class GalleryImage with _$GalleryImage {
  GalleryImage._();

  factory GalleryImage({
    @JsonKey(name: '_id') @Default('') String id,
    @JsonKey(name: 'url') @Default('') String path,
  }) = _GalleryImage;

  factory GalleryImage.fromJson(Map<String, Object?> json) =>
      _$GalleryImageFromJson(json);
}
