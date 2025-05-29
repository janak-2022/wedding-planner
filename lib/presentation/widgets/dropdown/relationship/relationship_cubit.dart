import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'relationship_cubit.freezed.dart';

part 'relationship_state.dart';

class RelationshipCubit extends Cubit<RelationshipState> {
  RelationshipCubit(
    this._getRelationshipsUC,
    this._createRelationshipUC,
    this._updateRelationshipUC,
  ) : super(const RelationshipState.initial());

  final GetRelationshipsUC _getRelationshipsUC;
  final CreateRelationshipUC _createRelationshipUC;
  final UpdateRelationshipUC _updateRelationshipUC;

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
