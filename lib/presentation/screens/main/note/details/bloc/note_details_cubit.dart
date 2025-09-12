import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'note_details_cubit.freezed.dart';

part 'note_details_state.dart';

class NoteDetailsCubit extends Cubit<NoteDetailsState> {
  NoteDetailsCubit(this._saveNoteUC, this._deleteNoteUC)
      : super(const NoteDetailsState.initial());

  final SaveNoteUC _saveNoteUC;
  final DeleteNoteUC _deleteNoteUC;

  final formKey = GlobalKey<FormState>();

  final data = ValueNotifier<Note>(Note());

  final title = TextEditingController();
  final description = TextEditingController();

  final preview = ValueNotifier(false);

  void init(BuildContext context) {
    data.value = context.getExtras<Note>() ?? Note();
    title.text = data.value.title;
    description.text = data.value.note;
  }

  Future<void> onSaveNote(BuildContext context) async {
    if (formKey.currentState?.validate() ?? false) {
      if (description.text
          .trim()
          .isEmpty) {
        context.strings.erNotesEmpty.showSnackBar();
      } else {
        emit(NoteDetailsState.loading());
        preview.value = true;

        final params = data.value.copyWith(
          title: title.text.trim(),
          note: description.text.trim(),
        );

        (await _saveNoteUC.call(params)).fold(
              (error) {
            error.message.showSnackBar();
            emit(NoteDetailsState.failed());
          },
              (response) {
            data.value = response.data ?? Note();
            response.message.showToast();
            emit(NoteDetailsState.success());
            context.pop(data.value);
          },
        );
      }
    }
  }

  Future<void> onDeleteNote(BuildContext context) async {
    final result = await showDeleteConfirmationDialog(
      context,
      message: context.strings.deleteNoteMessage,
    );

    if (result == true) {
      LoadingDialog(context).show();
      (await _deleteNoteUC(data.value.id)).fold(
            (error) {
          LoadingDialog(context).hide();
          error.message.showSnackBar();
        },
            (response) {
          LoadingDialog(context).hide();
          response.message.showToast();
          context.pop(data.value.copyWith(deleted: true));
        },
      );
    }
  }
}
