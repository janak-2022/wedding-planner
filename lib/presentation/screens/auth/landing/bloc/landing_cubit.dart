import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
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
  LandingCubit() : super(const LandingState.initial());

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
}
