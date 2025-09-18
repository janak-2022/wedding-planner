import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class CreateCountdownScreen extends StatefulWidget {
  const CreateCountdownScreen({super.key});

  @override
  State<CreateCountdownScreen> createState() => _CreateCountdownScreenState();
}

class _CreateCountdownScreenState extends State<CreateCountdownScreen> {
  @override
  void initState() {
    super.initState();
    context.read<CreateCountdownCubit>().init(context);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateCountdownCubit>();

    return BlocBuilder<CreateCountdownCubit, CreateCountdownState>(
      builder: (context, state) {
        return ScaffoldWidget(
          appBar: AppBarWidget(
            title: cubit.data.value.id.isNotEmpty
                ? context.strings.editCountdown
                : context.strings.createCountdown,
            onBack: () async {
              /*final result = await showSaveConfirmationAlert(context);
              if (result == true) {
                cubit.onSaveCountdown(context);
              } else if (result == false) {
                context.pop();
              }*/
              cubit.onSaveCountdown(context);
            },
            actions: [
              IconButton(
                icon: Icon(Icons.close_rounded),
                style: IconButton.styleFrom(minimumSize: const Size(40, 40)),
                onPressed: () => context.pop(),
              ),
            ],
          ),
          bottomNavigationBar: state.maybeWhen(
            loading: () => SizedBox.shrink(),
            orElse: () => _ButtonContainerWidget(),
          ),
          body: state.maybeWhen(
            loading: () => Center(child: LoadingWidget()),
            orElse: () => SingleChildScrollView(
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
                        _DateTimeWidget(date: snapshot.date),
                        const SizedBox(height: 10),
                        _LayoutWidget(layout: snapshot.layout),
                        const SizedBox(height: 10),
                        _AttachmentWidget(cover: snapshot.cover),
                        const SizedBox(height: 10),
                        InputTextWidget(
                          controller: TextEditingController(
                            text: context.strings.showOnDashboard,
                          ),
                          hintText: context.strings.showOnDashboard,
                          suffixIcon: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: SwitchWidget(
                              value: snapshot.dashboard,
                              onChanged: (value) {
                                cubit.data.value = snapshot.copyWith(
                                  dashboard: value,
                                );
                              },
                            ),
                          ),
                          onTap: () {},
                        ),
                        const SizedBox(height: 10),
                        InputTextWidget(
                          controller: TextEditingController(
                            text: context.strings.showInWidget,
                          ),
                          hintText: context.strings.showInWidget,
                          suffixIcon: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: SwitchWidget(
                              value: snapshot.widget,
                              onChanged: (value) async {
                                cubit.data.value = snapshot.copyWith(
                                  widget: value,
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
                              value: snapshot.notification,
                              onChanged: (value) {
                                cubit.data.value = snapshot.copyWith(
                                  notification: value,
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
          ),
        );
      },
    );
  }
}

class _DateTimeWidget extends StatelessWidget {
  const _DateTimeWidget({this.date});

  final DateTime? date;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateCountdownCubit>();

    return DateTimePickerWidget(
      selected: date,
      hintText: context.strings.dateAndTime,
      onDateTimeChanged: (dateTime) {
        cubit.data.value = cubit.data.value.copyWith(date: dateTime);
      },
      validator: (value) => context.validator.validateEmptyField(
        value,
        context.strings.erDateTimeEmpty,
      ),
    );
  }
}

class _LayoutWidget extends StatelessWidget {
  const _LayoutWidget({required this.layout});

  final TemplateType layout;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateCountdownCubit>();

    return InputTextWidget(
      key: layout != TemplateType.none ? ValueKey(layout) : null,
      controller: TextEditingController(),
      hintText: context.strings.chooseLayout,
      prefixIcon: SvgPicture.asset(AppIcons.icLayout),
      suffixIcon: layout != TemplateType.none
          ? Padding(
              padding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
              child: ThemeIconWidget(icon: AppIcons.icCheckboxSelected),
            )
          : SizedBox.shrink(),
      autoValidateMode: AutovalidateMode.onUserInteraction,
      validator: (_) => context.validator.validateEmptyField(
        layout.name,
        context.strings.erLayoutTemplateEmpty,
      ),
      onTap: () => cubit.onSelectTemplate(
        context,
        template: TemplateType.fromName(layout.name),
      ),
    );
  }
}

class _AttachmentWidget extends StatelessWidget {
  const _AttachmentWidget({required this.cover});

  final String cover;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateCountdownCubit>();

    return InputTextWidget(
      key: cover.isNotEmpty ? ValueKey(cover) : null,
      controller: TextEditingController(),
      hintText: context.strings.selectImage,
      prefixIcon: SvgPicture.asset(AppIcons.icImagePlaceholder),
      suffixIcon: cover.isNotEmpty
          ? Padding(
              padding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
              child: ThemeIconWidget(icon: AppIcons.icCheckboxSelected),
            )
          : SizedBox.shrink(),
      autoValidateMode: AutovalidateMode.onUserInteraction,
      validator: (_) => context.validator.validateEmptyField(
        cover,
        context.strings.erLayoutCoverEmpty,
      ),
      onTap: () => cubit.onSelectImage(context, cover),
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
