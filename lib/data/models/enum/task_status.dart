import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'task_status.g.dart';

@JsonEnum(alwaysCreate: true)
enum TaskStatus {
  @JsonValue('todo')
  toDo,
  @JsonValue('in_progress')
  inProgress,
  @JsonValue('done')
  done;

  static TaskStatus? fromString(String value) {
    return TaskStatus.values.firstWhere((e) {
      return _$TaskStatusEnumMap[e] == value;
    });
  }

  String toJson() => _$TaskStatusEnumMap[this]!;

  String localizedValue(BuildContext context) {
    switch (this) {
      case TaskStatus.toDo:
        return context.strings.todo;
      case TaskStatus.inProgress:
        return context.strings.inProgress;
      case TaskStatus.done:
        return context.strings.done;
    }
  }

  T when<T>({
    required T Function() toDo,
    required T Function() inProgress,
    required T Function() done,
  }) {
    switch (this) {
      case TaskStatus.toDo:
        return toDo();
      case TaskStatus.inProgress:
        return inProgress();
      case TaskStatus.done:
        return done();
    }
  }
}
