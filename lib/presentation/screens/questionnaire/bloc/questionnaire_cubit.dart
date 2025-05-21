import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'questionnaire_cubit.freezed.dart';
part 'questionnaire_state.dart';

class QuestionnaireCubit extends Cubit<QuestionnaireState> {
  QuestionnaireCubit() : super(const QuestionnaireState.initial());

  final budgetFormKey = GlobalKey<FormState>();
  final dateFormKey = GlobalKey<FormState>();

  final amount = TextEditingController();
}
