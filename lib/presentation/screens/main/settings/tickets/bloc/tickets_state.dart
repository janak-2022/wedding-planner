part of 'tickets_cubit.dart';

@freezed
class TicketsState with _$TicketsState {
  const factory TicketsState.initial() = _Initial;

  const factory TicketsState.loading() = _Loading;

  const factory TicketsState.refresh() = _Refresh;

  const factory TicketsState.success(List<Ticket> items) = _Success;

  const factory TicketsState.failed(String message) = _Failed;
}
