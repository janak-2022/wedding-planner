import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class MobileNumberInputWidget extends StatelessWidget {
  const MobileNumberInputWidget({
    super.key,
    required this.controller,
    this.enabled = true,
    this.validator,
  });

  final bool enabled;
  final MobileController controller;
  final FormFieldValidator<String>? validator;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CountryPickerWidget(controller: controller, enabled: enabled),
        const SizedBox(width: 10),
        Expanded(
          child: InputTextWidget(
            controller: controller,
            hintText: context.strings.phoneNumber,
            keyboardType: TextInputType.phone,
            textInputAction: TextInputAction.next,
            enabled: enabled,
            maxLength: 12,
            autoValidateMode: AutovalidateMode.onUserInteraction,
            validator: validator,
          ),
        ),
      ],
    );
  }
}
