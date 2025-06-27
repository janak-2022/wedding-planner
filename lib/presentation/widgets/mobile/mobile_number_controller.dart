import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class MobileController extends TextEditingController {
  CountryItem _country;

  MobileController({CountryItem? country, String? initialNumber})
    : _country = country ?? CountryItem.defaultCountry() {
    text = initialNumber?.trim() ?? '';
  }

  // Updates the country and phone codes
  void updateCountry({required CountryItem country}) {
    _country = country;
    notifyListeners();
  }

  // Retrieves the current country code
  String get countryCode => _country.code;

  // Sets the country code and triggers a listener update
  set countryCode(String countryCode) {
    _country = _country.copyWith(code: countryCode);
    notifyListeners(); // Notify listeners of the change
  }

  String get plusDialCode => '+$dialCode';

  // Retrieves the current phone code
  String get dialCode => _country.dialCode;

  // Sets the phone code and triggers a listener update
  set dialCode(String dialCode) {
    _country = _country.copyWith(dialCode: dialCode.replaceAll('+', ''));
    notifyListeners(); // Notify listeners of the change
  }

  // Retrieves the current country name
  String get countryName => _country.name;

  // Sets the country name and triggers a listener update
  set countryName(String countryName) {
    _country = _country.copyWith(name: countryName);
    notifyListeners(); // Notify listeners of the change
  }

  // Retrieves only the mobile number
  String get mobileNumber => text.trim();

  // Sets the mobile number and triggers a listener update
  set mobileNumber(String mobileNumber) {
    value = value.copyWith(
      text: mobileNumber,
      selection: TextSelection.collapsed(offset: mobileNumber.length),
    );
  }
}
