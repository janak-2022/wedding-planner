import 'package:freezed_annotation/freezed_annotation.dart';

@JsonEnum(alwaysCreate: true)
enum TaskStatus {
  @JsonValue('todo')
  toDo,
  @JsonValue('in_progress')
  inProgress,
  @JsonValue('done')
  done;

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