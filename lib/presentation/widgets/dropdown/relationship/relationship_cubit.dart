import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';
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

  Future<void> onCreateRelationship(
    BuildContext context, {
    required String name,
  }) async {
    isLoading.value = true;

    final params = DropDownParams(name: name);

    (await _createRelationshipUC(params)).fold(
      (error) {
        return isLoading.value = false;
      },
      (response) {
        items.value = [response.data!, ...items.value];
        isLoading.value = false;
        context.pop(response.data);
      },
    );
  }

  Future<void> onUpdateRelationship(
    BuildContext context, {
    required String id,
    required String name,
  }) async {
    isLoading.value = true;

    final params = DropDownParams(id: id, name: name);

    (await _updateRelationshipUC(params)).fold(
      (error) {
        return isLoading.value = false;
      },
      (response) {
        List<DropDown> items = List<DropDown>.from(this.items.value);
        this.items.value = items.updateWhere((e) => e.id == id, response.data!);
        isLoading.value = false;
        context.pop(response.data);
      },
    );
  }
}
