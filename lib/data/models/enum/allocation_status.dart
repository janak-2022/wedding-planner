import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'allocation_status.g.dart';

@JsonEnum(alwaysCreate: true)
enum AllocationStatus {
  @JsonValue('allocatedFully')
  allocatedFully,
  @JsonValue('partiallyFilled')
  partiallyFilled,
  @JsonValue('notAllocated')
  notAllocated;

  static AllocationStatus? fromString(String value) {
    return AllocationStatus.values.firstWhere((e) {
      return _$AllocationStatusEnumMap[e] == value;
    });
  }

  String toJson() => _$AllocationStatusEnumMap[this]!;

  String localizedValue(BuildContext context) {
    switch (this) {
      case AllocationStatus.allocatedFully:
        return context.strings.allocatedFully;
      case AllocationStatus.partiallyFilled:
        return context.strings.partiallyFilled;
      case AllocationStatus.notAllocated:
        return context.strings.notAllocated;
    }
  }
}
