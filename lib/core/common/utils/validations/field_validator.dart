import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/core/index.dart';

class Validator {
  static Validator? _instance;
  late BuildContext _context;

  Validator._internal();

  factory Validator(BuildContext context) {
    _instance ??= Validator._internal();
    _instance!._context = context;
    return _instance!;
  }

  String? validateName(String? name) {
    if (name == null || name.isEmpty) {
      return _context.strings.erNameEmpty;
    }
    return null;
  }

  String? validateEmail(String? email) {
    if (email == null || email.isEmpty) {
      return _context.strings.erEmailEmpty;
    }

    final regex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zAZ0-9.-]+\.[a-zA-Z]{2,}$');
    if (!regex.hasMatch(email)) {
      return _context.strings.erEmailInvalid;
    }
    return null;
  }

  String? validatePassword(String? password) {
    if (password == null || password.isEmpty) {
      return _context.strings.erPasswordEmpty;
    }

    final regex = RegExp(
      r'^(?=.*?[A-Z])(?=(.*[a-z])+)(?=(.*\d)+)(?=(.*\W)+)(?!.*\s).{8,}$',
    );
    if (!regex.hasMatch(password)) {
      return _context.strings.erPasswordInvalid;
    }
    return null;
  }

  String? validateConfirmPassword(String? password, String? confirmPassword) {
    if (confirmPassword == null || confirmPassword.isEmpty) {
      return _context.strings.erConfirmPasswordEmpty;
    }

    if (password != confirmPassword) {
      return _context.strings.erPasswordNotMatch;
    }
    return null;
  }

  String? validatePhoneNumber(String? phoneNumber) {
    if (phoneNumber == null || phoneNumber.isEmpty) {
      return _context.strings.erPhoneNumberEmpty;
    }

    final regex = RegExp(r'^\+?[1-9]\d{1,14}$');
    if (!regex.hasMatch(phoneNumber)) {
      return _context.strings.erPhoneNumberInvalid;
    }
    return null;
  }

  String? validateBudget(String? budget) {
    if (budget == null || budget.isEmpty) {
      return _context.strings.erAmountEmpty;
    }

    final amount = int.tryParse(budget) ?? 0;
    if (!(amount > 0)) {
      return _context.strings.erAmountInvalid;
    }

    return null;
  }

  String? validateEmptyField(String? value, String validationMsg) {
    if (value == null || value.isEmpty) {
      return validationMsg;
    }
    return null;
  }
}
