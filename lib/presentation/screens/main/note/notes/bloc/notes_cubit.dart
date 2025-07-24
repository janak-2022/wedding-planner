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
    emit(refresh ? NotesState.refresh() : NotesState.loading());

    final params = PaginationParams(pagination: false, page: 1);

    (await _getNotesUC(params)).fold(
      (error) => emit(NotesState.failed(error.message)),
      (response) => emit(NotesState.success(response.data ?? [])),
    );
  }

  Future<void> onCreateNote(BuildContext context, Note? item) async {
    final result = await NoteDetailsRoute($extra: item).push<Note>(context);
    if (result != null && result.id.isNotEmpty) {
      final items = [...state.items];

      final index = items.indexWhere((e) => e.id == result.id);

      if (index != -1) {
        if (result.deleted) {
          items.removeAt(index);
        } else {
          items[index] = result;
        }
      } else {
        items.insert(0, result);
      }

      emit(NotesState.success(items));
    }
  }
}
