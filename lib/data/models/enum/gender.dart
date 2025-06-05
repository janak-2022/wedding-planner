import 'package:json_annotation/json_annotation.dart';

@JsonEnum(alwaysCreate: true)
enum Gender {
  @JsonValue('male')
  male,
  @JsonValue('female')
  female,
  @JsonValue('trans')
  trans;

  T when<T>({
    required T Function() male,
    required T Function() female,
    required T Function() trans,
  }) {
    switch (this) {
      case Gender.male:
        return male();
      case Gender.female:
        return female();
      case Gender.trans:
        return trans();
    }
  }
}
