import 'package:json_annotation/json_annotation.dart';

@JsonEnum(alwaysCreate: true)
enum AgeGroup {
  @JsonValue('adult')
  adult,
  @JsonValue('child')
  child,
  @JsonValue('baby')
  baby;

  T when<T>({
    required T Function() adult,
    required T Function() child,
    required T Function() baby,
  }) {
    switch (this) {
      case AgeGroup.adult:
        return adult();
      case AgeGroup.child:
        return child();
      case AgeGroup.baby:
        return baby();
    }
  }
}
