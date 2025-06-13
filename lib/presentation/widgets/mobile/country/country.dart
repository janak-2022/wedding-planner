import 'package:freezed_annotation/freezed_annotation.dart';

part 'country.freezed.dart';

part 'country.g.dart';

@freezed
abstract class CountryItem with _$CountryItem {
  const factory CountryItem({
    required String name,
    required String code,
    required String dialCode,
  }) = _CountryItem;

  const CountryItem._();

  factory CountryItem.defaultCountry() =>
      const CountryItem(name: 'Germany', code: 'DE', dialCode: '49');

  factory CountryItem.empty() =>
      const CountryItem(name: '', code: '', dialCode: '');

  factory CountryItem.fromJson(Map<String, dynamic> json) =>
      _$CountryItemFromJson(json);
}
