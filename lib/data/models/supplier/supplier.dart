import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'supplier.freezed.dart';
part 'supplier.g.dart';

@freezed
abstract class Supplier with _$Supplier {
  const Supplier._();

  const factory Supplier({
    @JsonKey(name: '_id') @Default('') String id,
    @Default('') String fullName,
    SupplierStatus? status,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(false)
    bool selected,
  }) = _Supplier;

  factory Supplier.fromJson(Map<String, dynamic> json) =>
      _$SupplierFromJson(json);
}
