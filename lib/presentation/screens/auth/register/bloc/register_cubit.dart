import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'register_cubit.freezed.dart';
part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit() : super(const RegisterState.initial());

  final formKey = GlobalKey<FormState>();

  final phone = MobileController(CountryItem.defaultCountry());
  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  final conPassword = TextEditingController();
  final invitationCode = TextEditingController();

  void register(BuildContext context) {
    /*if (formKey.currentState?.validate() ?? false) {}*/
    PhoneNumberRoute().pushReplacement(context);
  }

  void sendVerification(BuildContext context) {
    if (formKey.currentState?.validate() ?? false) {
      //PhoneNumberRoute().pushReplacement(context);
    }
  }
}
