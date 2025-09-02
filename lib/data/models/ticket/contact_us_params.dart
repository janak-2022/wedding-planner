import 'package:freezed_annotation/freezed_annotation.dart';

part 'contact_us_params.freezed.dart';
part 'contact_us_params.g.dart';

@freezed
abstract class ContactUsParams with _$ContactUsParams {
  const ContactUsParams._();

  const factory ContactUsParams({
    @Default('') String firstName,
    @Default('') String lastName,
    @Default('') String email,
    @Default('') String mobile,
    @Default('') String countryDialCode,
    @Default('') String subject,
    @Default('') String message,
    @JsonKey(toJson: _toLength) List<String>? attachments,
    @JsonKey(toJson: _toLength) List<String>? documents,
  }) = _ContactUsParams;

  factory ContactUsParams.fromJson(Map<String, dynamic> json) =>
      _$ContactUsParamsFromJson(json);
}

int? _toLength(List<String>? values) => values?.length;
