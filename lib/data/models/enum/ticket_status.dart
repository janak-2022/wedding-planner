import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'ticket_status.g.dart';

@JsonEnum(alwaysCreate: true)
enum TicketStatus {
  @JsonValue('open')
  open,
  @JsonValue('closed')
  closed,
  @JsonValue('pending')
  pending;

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
      case TicketStatus.pending:
        return context.strings.pending;
    }
  }

  Color getTextColor() {
    switch (this) {
      case TicketStatus.open:
        return AppColors.cStatusGreen;
      case TicketStatus.closed:
        return AppColors.cStatusGray;
      case TicketStatus.pending:
        return AppColors.cStatusOrange;
    }
  }

  Color getBgColor() {
    switch (this) {
      case TicketStatus.open:
        return AppColors.cStatusGreenBg;
      case TicketStatus.closed:
        return AppColors.cStatusGrayBg;
      case TicketStatus.pending:
        return AppColors.cStatusOrangeBg;
    }
  }

  T when<T>({
    required T Function() open,
    required T Function() closed,
    required T Function() pending,
  }) {
    switch (this) {
      case TicketStatus.open:
        return open();
      case TicketStatus.closed:
        return closed();
      case TicketStatus.pending:
        return pending();
    }
  }
}
