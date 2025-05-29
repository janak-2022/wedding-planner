part of 'dropdown_cubit.dart';

@freezed
class DropDownState with _$DropDownState {
  const factory DropDownState.initial() = _Initial;

  const factory DropDownState.loading() = _Loading;

  const factory DropDownState.success() = _Success;

  const factory DropDownState.failed() = _Failed;
}
