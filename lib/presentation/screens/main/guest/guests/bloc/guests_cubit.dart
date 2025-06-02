import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_contact_picker/flutter_native_contact_picker.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'guests_cubit.freezed.dart';

part 'guests_state.dart';

class GuestsCubit extends Cubit<GuestsState> {
  GuestsCubit() : super(const GuestsState.initial());

  Future<void> pickContact(BuildContext context) async {
    final picker = FlutterNativeContactPicker();
    final contact = await picker.selectContact();
    if (contact != null) {
      final firstName = _getFirstName(contact.fullName ?? '');
      final lastName = _getLastName(contact.fullName ?? '');

      CreateGuestRoutes(
        firstName: firstName,
        lastName: lastName,
      ).push<bool>(context);
    }
  }

  String _getFirstName(String fullName) {
    final parts = fullName.trim().split(RegExp(r'\s+'));
    return parts.isNotEmpty ? parts.first : '';
  }

  String _getLastName(String fullName) {
    final parts = fullName.trim().split(RegExp(r'\s+'));
    if (parts.length >= 2) {
      return parts.last;
    }
    return '';
  }
}
