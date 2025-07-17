import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'wedding.g.dart';

@JsonEnum(alwaysCreate: true)
enum WeddingDay {
  @JsonValue('mon-thurs')
  monToThurs,
  @JsonValue('fri-sun')
  friToSun;

  String toJson() => _$WeddingDayEnumMap[this]!;

  static WeddingDay? fromString(String value) {
    return WeddingDay.values.firstWhere((e) {
      return _$WeddingDayEnumMap[e] == value;
    });
  }

  String localizedValue(BuildContext context) {
    switch (this) {
      case WeddingDay.monToThurs:
        return context.strings.monToThurs;
      case WeddingDay.friToSun:
        return context.strings.friToSun;
    }
  }
}

@JsonEnum(alwaysCreate: true)
enum WeddingSeason {
  summer,
  winter,
  autumn,
  spring;

  String toJson() => _$WeddingSeasonEnumMap[this]!;

  static WeddingSeason? fromString(String value) {
    return WeddingSeason.values.firstWhere((e) {
      return _$WeddingSeasonEnumMap[e] == value;
    });
  }

  String localizedValue(BuildContext context) {
    switch (this) {
      case WeddingSeason.summer:
        return context.strings.summer;
      case WeddingSeason.winter:
        return context.strings.winter;
      case WeddingSeason.autumn:
        return context.strings.autumn;
      case WeddingSeason.spring:
        return context.strings.spring;
    }
  }
}

@JsonEnum(alwaysCreate: true)
enum PartnerType {
  groom,
  bride,
  other;

  String toJson() => _$PartnerTypeEnumMap[this]!;

  static PartnerType? fromString(String value) {
    return PartnerType.values.firstWhere((e) {
      return _$PartnerTypeEnumMap[e] == value;
    });
  }

  String localizedValue(BuildContext context) {
    switch (this) {
      case PartnerType.groom:
        return context.strings.groom;
      case PartnerType.bride:
        return context.strings.bride;
      case PartnerType.other:
        return context.strings.other;
    }
  }

  String get icon {
    switch (this) {
      case PartnerType.groom:
        return AppIcons.icPersonGroom;
      case PartnerType.bride:
        return AppIcons.icPersonBride;
      case PartnerType.other:
        return AppIcons.icPersonOther;
    }
  }
}
