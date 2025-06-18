import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'export_params.freezed.dart';
part 'export_params.g.dart';

@freezed
abstract class ExportParams with _$ExportParams {
  const ExportParams._();

  const factory ExportParams({
    @JsonKey(includeFromJson: false, includeToJson: false)
    SegmentType? exportType,
    FileType? type,
  }) = _ExportParams;

  factory ExportParams.fromJson(Map<String, dynamic> json) =>
      _$ExportParamsFromJson(json);
}
