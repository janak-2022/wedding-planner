import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'contact_us_cubit.freezed.dart';
part 'contact_us_state.dart';

class ContactUsCubit extends Cubit<ContactUsState> {
  ContactUsCubit(this._contactUsUC)
      : super(const ContactUsState.initial());

  final ContactUsUC _contactUsUC;

  final formKey = GlobalKey<FormState>();

  final firstName = TextEditingController();
  final lastName = TextEditingController();
  final phone = MobileController();
  final email = TextEditingController();
  final subject = TextEditingController();
  final description = TextEditingController();
  final attachments = ValueNotifier<List<String>>([]);

  Future<void> onCreateTicket(BuildContext context) async {
    if (formKey.currentState?.validate() ?? false) {
      emit(const ContactUsState.loading());

      final images = this.attachments.value
          .where((e) => e.isImageFile())
          .toList();

      final documents = this.attachments.value
          .where((e) => e.isPdfFile())
          .toList();

      final params = ContactUsParams(
        firstName: firstName.text.trim(),
        lastName: lastName.text.trim(),
        email: email.text.trim(),
        mobile: phone.mobileNumber,
        countryDialCode: phone.plusDialCode,
        subject: subject.text.trim(),
        message: description.text.trim(),
        attachments: images.isNotEmpty ? images : null,
        documents: documents.isNotEmpty ? documents : null,
      );

      (await _contactUsUC(params)).fold(
        (error) {
          error.message.showSnackBar();
          emit(ContactUsState.failed());
        },
        (response) {
          response.message.showToast();
          emit(const ContactUsState.success());
          context.pop();
        },
      );
    }
  }
}
