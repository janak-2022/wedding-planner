part of 'guests_cubit.dart';

@freezed
class GuestsState with _$GuestsState {
  const factory GuestsState.initial() = _Initial;

  const factory GuestsState.loading() = _Loading;

  const factory GuestsState.refresh() = _Refresh;

  const factory GuestsState.success() = _Success;

  const factory GuestsState.failed(String message) = _Failed;
}

extension GuestsStateX on GuestsState {
  bool get isLoading => this is _Loading;
}
