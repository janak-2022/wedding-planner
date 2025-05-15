import 'package:flutter/material.dart';

class Validator {
  static Validator? _instance;
  late BuildContext _context;

  Validator._internal();

  factory Validator(BuildContext context) {
    _instance ??= Validator._internal();
    _instance!._context = context;
    return _instance!;
  }

  String? validateEmail(String? email) {
    /*if (email == null || email.isEmpty) {
      return _context.strings.erEmailEmpty;
    }

    final regex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zAZ0-9.-]+\.[a-zA-Z]{2,}$');
    if (!regex.hasMatch(email)) {
      return _context.strings.erEmailInvalid;
    }*/
    return null;
  }

  String? validatePassword(String? password) {
    /*if (password == null || password.isEmpty) {
      return _context.strings.erPasswordEmpty;
    }

    final regex = RegExp(
      r'^(?=.*?[A-Z])(?=(.*[a-z])+)(?=(.*\d)+)(?=(.*\W)+)(?!.*\s).{8,}$',
    );
    if (!regex.hasMatch(password)) {
      return _context.strings.erPasswordInvalid;
    }*/
    return null;
  }

}
