import 'package:freezed_annotation/freezed_annotation.dart';

@JsonEnum(alwaysCreate: true)
enum TaskGroup {
  @JsonValue('toDo')
  toDo,
  @JsonValue('inProgress')
  inProgress,
  @JsonValue('done')
  done;

  T when<T>({
    required T Function() toDo,
    required T Function() inProgress,
    required T Function() done,
  }) {
    switch (this) {
      case TaskGroup.toDo:
        return toDo();
      case TaskGroup.inProgress:
        return inProgress();
      case TaskGroup.done:
        return done();
    }
  }
}