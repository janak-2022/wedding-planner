import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
      other is RoleItem && runtimeType == other.runtimeType && label == other.label;

  @override
  int get hashCode => label.hashCode;

  @override
  String toString() {
    return 'RoleItem{label: $label, icon: $icon}';
  }
}

class OnboardingQuestionsCubit extends Cubit<OnboardingQuestionsState> {
  OnboardingQuestionsCubit(this._createWeddingUC) : super(OnboardingQuestionsState.initial());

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

  final page = ValueNotifier(0);

  void init(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final data = context.read<ProfileCubit>().state.maybeWhen(
        success: (data) => data,
        orElse: () => null,
      );

      if (partnerName1.text.isEmpty) {
        partnerName1.text = data?.name ?? '';
      }
    });
  }

  Future<void> onBackPressed(BuildContext context) async {
    page.value = page.value - 1;

    if ((controller.page?.round() ?? 0) > 0) {
      await controller.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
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

  Future<void> onSkipPressed(BuildContext context) async {
    page.value = controller.page?.round() ?? 0;

    if (page.value == 0) {
      _initDate();
      _initYear(context);
    } else if (page.value == 1 && date.value == null) {
      _initYear(context);
      _initSeason();
    } else if (page.value == 2 && date.value == null) {
      _initSeason();
      _initDay(context);
    } else if ((page.value == 1 && date.value != null) || page.value == 4) {
      _initPartner();
      _initBudget();
    } else if ((page.value == 2 && date.value != null) || page.value == 5) {
      _initBudget();
    } else if (page.value == 3) {
      _initDay(context);
      _initPartner();
    }

    if (page.value < (date.value != null ? 2 : 5)) {
      await controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      page.value = controller.page?.round() ?? 0;
    } else {
      _onSubmitOnboardingQuestions(context);
    }
  }

  Future<void> onNextPressed(BuildContext context) async {
    page.value = controller.page?.round() ?? 0;

    if (page.value == 0) {
      _initYear(context);
      _initPartner();
      _initDate(value: date.value);
    } else if (page.value == 1 && date.value == null) {
      if (year.text.isEmpty) {
        context.strings.erMarriageYearEmpty.showSnackBar();
        return;
      }
      _initSeason();
      _initYear(context, value: year.text, otherYear: otherYear.text);
    } else if (page.value == 2 && date.value == null) {
      if (season.text.isEmpty) {
        context.strings.erMarriageSeasonEmpty.showSnackBar();
        return;
      }
      _initDay(context);
      _initSeason(value: season.text);
    } else if ((page.value == 1 && date.value != null) || page.value == 4) {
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
    } else if ((page.value == 2 && date.value != null) || page.value == 5) {
      if (budget.text.isEmpty) {
        context.strings.erWeddingBudgetEmpty.showSnackBar();
        return;
      }
      _initBudget(value: budget.text);
    } else if (page.value == 3) {
      if (day.text.isEmpty) {
        context.strings.erMarriageDayEmpty.showSnackBar();
        return;
      }
      _initPartner();
      _initDay(context, value: day.text);
    }

    if (page.value < (date.value != null ? 2 : 5)) {
      await controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      page.value = controller.page?.round() ?? 0;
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
