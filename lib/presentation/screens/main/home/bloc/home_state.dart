part of 'home_cubit.dart';

@freezed
class HomeState with _$HomeState {
  const factory HomeState.initial() = _Initial;

  const factory HomeState.loading() = _Loading;

  const factory HomeState.refresh() = _Refresh;

  const factory HomeState.success(HomeData data) = _Success;

  const factory HomeState.failed() = _Failed;
}
