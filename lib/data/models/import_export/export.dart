
import 'package:freezed_annotation/freezed_annotation.dart';

part 'export.freezed.dart';
part 'export.g.dart';

@freezed
abstract class Export with _$Export {
  const Export._();

  const factory Export({
    @Default('') String pdf,
    @Default('') String excel,
  }) = _Export;

  factory Export.fromJson(Map<String, dynamic> json) =>
      _$ExportFromJson(json);
}
