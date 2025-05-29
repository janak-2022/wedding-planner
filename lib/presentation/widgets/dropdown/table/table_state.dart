part of 'table_cubit.dart';

@freezed
class TableState with _$TableState {
  const factory TableState.initial() = _Initial;

  const factory TableState.loading() = _Loading;

  const factory TableState.success() = _Success;

  const factory TableState.failed() = _Failed;
}
