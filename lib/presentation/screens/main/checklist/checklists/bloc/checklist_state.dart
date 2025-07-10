part of 'checklist_cubit.dart';

@freezed
class ChecklistState with _$ChecklistState {
  const factory ChecklistState.initial() = _Initial;

  const factory ChecklistState.loading() = _Loading;

  const factory ChecklistState.refresh() = _Refresh;

  const factory ChecklistState.success() = _Success;

  const factory ChecklistState.failed(String message) = _Failed;
}

extension ChecklistStateX on ChecklistState {
  bool get isLoading => this is _Loading;
}
