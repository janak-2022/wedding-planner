import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'supplier_state.dart';
part 'supplier_cubit.freezed.dart';

class SupplierCubit extends Cubit<SupplierState> {
  SupplierCubit() : super(const SupplierState.initial());
}
