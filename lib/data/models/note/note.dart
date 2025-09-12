import 'package:freezed_annotation/freezed_annotation.dart';

part 'note.freezed.dart';
part 'note.g.dart';

@freezed
abstract class Note with _$Note {
  const Note._();

  const factory Note({
    @JsonKey(name: '_id') @Default('') String id,
    @Default('') String title,
    @Default('') String note,
    DateTime? updatedAt,
    @Default(false) bool deleted,
  }) = _Note;

  factory Note.fromJson(Map<String, dynamic> json) => _$NoteFromJson(json);
}
