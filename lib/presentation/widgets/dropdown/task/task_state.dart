part of 'task_cubit.dart';

@freezed
class TaskState with _$TaskState {
  const factory TaskState.initial() = _Initial;

  const factory TaskState.loading() = _Loading;

  const factory TaskState.success() = _Success;

  const factory TaskState.failed() = _Failed;
}
