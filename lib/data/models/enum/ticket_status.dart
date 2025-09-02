import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'ticket_status.g.dart';

@JsonEnum(alwaysCreate: true)
enum TicketStatus {
  @JsonValue('open')
  open,
  @JsonValue('closed')
  closed;

  String toJson() => _$TicketStatusEnumMap[this]!;

  static AgeGroup? fromString(String value) {
    return AgeGroup.values.firstWhere((e) {
      return _$TicketStatusEnumMap[e] == value;
    });
  }

  String localizedValue(BuildContext context) {
    switch (this) {
      case TicketStatus.open:
        return context.strings.open;
      case TicketStatus.closed:
        return context.strings.closed;
    }
  }

  Color getTextColor() {
    switch (this) {
      case TicketStatus.open:
        return AppColors.cStatusGreen;
      case TicketStatus.closed:
        return AppColors.cStatusGray;
    }
  }

  Color getBgColor() {
    switch (this) {
      case TicketStatus.open:
        return AppColors.cStatusGreenBg;
      case TicketStatus.closed:
        return AppColors.cStatusGrayBg;
    }
  }

  T when<T>({
    required T Function() open,
    required T Function() closed,
  }) {
    switch (this) {
      case TicketStatus.open:
        return open();
      case TicketStatus.closed:
        return closed();
    }
  }
}
