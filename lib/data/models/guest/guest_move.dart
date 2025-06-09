import 'package:freezed_annotation/freezed_annotation.dart';

part 'guest_move.freezed.dart';

part 'guest_move.g.dart';

@freezed
abstract class GuestMoveParams with _$GuestMoveParams {
  const GuestMoveParams._();

  const factory GuestMoveParams({
    @Default([]) List<String> guests,
    @Default('') String field,
    @Default('') String value,
  }) = _GuestMoveParams;

  factory GuestMoveParams.fromJson(Map<String, dynamic> json) =>
      _$GuestMoveParamsFromJson(json);
}
