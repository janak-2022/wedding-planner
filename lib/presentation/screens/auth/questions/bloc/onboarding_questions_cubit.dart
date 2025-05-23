import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'onboarding_questions_cubit.freezed.dart';

part 'onboarding_questions_state.dart';

class RoleItem {
  final String label;
  final String icon;

  RoleItem(this.label, this.icon);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RoleItem &&
          runtimeType == other.runtimeType &&
          label == other.label;

  @override
  int get hashCode => label.hashCode;

  @override
  String toString() {
    return 'RoleItem{label: $label, icon: $icon}';
  }
}

class OnboardingQuestionsCubit extends Cubit<OnboardingQuestionsState> {
  OnboardingQuestionsCubit(this._createWeddingUC)
    : super(OnboardingQuestionsState.initial());

  final CreateWeddingUC _createWeddingUC;

  final formKey = GlobalKey<FormState>();

  final controller = PageController();

  final params = ValueNotifier(WeddingParams());

  final haveWeddingDate = ValueNotifier<bool>(false);

  final date = ValueNotifier<DateTime?>(null);
  final year = TextEditingController();
  final season = TextEditingController();
  final day = TextEditingController();
  final budget = TextEditingController();
  final partnerName1 = TextEditingController();
  final partnerName2 = TextEditingController();
  final partnerType1 = ValueNotifier<RoleItem?>(null);
  final partnerType2 = ValueNotifier<RoleItem?>(null);

  void onBackPressed() {
    if ((controller.page?.round() ?? 0) > 0) {
      controller.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void onNextPressed(BuildContext context) {
    if (formKey.currentState?.validate() ?? false) {
      final page = controller.page?.round() ?? 0;
      if (page == 1) {
        if (haveWeddingDate.value) {
          params.value = params.value.copyWith(
            weddingDate: date.value,
            marriageYear: null,
          );
        } else {
          if (year.text.isEmpty) {
            context.strings.erMarriageYearEmpty.showSnackBar();
            return;
          }
          params.value = params.value.copyWith(
            marriageYear: int.tryParse(year.text),
            weddingDate: null,
          );
        }
      } else if (page == 2) {
        if (partnerType1.value == null || partnerType2.value == null) {
          context.strings.erPartnerTypeEmpty.showSnackBar();
          return;
        }

        params.value = params.value.copyWith(
          partner1: partnerType1.value?.label.toLowerCase(),
          partner2: partnerType2.value?.label.toLowerCase(),
          partner1Name: partnerName1.text,
          partner2Name: partnerName2.text,
        );
      } else if (page == 3) {
        if (season.text.isEmpty) {
          context.strings.erMarriageSeasonEmpty.showSnackBar();
          return;
        }
        params.value = params.value.copyWith(season: season.text.toLowerCase());
      } else if (page == 4) {
        if (day.text.isEmpty) {
          context.strings.erMarriageDayEmpty.showSnackBar();
          return;
        }

        if (context.strings.monToThurs == day.text) {
          params.value = params.value.copyWith(days: 'mon-thurs');
        } else {
          params.value = params.value.copyWith(days: 'fri-sun');
        }
      } else if (page == 5) {
        if (budget.text.isEmpty) {
          context.strings.erWeddingBudgetEmpty.showSnackBar();
          return;
        }
        params.value = params.value.copyWith(budget: int.tryParse(budget.text));
      }

      if (page < 5) {
        controller.nextPage(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      } else {
        _onSubmitOnboardingQuestions(context);
      }
    }
  }

  void onSkipPressed(BuildContext context) {
    final page = controller.page?.round() ?? 0;
    if (page == 0) {
      haveWeddingDate.value = false;
    } else if (page == 1) {
      date.value = null;
      year.text = '';
      params.value = params.value.copyWith(
        weddingDate: null,
        marriageYear: null,
      );
    } else if (page == 2) {
      partnerType1.value = null;
      partnerType2.value = null;
      partnerName1.text = '';
      partnerName2.text = '';

      params.value = params.value.copyWith(
        partner1: null,
        partner2: null,
        partner1Name: null,
        partner2Name: null,
      );
    } else if (page == 3) {
      season.text = '';
      params.value = params.value.copyWith(season: null);
    } else if (page == 4) {
      day.text = '';
      params.value = params.value.copyWith(days: null);
    } else if (page == 5) {
      budget.text = '';
      params.value = params.value.copyWith(budget: null);
    }

    if (page < 5) {
      controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _onSubmitOnboardingQuestions(context);
    }
  }

  Future<void> _onSubmitOnboardingQuestions(BuildContext context) async {
    //Need to show notification popup then proceed with api call.
    emit(OnboardingQuestionsState.loading());
    (await _createWeddingUC(params.value)).fold(
      (failure) {
        emit(OnboardingQuestionsState.failed());
      },
      (response) {
        emit(OnboardingQuestionsState.success());
        context.read<AuthCubit>().init();
      },
    );
  }
}
