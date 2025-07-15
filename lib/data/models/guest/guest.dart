import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'guest.freezed.dart';
part 'guest.g.dart';

@freezed
abstract class Guest with _$Guest {
  const Guest._();

  const factory Guest({
    @JsonKey(name: '_id') @Default('') String id,
    @Default('') String firstName,
    @Default('') String lastName,
    @Default('') String fullName,
    @Default(0) int age,
    Gender? gender,
    AgeGroup? ageGroup,
    Status? status,
    DropDown? table,
    DropDown? menu,
    DropDown? relationship,
    DropDown? accommodation,
    Gift? gift,
    @Default('') String address,
    @Default('') String notes,
    @Default(0) int companionCount,
    @Default([]) List<Guest> companions,
    @Default([]) List<Timetable> event,
    @Default([]) List<DropDown> tag,
    @Default([]) List<DynamicField> dynamicField,
    @Default([]) List<String> attachments,
    DateTime? createdAt,
    Guest? mainGuest,
    @JsonKey(includeFromJson: false, includeToJson: false) @Default(false) bool selected,
  }) = _Guest;

  factory Guest.fromJson(Map<String, dynamic> json) => _$GuestFromJson(json);

  String getMainGuestId() {
    final id = (mainGuest?.id.isNotEmpty ?? false) ? mainGuest?.id : this.id;
    return id ?? this.id;
  }

  bool get isSelected => selected;

  Guest toggleSelection(bool selected) {
    return copyWith(
      selected: selected,
      companions: companions.map((companion) => companion.copyWith(selected: selected)).toList(),
    );
  }

  CompanionParams toCompanionParams() {
    return CompanionParams(
      id: id,
      firstName: firstName,
      lastName: lastName,
      status: status,
      age: age,
      gender: gender,
      ageGroup: ageGroup,
      table: table,
      menu: menu,
      event: event,
      tag: tag,
    );
  }
}

@freezed
abstract class Gift with _$Gift {
  const Gift._();

  const factory Gift({@Default('') String description, @Default('') String value}) = _Gift;

  factory Gift.fromJson(Map<String, dynamic> json) => _$GiftFromJson(json);
}

@freezed
abstract class DynamicField with _$DynamicField {
  const DynamicField._();

  const factory DynamicField({
    @JsonKey(name: '_id') @Default('') String id,
    @Default('') String key,
    @Default('') String value,
  }) = _DynamicField;

  factory DynamicField.fromJson(Map<String, dynamic> json) => _$DynamicFieldFromJson(json);
}
