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
  final _formKey = GlobalKey<FormState>();
  late CreateCountdownCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = CreateCountdownCubit();
  }

  @override
  void dispose() {
    _cubit.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _cubit,
      child: BlocBuilder<CreateCountdownCubit, CreateCountdownState>(
        builder: (context, state) {
          return ScaffoldWidget(
            appBar: AppBarWidget(
              title: context.strings.edit + ' ' + context.strings.countdown,
            ),
            body: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Title
                    ValueListenableBuilder<TextEditingController>(
                      valueListenable: _cubit.titleController,
                      builder: (context, controller, child) {
                        return InputTextWidget(
                          controller: controller,
                          hintText: context.strings.title,
                          textInputAction: TextInputAction.next,
                          autoValidateMode: AutovalidateMode.onUserInteraction,
                          validator: (value) =>
                              context.validator.validateEmptyField(
                                value,
                                context.strings.erTitleEmpty,
                              ),
                          prefixIcon: SvgPicture.asset(AppIcons.icEvent),
                        );
                      },
                    ),
                    const SizedBox(height: 14),
                    // Date & Time
                    ValueListenableBuilder<DateTime?>(
                      valueListenable: _cubit.selectedDate,
                      builder: (context, selectedDate, child) {
                        return DatePickerWidget(
                          selected: selectedDate,
                          hintText: context.strings.date,
                          onDateChange: (date) => _cubit.onDateChanged(date),
                        );
                      },
                    ),
                    const SizedBox(height: 14),
                    // Choose Layout
                    ValueListenableBuilder<String?>(
                      valueListenable: _cubit.selectedLayout,
                      builder: (context, selectedLayout, child) {
                        return CustomFormDropdownButton2<String>(
                          hint: context.strings.select + ' Layout',
                          value: selectedLayout,
                          dropdownItems: [
                            'Layout 1',
                            'Layout 2',
                          ],
                          // TODO: Replace with real layouts
                          onChanged: (val) => _cubit.onLayoutChanged(val),
                          itemBuilder: (item, _) => Text(item),
                          hintIcon: SvgPicture.asset(AppIcons.icCategory),
                        );
                      },
                    ),
                    const SizedBox(height: 14),
                    // Select Image
                    ValueListenableBuilder<String?>(
                      valueListenable: _cubit.selectedImage,
                      builder: (context, selectedImage, child) {
                        return GestureDetector(
                          onTap: () => _cubit.onSelectImage(context),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              vertical: 16,
                              horizontal: 12,
                            ),
                            decoration: BoxDecoration(
                              border: Border.all(color: AppColors.cDivider),
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.white,
                            ),
                            child: Row(
                              children: [
                                SvgPicture.asset(
                                  AppIcons.icEditCountdown,
                                  width: 22,
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  context.strings.selectImage,
                                  style: context.textStyles.textStyle16
                                      .copyWith(
                                        color: AppColors.cTextLight,
                                      ),
                                ),
                                const Spacer(),
                                if (selectedImage != null)
                                  Icon(
                                    Icons.check_circle,
                                    color: Theme.of(context).primaryColor,
                                  ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 18),
                    // Show in Widget
                    ValueListenableBuilder<bool>(
                      valueListenable: _cubit.showInWidget,
                      builder: (context, showInWidget, child) {
                        return Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(color: AppColors.cDivider),
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.white,
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  'Show in Widget',
                                  // TODO: Replace with localized string if available
                                  style: context.textStyles.textStyle16,
                                ),
                              ),
                              Switch(
                                value: showInWidget,
                                onChanged: (val) =>
                                    _cubit.onShowInWidgetChanged(val),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 12),
                    // Enable Notification
                    ValueListenableBuilder<bool>(
                      valueListenable: _cubit.enableNotification,
                      builder: (context, enableNotification, child) {
                        return Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(color: AppColors.cDivider),
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.white,
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  'Enable Notification',
                                  // TODO: Replace with localized string if available
                                  style: context.textStyles.textStyle16,
                                ),
                              ),
                              Switch(
                                value: enableNotification,
                                onChanged: (val) =>
                                    _cubit.onEnableNotificationChanged(val),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 32),
                    ButtonWidget.elevated(
                      text: context.strings.save,
                      onPressed: () => _cubit.onSave(context, _formKey),
                      autoResize: false,
                    ),
                    const SizedBox(height: 16),
                    Center(
                      child: TextButton.icon(
                        onPressed: () => _cubit.onDelete(context),
                        icon: Icon(Icons.delete, color: AppColors.cRed),
                        label: Text(
                          context.strings.delete +
                              ' ' +
                              context.strings.countdown,
                          style: context.textStyles.textStyle16.copyWith(
                            color: AppColors.cRed,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
