import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'contact_us_cubit.freezed.dart';
part 'contact_us_state.dart';

class ContactUsCubit extends Cubit<ContactUsState> {
  ContactUsCubit() : super(const ContactUsState.initial());

  final formKey = GlobalKey<FormState>();

  final firstName = TextEditingController();
  final lastName = TextEditingController();
  final phone = MobileController();
  final email = TextEditingController();
  final description = TextEditingController();
  final attachments = ValueNotifier<List<String>>([]);

  Future<void> onSendMessage() async {
    if (formKey.currentState?.validate() ?? false) {}
  }
}
