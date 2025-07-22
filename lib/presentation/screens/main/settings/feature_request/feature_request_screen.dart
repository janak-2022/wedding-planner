import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class FeatureRequestScreen extends StatelessWidget {
  const FeatureRequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<FeatureRequestCubit>();

    return ScaffoldWidget(
      appBar: AppBarWidget(title: context.strings.featureRequest),
      body: SingleChildScrollView(
        child: Form(
          key: cubit.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _HeaderWidget(),
              Divider(thickness: 4, height: 4),
              _QuestionsWidget(),
              _BottomButtonsWidget(),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeaderWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Image.asset(AppImages.imgFeatureRequest),
          const SizedBox(height: 16),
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

class _QuestionsWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<FeatureRequestCubit>();

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.strings.featureRequestQue1,
            style: context.textStyles.textStyle16.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 10),
          InputTextWidget(
            controller: cubit.title,
            hintText: context.strings.description,
            maxLines: 3,
            maxLength: 200,
            autoValidateMode: AutovalidateMode.onUserInteraction,
            validator: (value) => context.validator.validateEmptyField(
              value,
              context.strings.erDescriptionEmpty,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            context.strings.featureRequestQue2,
            style: context.textStyles.textStyle16.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 10),
          InputTextWidget(
            controller: cubit.description,
            hintText: context.strings.description,
            maxLines: 3,
            maxLength: 200,
            autoValidateMode: AutovalidateMode.onUserInteraction,
            validator: (value) => context.validator.validateEmptyField(
              value,
              context.strings.erDescriptionEmpty,
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomButtonsWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<FeatureRequestCubit>();

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: ButtonWidget.outline(
              text: context.strings.clear,
              state: cubit.state.maybeWhen(
                loading: () => ButtonState.disable,
                orElse: () => ButtonState.enable,
              ),
              onPressed: () {
                cubit.title.clear();
                cubit.description.clear();
              },
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: ButtonWidget.elevated(
              text: context.strings.submit,
              state: cubit.state.maybeWhen(
                loading: () => ButtonState.loading,
                orElse: () => ButtonState.enable,
              ),
              onPressed: () => cubit.onSubmitFeatureQuestion(context),
            ),
          ),
        ],
      ),
    );
  }
}
