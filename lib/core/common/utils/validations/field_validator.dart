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

  String? validateNewPassword(String? password, String? newPassword) {
    if (newPassword == null || newPassword.isEmpty) {
      return _context.strings.erNewPasswordEmpty;
    }

    final regex = RegExp(
      r'^(?=.*?[A-Z])(?=(.*[a-z])+)(?=(.*\d)+)(?=(.*\W)+)(?!.*\s).{8,}$',
    );

    if (!regex.hasMatch(newPassword)) {
      return _context.strings.erPasswordInvalid;
    }

    if (password != null && password == newPassword) {
      return _context.strings.erNewPasswordSameAsOld;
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

    final regex = RegExp(r'^[1-9]\d{5,11}$');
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

  String? validateWeddingYear(String? value) {
    if (value == null || value.trim().isEmpty) {
      return _context.strings.erMarriageYearOtherEmpty;
    }

    final year = int.tryParse(value);
    final currentYear = DateTime.now().year;

    if (year == null || value.length != 4) {
      return _context.strings.erMarriageYearLengthInvalid;
    }

    if (year < currentYear) {
      return _context.strings.erMarriageYearPast;
    }

    if (year > currentYear + 9) {
      return _context.strings.erMarriageYearInvalid;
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
