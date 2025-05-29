import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'relationship_cubit.freezed.dart';

part 'relationship_state.dart';

class RelationshipCubit extends Cubit<RelationshipState> {
  RelationshipCubit(this._getRelationshipsUC)
    : super(const RelationshipState.initial());

  final GetRelationshipsUC _getRelationshipsUC;

  final isLoading = ValueNotifier(false);

  final items = ValueNotifier<List<DropDown>>([]);

  Future<void> init() async {
    _getRelationships();
  }

  Future<void> _getRelationships() async {
    emit(RelationshipState.loading());
    (await _getRelationshipsUC()).fold(
      (error) {
        emit(RelationshipState.failed());
      },
      (response) {
        items.value = response;
        emit(RelationshipState.success());
      },
    );
  }
}
