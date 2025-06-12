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
  R when<R>({
    required R Function() initial,
    required R Function() loading,
    required R Function() refresh,
    required R Function() success,
    required R Function(String message) failed,
  }) {
    return switch (this) {
      _Initial() => initial(),
      _Loading() => loading(),
      _Refresh() => refresh(),
      _Success() => success(),
      _Failed(:final message) => failed(message),
      ChecklistState() => initial(),
    };
  }

  R maybeWhen<R>({
    R Function()? initial,
    R Function()? loading,
    R Function()? refresh,
    R Function()? success,
    R Function(String message)? failed,
    required R Function() orElse,
  }) {
    return switch (this) {
      _Initial() => initial?.call() ?? orElse(),
      _Loading() => loading?.call() ?? orElse(),
      _Refresh() => refresh?.call() ?? orElse(),
      _Success() => success?.call() ?? orElse(),
      _Failed(:final message) => failed?.call(message) ?? orElse(),
      ChecklistState() => initial?.call() ?? orElse(),
    };
  }

  bool get isLoading => this is _Loading;

  bool get isRefreshing => this is _Refresh;
}
