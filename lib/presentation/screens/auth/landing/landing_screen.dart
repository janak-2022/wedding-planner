import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<LandingCubit>()..init(context);

    return ScaffoldWidget(
      safeArea: false,
      body: ValueListenableBuilder(
        valueListenable: cubit.pages,
        builder: (context, snapshot, _) {
          return Stack(
            children: [
              PageView.builder(
                itemCount: snapshot.length,
                controller: cubit.pageController,
                physics: ClampingScrollPhysics(),
                onPageChanged: (index) => cubit.currentPage.value = index,
                itemBuilder: (BuildContext context, int index) {
                  return Stack(
                    children: [
                      _PageBackgroundWidget(
                        imagePath: snapshot[index].imagePath,
                      ),
                      Positioned(
                        left: 20,
                        right: 20,
                        bottom: 180,
                        child: _PageContentWidget(
                          title: snapshot[index].title,
                          message: snapshot[index].message,
                        ),
                      ),
                    ],
                  );
                },
              ),
              Positioned(
                top: 40,
                right: 10,
                child: _PageSkipButtonWidget(pages: snapshot),
              ),
              Positioned(
                bottom: 50,
                left: 20,
                right: 20,
                child: SizedBox(
                  height: 100,
                  child: _PageControlsWidget(pages: snapshot),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _PageBackgroundWidget extends StatelessWidget {
  const _PageBackgroundWidget({required this.imagePath});

  final String imagePath;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(imagePath), fit: BoxFit.cover),
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.cTextDark.withAlpha(40),
              AppColors.cTextDark.withAlpha(100),
              AppColors.cTextDark,
            ],
          ),
        ),
      ),
    );
  }
}

class _PageContentWidget extends StatelessWidget {
  const _PageContentWidget({required this.title, required this.message});

  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          title,
          style: context.textStyles.textStyle28.copyWith(
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        SizedBox(height: 10),
        Text(
          message,
          style: context.textStyles.textStyle14.copyWith(color: Colors.white),
        ),
      ],
    );
  }
}

class _PageSkipButtonWidget extends StatelessWidget {
  const _PageSkipButtonWidget({required this.pages});

  final List<PageData> pages;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<LandingCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.currentPage,
      builder: (context, snapshot, _) {
        return snapshot == pages.length - 1
            ? SizedBox.shrink()
            : TextButton(
              onPressed: () => cubit.onSkipIntro(context),
              child: Text(
                context.strings.skip,
                style: context.textStyles.textStyle14.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            );
      },
    );
  }
}

class _PageControlsWidget extends StatelessWidget {
  const _PageControlsWidget({required this.pages});

  final List<PageData> pages;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<LandingCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.currentPage,
      builder: (context, snapshot, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: List.generate(
                pages.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 5),
                  height: 6,
                  width: snapshot == index ? 12 : 10,
                  decoration: BoxDecoration(
                    color:
                        snapshot == index
                            ? AppColors.greenPrimary
                            : Colors.white.withAlpha(102),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
            snapshot == cubit.pages.value.length - 1
                ? BlocBuilder<LandingCubit, LandingState>(
                  builder: (context, state) {
                    return ButtonWidget.elevated(
                      text: context.strings.getStarted,
                      autoResize: false,
                      state: state.maybeWhen(
                        loading: () => ButtonState.loading,
                        orElse: () => ButtonState.enable,
                      ),
                      onPressed: () => cubit.onNextPage(context),
                    );
                  },
                )
                : FloatingActionButton(
                  onPressed: () => cubit.onNextPage(context),
                  backgroundColor: AppColors.greenPrimary,
                  shape: const CircleBorder(),
                  child: const Icon(
                    Icons.arrow_forward_rounded,
                    size: 30,
                    color: Colors.white,
                  ),
                ),
          ],
        );
      },
    );
  }
}
