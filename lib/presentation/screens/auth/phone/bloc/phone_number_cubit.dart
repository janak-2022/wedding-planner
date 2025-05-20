import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'phone_number_cubit.freezed.dart';

part 'phone_number_state.dart';

class PhoneNumberCubit extends Cubit<PhoneNumberState> {
  PhoneNumberCubit() : super(const PhoneNumberState.initial());

  final formKey = GlobalKey<FormState>();

  final phone = MobileController(CountryItem.defaultCountry());

  void sendVerification(BuildContext context) {
    if (formKey.currentState?.validate() ?? false) {
      //PhoneNumberRoute().pushReplacement(context);
    }
  }
}
