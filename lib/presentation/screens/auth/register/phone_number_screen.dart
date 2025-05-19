import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class PhoneNumberScreen extends StatelessWidget {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<RegisterCubit>();

    return ScaffoldWidget(
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(15),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.strings.verifyYourPhoneNumber,
                      style: context.textStyles.textStyle28.copyWith(
                          fontWeight: FontWeight.w600
                      ),
                    ),
                    SizedBox(height: 15),
                    Text(
                      context.strings.weWillSendYourCodeItHelpsKeepYourAccountSecure,
                      style: context.textStyles.textStyle14,
                    ),
                    SizedBox(height: 15),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(8)),
                            border: Border.all(color: AppColors.cDivider, width: 1)
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(14),
                            child: Text("🇩🇪 +49"),
                          ),
                        ),
                        SizedBox(width: 15,),
                        Expanded(
                          child: InputTextWidget(
                            controller: cubit.phoneNumberController,
                            hintText: context.strings.phoneNumber,
                            autoValidateMode: AutovalidateMode.onUserInteraction,
                            keyboardType: TextInputType.phone,
                            validator: (value) {
                              return context.validator.validatePhoneNumber(value);
                            },
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 15),
                    Text(
                      context.strings.alreadyHaveAnAccount,
                      style: context.textStyles.textStyle15.copyWith(fontWeight: FontWeight.w500),
                    ),
                    TextButton(
                      style: TextButton.styleFrom(
                          minimumSize: Size.zero,
                          padding: EdgeInsets.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap),
                      onPressed: () {}, child: Text(
                      context.strings.login,
                      style: context.textStyles.textStyle15.copyWith(fontWeight: FontWeight.w600, color: AppColors.greenPrimary),
                    ),)
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(15),
            child: ButtonWidget(text: context.strings.continueTxt, onPressed: () {
              if (_formKey.currentState!.validate()) {

              }
            }, autoResize: false,),
          ),
        ],
      ),
    );
  }
}