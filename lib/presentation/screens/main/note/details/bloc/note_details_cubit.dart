import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'note_details_cubit.freezed.dart';
part 'note_details_state.dart';

class NoteDetailsCubit extends Cubit<NoteDetailsState> {
  NoteDetailsCubit(this._createNoteUC, this._updateNoteUC, this._deleteNoteUC)
    : super(const NoteDetailsState.initial());

  final CreateNoteUC _createNoteUC;
  final UpdateNoteUC _updateNoteUC;
  final DeleteNoteUC _deleteNoteUC;

  final formKey = GlobalKey<FormState>();

  final controller = TextEditingController();
  final preview = ValueNotifier(true);

  void init(BuildContext context) {
    final data = context.getExtras<Note>();
    if (data != null) {
      controller.text = data.note;
    }
  }

  Future<void> onSaveNote(BuildContext context) async {
    if (controller.text.trim().isEmpty) {
      context.strings.erNotesEmpty.showSnackBar();
    } else {
      emit(NoteDetailsState.loading());
      preview.value = true;

      final data = context.getExtras<Note>();

      final params = Note(id: data?.id ?? '', note: controller.text.trim());

      if (data != null) {
        (await _updateNoteUC.call(params)).fold(
          (error) {
            error.message.showSnackBar();
            emit(NoteDetailsState.failed());
          },
          (response) {
            response.message.showToast();
            emit(NoteDetailsState.success());
          },
        );
      } else {
        (await _createNoteUC.call(params)).fold(
          (error) {
            error.message.showSnackBar();
            emit(NoteDetailsState.failed());
          },
          (response) {
            response.message.showToast();
            emit(NoteDetailsState.success());
          },
        );
      }
    }
  }
}
