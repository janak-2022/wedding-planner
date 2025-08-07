import 'package:freezed_annotation/freezed_annotation.dart';

part 'faqs.freezed.dart';
part 'faqs.g.dart';

@freezed
abstract class Faqs with _$Faqs {
  const Faqs._();

  const factory Faqs({@JsonKey(name: '_id') @Default('') String id}) = _Gift;

  factory Faqs.fromJson(Map<String, dynamic> json) => _$FaqsFromJson(json);
}
