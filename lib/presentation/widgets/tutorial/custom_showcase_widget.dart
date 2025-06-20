import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:showcaseview/showcaseview.dart';

class CircleShowCase extends StatelessWidget {
  const CircleShowCase({
    super.key,
    required this.showcaseKey,
    required this.title,
    required this.description,
    required this.child,
    required this.controller,
  });

  final GlobalKey showcaseKey;
  final String title;
  final String description;
  final Widget child;
  final ShowCaseController controller;

  @override
  Widget build(BuildContext context) {
    return Showcase.withWidget(
      key: showcaseKey,
      height: 0,
      width: 300,
      container: _ShowcaseContent(
        title: title,
        description: description,
        onNext: controller.next,
        onPrevious: controller.previous,
        position: controller.getPosition(showcaseKey),
      ),
      child: child,
      tooltipPosition: TooltipPosition.top,
      targetShapeBorder: CircleBorder(),
      disableMovingAnimation: true,
    );
  }
}

class RectShowcaseWidget extends StatelessWidget {
  const RectShowcaseWidget({
    super.key,
    required this.showcaseKey,
    required this.title,
    required this.description,
    required this.child,
    required this.controller,
  });

  final GlobalKey showcaseKey;
  final String title;
  final String description;
  final Widget child;
  final ShowCaseController controller;

  @override
  Widget build(BuildContext context) {
    // return Showcase(
    //   key: showcaseKey,
    //   title: title,
    //   description: description,
    //   child: child,
    //   titleAlignment: Alignment.centerLeft,
    //   titleTextStyle: context.textStyles.textStyle16.copyWith(
    //     fontWeight: FontWeight.w700,
    //   ),
    //   descTextStyle: context.textStyles.textStyle12.copyWith(
    //     color: AppColors.cTextLight,
    //   ),
    //   titlePadding: EdgeInsets.symmetric(vertical: 0, horizontal: 10),
    //   descriptionPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 10),
    //   tooltipActions: [
    //     TooltipActionButton(
    //       type: TooltipDefaultActionType.previous,
    //       backgroundColor: Colors.transparent,
    //         padding: EdgeInsets.symmetric(vertical: 8, horizontal: 10)
    //     ),
    //     TooltipActionButton(
    //       type: TooltipDefaultActionType.next,
    //       backgroundColor: Colors.transparent,
    //
    //       padding: EdgeInsets.symmetric(vertical: 8, horizontal: 10)
    //     ),
    //   ],
    // );

    return Showcase.withWidget(
      key: showcaseKey,
      height: 0,
      width: 300,
      container: _ShowcaseContent(
        title: title,
        description: description,
        onNext: controller.next,
        onPrevious: controller.previous,
        position: controller.getPosition(showcaseKey),
      ),
      child: child,
      targetPadding: const EdgeInsets.symmetric(horizontal: 26),
      targetBorderRadius: BorderRadius.zero,
      disableMovingAnimation: true,
    );
  }
}

class _ShowcaseContent extends StatelessWidget {
  const _ShowcaseContent({
    required this.title,
    required this.description,
    required this.onNext,
    required this.onPrevious,
    required this.position,
  });

  final String title;
  final String description;
  final VoidCallback onNext;
  final VoidCallback onPrevious;
  final PagePosition position;

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: context.textStyles.textStyle16.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: context.textStyles.textStyle12.copyWith(
              color: AppColors.cTextLight,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: position == PagePosition.first
                ? MainAxisAlignment.end
                : MainAxisAlignment.spaceBetween,
            children: position.whenOr(
              first: () => [
                _TextButtonWidget(title: context.strings.next, onTap: onNext),
              ],
              last: () => [
                _TextButtonWidget(
                  title: context.strings.previous,
                  onTap: onPrevious,
                ),
                _TextButtonWidget(title: context.strings.close, onTap: onNext),
              ],
              orElse: () => [
                _TextButtonWidget(
                  title: context.strings.previous,
                  onTap: onPrevious,
                ),
                _TextButtonWidget(title: context.strings.next, onTap: onNext),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TextButtonWidget extends StatelessWidget {
  const _TextButtonWidget({required this.title, required this.onTap});

  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onTap,
      child: Text(title),
      style: TextButton.styleFrom(
        textStyle: context.textStyles.textStyle12.copyWith(
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
