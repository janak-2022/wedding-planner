import 'package:freezed_annotation/freezed_annotation.dart';

part 'upload.freezed.dart';

part 'upload.g.dart';

@freezed
abstract class FileUploadData with _$FileUploadData {
  const FileUploadData._();

  const factory FileUploadData({
    @JsonKey(name: '_id') @Default('') String id,
    @JsonKey(name: 'uploadDetails') @Default([]) List<FileDetails> images,
    @JsonKey(name: 'documentDetails') @Default([]) List<FileDetails> documents,
  }) = _FileUploadData;

  factory FileUploadData.fromJson(Map<String, dynamic> json) =>
      _$FileUploadDataFromJson(json);
}

@freezed
abstract class FileDetails with _$FileDetails {
  const FileDetails._();

  const factory FileDetails({
    @Default('') String uniqueKey,
    @Default('') String path,
    @Default(FileData()) FileData data,
  }) = _FileDetails;

  factory FileDetails.fromJson(Map<String, dynamic> json) =>
      _$FileDetailsFromJson(json);
}

@freezed
abstract class FileData with _$FileData {
  const FileData._();

  const factory FileData({
    @Default('') String url,
    @Default({}) Map<String, String> fields,
  }) = _FileData;

  factory FileData.fromJson(Map<String, dynamic> json) =>
      _$FileDataFromJson(json);
}
