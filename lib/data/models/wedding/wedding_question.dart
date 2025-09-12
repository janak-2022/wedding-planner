import 'package:freezed_annotation/freezed_annotation.dart';

part 'wedding_question.freezed.dart';
part 'wedding_question.g.dart';

@freezed
abstract class WeddingQuestion with _$WeddingQuestion {
  const WeddingQuestion._();

  const factory WeddingQuestion({
    @JsonKey(name: '_id') @Default('') String id,
    @Default('') String title,
    @Default('') String description,
    @JsonKey(unknownEnumValue: QuestionType.date)
    @Default(QuestionType.date)
    QuestionType type,
    @Default(false) bool isActive,
  }) = _WeddingQuestion;

  factory WeddingQuestion.fromJson(Map<String, dynamic> json) =>
      _$WeddingQuestionFromJson(json);
}

@JsonEnum(alwaysCreate: true)
enum QuestionType {
  @JsonValue('date')
  date,
  @JsonValue('year')
  year,
  @JsonValue('season')
  season,
  @JsonValue('day')
  day,
  @JsonValue('partner')
  partner,
  @JsonValue('budget')
  budget;

  void when({
    required void Function() date,
    required void Function() year,
    required void Function() season,
    required void Function() day,
    required void Function() partner,
    required void Function() budget,
  }) {
    switch (this) {
      case QuestionType.date:
        date();
        break;
      case QuestionType.year:
        year();
        break;
      case QuestionType.season:
        season();
        break;
      case QuestionType.day:
        day();
        break;
      case QuestionType.partner:
        partner();
        break;
      case QuestionType.budget:
        budget();
        break;
    }
  }
}
