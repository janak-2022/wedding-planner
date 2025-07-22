import 'package:freezed_annotation/freezed_annotation.dart';

part 'feedback_params.freezed.dart';
part 'feedback_params.g.dart';

@freezed
abstract class FeedbackParams with _$FeedbackParams {
  const FeedbackParams._();

  const factory FeedbackParams({
    @Default('') String title,
    @Default('') String module,
    @Default('') String message,
  }) = _FeedbackParams;

  factory FeedbackParams.fromJson(Map<String, dynamic> json) =>
      _$FeedbackParamsFromJson(json);
}
