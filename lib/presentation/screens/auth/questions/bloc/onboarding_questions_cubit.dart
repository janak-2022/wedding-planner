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

  final date = ValueNotifier<DateTime?>(null);
  final year = TextEditingController();
  final otherYear = TextEditingController();
  final season = TextEditingController();
  final day = TextEditingController();
  final budget = TextEditingController();
  final partnerName1 = TextEditingController();
  final partnerName2 = TextEditingController();
  final partnerType1 = ValueNotifier<RoleItem?>(null);
  final partnerType2 = ValueNotifier<RoleItem?>(null);

  void onBackPressed(BuildContext context) {
    if ((controller.page?.round() ?? 0) > 0) {
      controller.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      /*context.read<ProfileCubit>().initProfile();*/
    }
  }

  void _initDate({DateTime? value}) {
    date.value = value;
    params.value = WeddingParams(weddingDate: value);
  }

  void _initYear(BuildContext context, {String? value, String? otherYear}) {
    year.text = value ?? '';
    this.otherYear.text = otherYear ?? '';

    if (value == context.strings.other) {
      params.value = WeddingParams(marriageYear: int.tryParse(otherYear ?? ''));
    } else {
      params.value = WeddingParams(marriageYear: int.tryParse(value ?? ''));
    }
  }

  void _initSeason({String? value}) {
    season.text = value ?? '';
    params.value = params.value.copyWith(season: value?.toLowerCase());
  }

  void _initDay(BuildContext context, {String? value}) {
    day.text = value ?? '';
    if (context.strings.monToThurs == value) {
      params.value = params.value.copyWith(days: 'mon-thurs');
    } else if (context.strings.friToSun == value) {
      params.value = params.value.copyWith(days: 'fri-sun');
    } else {
      params.value = params.value.copyWith(days: null);
    }
  }

  void _initPartner({
    RoleItem? type1,
    RoleItem? type2,
    String? name1,
    String? name2,
  }) {
    partnerType1.value = type1;
    partnerType2.value = type2;
    partnerName1.text = name1 ?? '';
    partnerName2.text = name2 ?? '';

    params.value = params.value.copyWith(
      partner1: type1?.label.toLowerCase(),
      partner2: type2?.label.toLowerCase(),
      partner1Name: name1,
      partner2Name: name2,
    );
  }

  void _initBudget({String? value}) {
    budget.text = value ?? '';
    params.value = params.value.copyWith(budget: int.tryParse(value ?? ''));
  }

  void onSkipPressed(BuildContext context) {
    final page = controller.page?.round() ?? 0;

    if (page == 0) {
      _initDate();
      _initYear(context);
    } else if (page == 1 && date.value == null) {
      _initYear(context);
      _initSeason();
    } else if (page == 2 && date.value == null) {
      _initSeason();
      _initDay(context);
    } else if ((page == 1 && date.value != null) || page == 4) {
      _initPartner();
      _initBudget();
    } else if ((page == 2 && date.value != null) || page == 5) {
      _initBudget();
    } else if (page == 3) {
      _initDay(context);
      _initPartner();
    }

    if (page < (date.value != null ? 2 : 5)) {
      controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _onSubmitOnboardingQuestions(context);
    }
  }

  void onNextPressed(BuildContext context) {
    final page = controller.page?.round() ?? 0;

    if (page == 0) {
      _initYear(context);
      _initPartner();
      _initDate(value: date.value);
    } else if (page == 1 && date.value == null) {
      if (year.text.isEmpty) {
        context.strings.erMarriageYearEmpty.showSnackBar();
        return;
      }
      _initSeason();
      _initYear(context, value: year.text, otherYear: otherYear.text);
    } else if (page == 2 && date.value == null) {
      if (season.text.isEmpty) {
        context.strings.erMarriageSeasonEmpty.showSnackBar();
        return;
      }
      _initDay(context);
      _initSeason(value: season.text);
    } else if ((page == 1 && date.value != null) || page == 4) {
      if (partnerType1.value == null || partnerType2.value == null) {
        context.strings.erPartnerTypeEmpty.showSnackBar();
        return;
      }
      _initBudget();
      _initPartner(
        type1: partnerType1.value,
        type2: partnerType2.value,
        name1: partnerName1.text,
        name2: partnerName2.text,
      );
    } else if ((page == 2 && date.value != null) || page == 5) {
      if (budget.text.isEmpty) {
        context.strings.erWeddingBudgetEmpty.showSnackBar();
        return;
      }
      _initBudget(value: budget.text);
    } else if (page == 3) {
      if (day.text.isEmpty) {
        context.strings.erMarriageDayEmpty.showSnackBar();
        return;
      }
      _initPartner();
      _initDay(context, value: day.text);
    }

    if (page < (date.value != null ? 2 : 5)) {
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
      (failure) => emit(OnboardingQuestionsState.failed()),
      (response) {
        emit(OnboardingQuestionsState.success());
        context.read<ProfileCubit>().initProfile();
      },
    );
  }
}
