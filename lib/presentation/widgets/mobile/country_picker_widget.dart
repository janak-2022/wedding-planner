import 'package:country_picker/country_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class CountryPickerWidget extends StatelessWidget {
  const CountryPickerWidget({
    super.key,
    required this.controller,
    this.validator,
    this.enabled = true,
  });

  final bool enabled;
  final MobileController controller;
  final FormFieldValidator<String>? validator;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: controller,
      builder: (context, snapshot, widget) {
        return InkWell(
          splashColor: Colors.transparent,
          onTap: () => enabled ? _showCountryPickerDialog(context) : null,
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 13.5, horizontal: 14),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.cDivider, width: 1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _CountryFlagWidget(countryCode: controller.countryCode),
                SizedBox(width: 5),
                Text(
                  controller.plusDialCode,
                  style: context.textStyles.textStyle16.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showCountryPickerDialog(BuildContext context) {
    showCountryPicker(
      context: context,
      showPhoneCode: true,
      useSafeArea: true,
      favorite: kDebugMode
          ? [CountryItem.defaultCountry().code, 'IN']
          : [CountryItem.defaultCountry().code],
      countryListTheme: CountryListThemeData(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
        textStyle: context.textStyles.textStyle16.copyWith(
          fontWeight: FontWeight.w500,
          color: AppColors.cTextDark,
        ),
        searchTextStyle: context.textStyles.textStyle16.copyWith(
          fontWeight: FontWeight.w500,
          color: AppColors.cTextDark,
        ),
        inputDecoration: InputDecoration(
          counterText: '',
          hintText: context.strings.searchHere,
          prefixIcon: Icon(Icons.search_rounded),
          hintStyle: context.textStyles.textStyle16.copyWith(
            fontWeight: FontWeight.w500,
            color: AppColors.cTextLight,
          ),
        ),
      ),
      onSelect: (Country value) {
        controller.updateCountry(
          country: CountryItem(
            name: value.name,
            code: value.countryCode,
            dialCode: value.phoneCode,
          ),
        );
      },
    );
  }
}

class _CountryFlagWidget extends StatelessWidget {
  final String countryCode;

  const _CountryFlagWidget({required this.countryCode});

  String _countryCodeToEmoji(String countryCode) {
    final int firstLetter = countryCode.codeUnitAt(0) - 0x41 + 0x1F1E6;
    final int secondLetter = countryCode.codeUnitAt(1) - 0x41 + 0x1F1E6;
    return String.fromCharCode(firstLetter) + String.fromCharCode(secondLetter);
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      _countryCodeToEmoji(countryCode),
      style: context.textStyles.textStyle28.copyWith(height: 0.5),
    );
  }
}
