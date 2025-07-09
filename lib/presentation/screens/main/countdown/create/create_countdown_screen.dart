import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class CreateCountdownScreen extends StatefulWidget {
  const CreateCountdownScreen({super.key});

  @override
  State<CreateCountdownScreen> createState() => _CreateCountdownScreenState();
}

class _CreateCountdownScreenState extends State<CreateCountdownScreen> {
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateCountdownCubit>();

    return BlocBuilder<CreateCountdownCubit, CreateCountdownState>(
      builder: (context, state) {
        return ScaffoldWidget(
          appBar: AppBarWidget(title: context.strings.createCountdown),
          bottomNavigationBar: _ButtonContainerWidget(),
          body: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Form(
              key: cubit.formKey,
              child: ValueListenableBuilder(
                valueListenable: cubit.data,
                child: InputTextWidget(
                  controller: cubit.title,
                  hintText: context.strings.title,
                  textInputAction: TextInputAction.done,
                  autoValidateMode: AutovalidateMode.onUserInteraction,
                  textCapitalization: TextCapitalization.words,
                  inputFormatters: [CapitalizeWordsFormatter()],
                  prefixIcon: SvgPicture.asset(AppIcons.icEvent),
                  validator: (value) => context.validator.validateEmptyField(
                    value,
                    context.strings.erTitleEmpty,
                  ),
                ),
                builder: (_, snapshot, child) {
                  return Column(
                    children: [
                      child ?? SizedBox.shrink(),
                      const SizedBox(height: 10),
                      DateTimePickerWidget(
                        key: snapshot.date != null
                            ? ValueKey(snapshot.date)
                            : null,
                        selected: snapshot.date,
                        hintText: context.strings.dateAndTime,
                        onDateTimeChanged: (dateTime) {
                          cubit.data.value = snapshot.copyWith(date: dateTime);
                        },
                        validator: (value) =>
                            context.validator.validateEmptyField(
                              value,
                              context.strings.erDateTimeEmpty,
                            ),
                      ),
                      const SizedBox(height: 10),
                      InputTextWidget(
                        key: snapshot.layout.isNotEmpty
                            ? ValueKey(snapshot.layout)
                            : null,
                        controller: TextEditingController(),
                        hintText: context.strings.chooseLayout,
                        prefixIcon: SvgPicture.asset(AppIcons.icLayout),
                        suffixIcon: snapshot.layout.isNotEmpty
                            ? Padding(
                                padding: EdgeInsets.symmetric(
                                  vertical: 12,
                                  horizontal: 12,
                                ),
                                child: ThemeIconWidget(
                                  icon: AppIcons.icCheckboxSelected,
                                ),
                              )
                            : SizedBox.shrink(),
                        autoValidateMode: AutovalidateMode.onUserInteraction,
                        validator: (_) => context.validator.validateEmptyField(
                          snapshot.layout,
                          context.strings.erLayoutTemplateEmpty,
                        ),
                        onTap: () {
                          final template = TemplateType.fromName(
                            snapshot.layout,
                          );
                          return cubit.onSelectTemplate(
                            context,
                            template: template,
                          );
                        },
                      ),
                      const SizedBox(height: 10),
                      InputTextWidget(
                        key: snapshot.cover.isNotEmpty
                            ? ValueKey(snapshot.cover)
                            : null,
                        controller: TextEditingController(),
                        hintText: context.strings.selectImage,
                        prefixIcon: SvgPicture.asset(
                          AppIcons.icImagePlaceholder,
                        ),
                        suffixIcon: snapshot.cover.isNotEmpty
                            ? Padding(
                                padding: EdgeInsets.symmetric(
                                  vertical: 12,
                                  horizontal: 12,
                                ),
                                child: ThemeIconWidget(
                                  icon: AppIcons.icCheckboxSelected,
                                ),
                              )
                            : SizedBox.shrink(),
                        autoValidateMode: AutovalidateMode.onUserInteraction,
                        validator: (_) => context.validator.validateEmptyField(
                          snapshot.cover,
                          context.strings.erLayoutCoverEmpty,
                        ),
                        onTap: () => cubit.onSelectImage(context),
                      ),
                      const SizedBox(height: 10),
                      InputTextWidget(
                        controller: TextEditingController(
                          text: context.strings.showInWidget,
                        ),
                        hintText: context.strings.selectImage,
                        suffixIcon: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: SwitchWidget(
                            value: snapshot.showInWidget,
                            onChanged: (value) {
                              cubit.data.value = snapshot.copyWith(
                                showInWidget: value,
                              );
                            },
                          ),
                        ),
                        onTap: () {},
                      ),
                      const SizedBox(height: 10),
                      InputTextWidget(
                        controller: TextEditingController(
                          text: context.strings.enableNotification,
                        ),
                        hintText: context.strings.enableNotification,
                        suffixIcon: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: SwitchWidget(
                            value: snapshot.enableNotification,
                            onChanged: (value) {
                              cubit.data.value = snapshot.copyWith(
                                enableNotification: value,
                              );
                            },
                          ),
                        ),
                        onTap: () {},
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ButtonContainerWidget extends StatelessWidget {
  const _ButtonContainerWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateCountdownCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.data,
      builder: (context, snapshot, _) {
        return BottomContainerWidget(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ButtonWidget.elevated(
                text: context.strings.save,
                autoResize: false,
                state: cubit.state.maybeWhen(
                  submit: () => ButtonState.loading,
                  orElse: () => ButtonState.enable,
                ),
                onPressed: () => cubit.onSaveCountdown(context),
              ),
              ...snapshot.id.isNotEmpty
                  ? [
                      const SizedBox(height: 16),
                      DeleteButtonWidget(
                        name: context.strings.deleteCountdown,
                        onTap: () => cubit.onDeleteCountdown(context),
                      ),
                    ]
                  : [],
            ],
          ),
        );
      },
    );
  }
}
