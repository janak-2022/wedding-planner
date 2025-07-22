import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class SubmitFeedbackScreen extends StatelessWidget {
  const SubmitFeedbackScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SubmitFeedbackCubit>();

    return ScaffoldWidget(
      appBar: AppBarWidget(title: context.strings.submitFeedback),
      body: BlocBuilder<SubmitFeedbackCubit, SubmitFeedbackState>(
        builder: (context, state) {
          return SingleChildScrollView(
            child: Form(
              key: cubit.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Text(
                      context.strings.submitFeedbackDetails,
                      style: context.textStyles.textStyle14.copyWith(
                        color: AppColors.cTextLight,
                      ),
                    ),
                  ),
                  Divider(thickness: 4, height: 4),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _QuestionDetailsWidget(
                          title: context.strings.submitFeedbackTitle,
                          items: [
                            'Option 1',
                            'Option 2',
                            'Option 3',
                            'Option 4',
                            'Option 5',
                          ],
                          valueNotifier: cubit.question1,
                        ),
                        SizedBox(height: 16),
                        _QuestionDetailsWidget(
                          title: context.strings.submitFeedbackModule,
                          items: [
                            'Option 1',
                            'Option 2',
                            'Option 3',
                            'Option 4',
                            'Option 5',
                          ],
                          valueNotifier: cubit.question2,
                        ),
                        const SizedBox(height: 16),
                        _DescriptionWidget(),
                        const SizedBox(height: 60),
                        FooterLogoContent(),
                        const SizedBox(height: 26),
                        ButtonWidget(
                          autoResize: false,
                          text: context.strings.submitFeedback,
                          state: cubit.state.maybeWhen(
                            loading: () => ButtonState.loading,
                            orElse: () => ButtonState.enable,
                          ),
                          onPressed: () => cubit.onSubmitFeedback(context),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _QuestionDetailsWidget extends StatelessWidget {
  const _QuestionDetailsWidget({
    required this.title,
    required this.items,
    required this.valueNotifier,
  });

  final String title;
  final List<String> items;
  final ValueNotifier<String?> valueNotifier;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: context.textStyles.textStyle16.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 10),
        ValueListenableBuilder(
          valueListenable: valueNotifier,
          builder: (context, snapshot, _) {
            return CustomFormDropdownButton2<String>(
              hint: context.strings.select,
              value: snapshot,
              dropdownItems: items,
              onChanged: (value) => valueNotifier.value = value,
              validator: (value) => context.validator.validateEmptyField(
                value,
                context.strings.erSelectOptionEmpty,
              ),
              itemBuilder: (item, index) {
                return Row(
                  children: [
                    Text(item, style: context.textStyles.textStyle16),
                  ],
                );
              },
              selectedItemBuilder: (item, index) {
                return Row(
                  children: [
                    Text(item, style: context.textStyles.textStyle16),
                  ],
                );
              },
            );
          },
        ),
      ],
    );
  }
}

class _DescriptionWidget extends StatelessWidget {
  const _DescriptionWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SubmitFeedbackCubit>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.strings.tellUsMore,
          style: context.textStyles.textStyle16.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 10),
        InputTextWidget(
          controller: cubit.description,
          hintText: context.strings.description,
          maxLines: 5,
          maxLength: 400,
          autoValidateMode: AutovalidateMode.onUserInteraction,
          validator: (value) => context.validator.validateEmptyField(
            value,
            context.strings.erDescriptionEmpty,
          ),
        ),
      ],
    );
  }
}
