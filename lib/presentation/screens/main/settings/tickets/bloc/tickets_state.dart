part of 'tickets_cubit.dart';

@freezed
class TicketsState with _$TicketsState {
  const factory TicketsState.initial() = _Initial;

  const factory TicketsState.loading() = _Loading;

  const factory TicketsState.success() = _Success;

  const factory TicketsState.failed() = _Failed;
}
