part of 'my_tickets_cubit.dart';

@freezed
class MyTicketsState with _$MyTicketsState {
  const factory MyTicketsState.initial() = _Initial;

  const factory MyTicketsState.loading() = _Loading;

  const factory MyTicketsState.success() = _Success;

  const factory MyTicketsState.failed() = _Failed;
}
