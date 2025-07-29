part of 'tips_cubit.dart';

@freezed
class TipsState with _$TipsState {
  const factory TipsState.initial() = _Initial;

  const factory TipsState.loading() = _Loading;

  const factory TipsState.refresh() = _Refresh;

  const factory TipsState.success() = _Success;

  const factory TipsState.failed() = _Failed;
}
