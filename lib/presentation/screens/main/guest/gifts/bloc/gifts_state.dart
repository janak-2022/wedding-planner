part of 'gifts_cubit.dart';

@freezed
class GiftsState with _$GiftsState {
  const factory GiftsState.initial() = _Initial;

  const factory GiftsState.loading() = _Loading;

  const factory GiftsState.refresh() = _Refresh;

  const factory GiftsState.success(GiftResponse? data) = _Success;

  const factory GiftsState.failed(String message) = _Failed;
}
