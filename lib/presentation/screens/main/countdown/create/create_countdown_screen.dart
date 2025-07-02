import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class CreateCountdownScreen extends StatefulWidget {
  const CreateCountdownScreen({super.key});

  @override
  State<CreateCountdownScreen> createState() => _CreateCountdownScreenState();
}

class _CreateCountdownScreenState extends State<CreateCountdownScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  DateTime? _selectedDate;
  String? _selectedLayout;
  String? _selectedImage;
  bool _showInWidget = true;
  bool _enableNotification = true;

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
              InputTextWidget(
                controller: _titleController,
                hintText: context.strings.title,
                textInputAction: TextInputAction.next,
                autoValidateMode: AutovalidateMode.onUserInteraction,
                validator: (value) => context.validator.validateEmptyField(
                  value,
                  context.strings.erTitleEmpty,
                ),
                prefixIcon: SvgPicture.asset(AppIcons.icCalendar),
              ),
              const SizedBox(height: 14),
              // Date & Time
              DatePickerWidget(
                selected: _selectedDate,
                hintText: context.strings.date,
                onDateChange: (date) => setState(() => _selectedDate = date),
              ),
              const SizedBox(height: 14),
              // Choose Layout
              CustomFormDropdownButton2<String>(
                hint: context.strings.select + ' Layout',
                value: _selectedLayout,
                dropdownItems: [
                  'Layout 1',
                  'Layout 2',
                ],
                // TODO: Replace with real layouts
                onChanged: (val) => setState(() => _selectedLayout = val),
                itemBuilder: (item, _) => Text(item),
                hintIcon: SvgPicture.asset(AppIcons.icCategory),
              ),
              const SizedBox(height: 14),
              // Select Image
              GestureDetector(
                onTap: () async {
                  final type = await showImagePick(context);
                  // TODO: Handle image picking logic
                },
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
                      SvgPicture.asset(AppIcons.icEditCountdown, width: 22),
                      const SizedBox(width: 10),
                      Text(
                        context.strings.selectImage,
                        style: context.textStyles.textStyle16.copyWith(
                          color: AppColors.cTextLight,
                        ),
                      ),
                      const Spacer(),
                      if (_selectedImage != null)
                        Icon(
                          Icons.check_circle,
                          color: Theme.of(context).primaryColor,
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),
              // Show in Widget
              Container(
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
                    CupertinoSwitch(
                      value: _showInWidget,
                      onChanged: (val) => setState(() => _showInWidget = val),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              // Enable Notification
              Container(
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
                    CupertinoSwitch(
                      value: _enableNotification,
                      onChanged: (val) =>
                          setState(() => _enableNotification = val),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              ButtonWidget.elevated(
                text: context.strings.save,
                onPressed: () {
                  if (_formKey.currentState?.validate() ?? false) {
                    // TODO: Save logic
                  }
                },
                autoResize: false,
              ),
              const SizedBox(height: 16),
              Center(
                child: TextButton.icon(
                  onPressed: () {
                    // TODO: Delete logic
                  },
                  icon: Icon(Icons.delete, color: AppColors.cRed),
                  label: Text(
                    context.strings.delete + ' ' + context.strings.countdown,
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
  }
}
