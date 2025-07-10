part of 'create_checklist_cubit.dart';

@freezed
class CreateChecklistState with _$CreateChecklistState {
  const factory CreateChecklistState.initial() = _Initial;

  const factory CreateChecklistState.loading() = _Loading;

  const factory CreateChecklistState.submit() = _Submit;

  const factory CreateChecklistState.success() = _Success;

  const factory CreateChecklistState.failed() = _Failed;
}
