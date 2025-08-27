part of 'countdown_cubit.dart';

@freezed
class CountdownState with _$CountdownState {
  const factory CountdownState.initial() = _Initial;

  const factory CountdownState.refresh() = _Refresh;

  const factory CountdownState.loading() = _Loading;

  const factory CountdownState.success(
    List<Countdown> items,
    List<GlobalKey> keys,
  ) = _Success;

  const factory CountdownState.failed(String message) = _Failed;
}

extension CountdownStateX on CountdownState {
  List<Countdown> get items => maybeWhen(
    success: (items, _) => items,
    orElse: () => const [],
  );

  List<GlobalKey> get keys => maybeWhen(
    success: (_, keys) => keys,
    orElse: () => const [],
  );
}
