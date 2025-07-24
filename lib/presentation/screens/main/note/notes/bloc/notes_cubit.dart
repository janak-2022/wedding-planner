import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'notes_cubit.freezed.dart';
part 'notes_state.dart';

class NotesCubit extends Cubit<NotesState> {
  NotesCubit(this._getNotesUC) : super(const NotesState.initial());

  final GetNotesUC _getNotesUC;

  void init(BuildContext context) => _getNotes();

  Future<void> refresh() async => await _getNotes(refresh: true);

  Future<void> _getNotes({bool refresh = false}) async {
    /*emit(refresh ? NotesState.refresh() : NotesState.loading());

    final params = PaginationParams(pagination: false, page: 1);

    (await _getTimetablesUC(params)).fold(
          (error) => emit(TimetablesState.failed(error.message)),
          (response) => _getTemplates(response),
    );*/
  }

  Future<void> onCreateNote(BuildContext context, dynamic item) async {
    NoteDetailsRoute().push<dynamic>(context).then((result) {
      if (result != null) {}
    });
  }
}
