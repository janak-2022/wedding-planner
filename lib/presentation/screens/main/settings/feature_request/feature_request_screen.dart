import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class FeatureRequestScreen extends StatelessWidget {
  const FeatureRequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<FeatureRequestCubit>();
    return ScaffoldWidget(
      appBar: AppBarWidget(
        title: context.strings.featureRequest,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _HeaderWidget(),
            const SizedBox(height: 20),
            Container(
              color: AppColors.cTabBackground,
              height: 5,
            ),
            _QuestionWidget(),
            _BottomButtonsWidget(),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _HeaderWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        children: [
          Image.asset(AppImages.imgFeatureRequest),
          const SizedBox(height: 10),
          Text(
            context.strings.featureRequestDesc,
            style: context.textStyles.textStyle14.copyWith(
              color: AppColors.cTextLight,
            ),
          ),
        ],
      ),
    );
  }
}

class _QuestionWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<FeatureRequestCubit>();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          Text(
            context.strings.featureRequestQue1,
            style: context.textStyles.textStyle16.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 10),
          InputTextWidget(
            controller: cubit.featureRequestQue1,
            hintText: context.strings.description,
            maxLines: 3,
            maxLength: 200,
            autoValidateMode: AutovalidateMode.onUserInteraction,
          ),
          const SizedBox(height: 10),
          Text(
            context.strings.featureRequestQue2,
            style: context.textStyles.textStyle16.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 10),
          InputTextWidget(
            controller: cubit.featureRequestQue2,
            hintText: context.strings.description,
            maxLines: 3,
            maxLength: 200,
            autoValidateMode: AutovalidateMode.onUserInteraction,
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _BottomButtonsWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: ButtonWidget(
              text: context.strings.clear,
              type: ButtonType.outline,
              onPressed: () {},
            ),
          ),
          const SizedBox(width: 10),

          Expanded(
            child: ButtonWidget(text: context.strings.submit, onPressed: () {}),
          ),
        ],
      ),
    );
  }
}
