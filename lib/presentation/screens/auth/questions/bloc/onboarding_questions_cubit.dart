import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'onboarding_questions_cubit.freezed.dart';

part 'onboarding_questions_state.dart';

class OnboardingQuestionsCubit extends Cubit<OnboardingQuestionsState> {
  OnboardingQuestionsCubit() : super(OnboardingQuestionsState.initial());


  final budgetFormKey = GlobalKey<FormState>();
  final dateFormKey = GlobalKey<FormState>();

  final amount = TextEditingController();

  final PageController controller = PageController();
  int currentPage = 0;

  String? selectedRole;

  final TextEditingController nameController = TextEditingController();

  final options = ValueNotifier<List<String>>([
    '2024',
    '2025',
    '2026',
    'Other',
  ]);

  final selectedValue = ValueNotifier<int>(-1);

  final optionsSession = ValueNotifier<List<String>>([
    'Summer',
    'Winter',
    'Autumn',
    'Spring',
  ]);

  final selectedValueSession = ValueNotifier<int>(-1);

  final optionsDay = ValueNotifier<List<String>>(['mon-fri', 'mon-fri']);

  final selectedValueDay = ValueNotifier<int>(-1);
}
