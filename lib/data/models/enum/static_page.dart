import 'package:freezed_annotation/freezed_annotation.dart';

part 'static_page.g.dart';

@JsonEnum(alwaysCreate: true)
enum StaticPage {
  @JsonValue('about-us')
  aboutUs,
  @JsonValue('privacy-policy')
  privacyPolicy,
  @JsonValue('terms-and-conditions')
  termsAndConditions,
  @JsonValue('none')
  none;

  String toJson() => _$StaticPageEnumMap[this]!;
}
