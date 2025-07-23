import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'note_details_cubit.freezed.dart';
part 'note_details_state.dart';

class NoteDetailsCubit extends Cubit<NoteDetailsState> {
  NoteDetailsCubit() : super(const NoteDetailsState.initial());

  final controller = TextEditingController();
  final preview = ValueNotifier(true);

  void init(BuildContext context) {}
}
