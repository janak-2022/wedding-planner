import 'package:json_annotation/json_annotation.dart';

part 'file_type.g.dart';

@JsonEnum(alwaysCreate: true)
enum FileType {
  @JsonValue('excel')
  excel,
  @JsonValue('pdf')
  pdf;

  static FileType? fromString(String value) {
    return FileType.values.firstWhere((e) {
      return _$FileTypeEnumMap[e] == value;
    });
  }

  String toJson() => _$FileTypeEnumMap[this]!;

  T when<T>({required T Function() excel, required T Function() pdf}) {
    switch (this) {
      case FileType.excel:
        return excel();
      case FileType.pdf:
        return pdf();
    }
  }
}
