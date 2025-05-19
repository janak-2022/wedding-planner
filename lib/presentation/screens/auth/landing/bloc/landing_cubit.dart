import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'landing_cubit.freezed.dart';

part 'landing_state.dart';

class PageData {
  const PageData({
    required this.title,
    required this.message,
    required this.imagePath,
  });

  final String title;
  final String message;
  final String imagePath;
}

class LandingCubit extends Cubit<LandingState> {
  LandingCubit(this._setIntroductionUseCase)
    : super(const LandingState.initial());

  final SetIntroductionUseCase _setIntroductionUseCase;

  final pageController = PageController();
  final pages = ValueNotifier<List<PageData>>([]);
  final currentPage = ValueNotifier<int>(0);

  void init(BuildContext context) {
    pages.value = [
      PageData(
        title: context.strings.introTitle1,
        message: context.strings.introMessage1,
        imagePath: AppImages.imgIntro1,
      ),
      PageData(
        title: context.strings.introTitle2,
        message: context.strings.introMessage2,
        imagePath: AppImages.imgIntro2,
      ),
      PageData(
        title: context.strings.introTitle3,
        message: context.strings.introMessage3,
        imagePath: AppImages.imgIntro3,
      ),
      PageData(
        title: context.strings.introTitle4,
        message: context.strings.introMessage4,
        imagePath: AppImages.imgIntro4,
      ),
      PageData(
        title: context.strings.introTitle5,
        message: context.strings.introMessage5,
        imagePath: AppImages.imgIntro5,
      ),
    ];
  }

  void onNextPage(BuildContext context) {
    if (currentPage.value < pages.value.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    } else {
      onSkipIntro(context);
    }
  }

  Future<void> onSkipIntro(BuildContext context) async {
    emit(const LandingState.loading());
    (await _setIntroductionUseCase()).fold(
      (error) => emit(const LandingState.failed()),
      (response) {
        emit(const LandingState.success());
        context.read<AuthCubit>().onAuthInitialUpdated(response);
      },
    );
  }

  @override
  Future<void> close() {
    pages.dispose();
    currentPage.dispose();
    pageController.dispose();
    return super.close();
  }
}
