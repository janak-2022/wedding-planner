import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class ContactUsScreen extends StatelessWidget {
  const ContactUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ContactUsCubit>();

    return ScaffoldWidget(
      backgroundColor: AppColors.cTabBackground,
      appBar: AppBarWidget(title: context.strings.contactUs),
      body: BlocBuilder<ContactUsCubit, ContactUsState>(
        builder: (context, state) {
          return SingleChildScrollView(
            padding: EdgeInsets.all(20),
            child: Form(
              key: cubit.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.strings.anyQuestionOrRemarks,
                    style: context.textStyles.textStyle28.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ContainerWidget(
                    padding: const EdgeInsets.all(16),
                    background: Colors.white,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _HeaderWidget(),
                        const SizedBox(height: 16),
                        _NameWidget(),
                        const SizedBox(height: 16),
                        InputTextWidget(
                          controller: cubit.email,
                          hintText: context.strings.email,
                          keyboardType: TextInputType.emailAddress,
                          prefixIcon: SvgPicture.asset(AppIcons.icMail),
                          autoValidateMode: AutovalidateMode.onUserInteraction,
                          textInputAction: TextInputAction.next,
                          validator: (value) =>
                              context.validator.validateEmail(value),
                        ),
                        const SizedBox(height: 16),
                        MobileNumberInputWidget(
                          controller: cubit.phone,
                          validator: (value) =>
                              context.validator.validatePhoneNumber(value),
                        ),
                        const SizedBox(height: 16),
                        InputTextWidget(
                          controller: cubit.subject,
                          hintText: context.strings.subject,
                          autoValidateMode: AutovalidateMode.onUserInteraction,
                          textInputAction: TextInputAction.next,
                          validator: (value) =>
                              context.validator.validateEmptyField(
                                value,
                                context.strings.erSubjectEmpty,
                              ),
                        ),
                        const SizedBox(height: 16),
                        InputTextWidget(
                          controller: cubit.description,
                          hintText: context.strings.writeYourMessage,
                          maxLines: 5,
                          maxLength: 400,
                          autoValidateMode: AutovalidateMode.onUserInteraction,
                          validator: (value) =>
                              context.validator.validateEmptyField(
                                value,
                                context.strings.erMessageEmpty,
                              ),
                        ),
                        const SizedBox(height: 16),
                        AttachmentWidget(
                          allowedPDF: true,
                          attachments: cubit.attachments,
                          foregroundColor: Theme.of(context).primaryColorDark,
                          onDelete: (String value, int index) {
                            if (value.isLocalFile) {
                              final items = [...cubit.attachments.value];
                              cubit.attachments.value = items..removeAt(index);
                            }
                          },
                        ),
                        const SizedBox(height: 36),
                        ButtonWidget.elevated(
                          autoResize: false,
                          text: context.strings.sendMessage,
                          state: cubit.state.maybeWhen(
                            loading: () => ButtonState.loading,
                            orElse: () => ButtonState.enable,
                          ),
                          onPressed: () => cubit.onCreateTicket(context),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _HeaderWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      background: AppColors.greenPrimary.withAlpha(50),
      child: Column(
        children: [
          Text(
            context.strings.contactInformation,
            style: context.textStyles.textStyle16.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            context.strings.saySomethingToUs,
            style: context.textStyles.textStyle12,
          ),
          const SizedBox(height: 16),
          SvgPicture.asset(AppIcons.icDrawerAppLogo, height: 62),
          const SizedBox(height: 8),
          Text(
            context.strings.weddingEmail,
            style: context.textStyles.textStyle12,
          ),
        ],
      ),
    );
  }
}

class _NameWidget extends StatelessWidget {
  const _NameWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ContactUsCubit>();

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: InputTextWidget(
            controller: cubit.firstName,
            hintText: context.strings.firstName,
            keyboardType: TextInputType.name,
            prefixIcon: SvgPicture.asset(AppIcons.icPersonMale),
            textInputAction: TextInputAction.next,
            autoValidateMode: AutovalidateMode.onUserInteraction,
            textCapitalization: TextCapitalization.words,
            inputFormatters: [CapitalizeWordsFormatter()],
            validator: (value) => context.validator.validateEmptyField(
              value,
              context.strings.erFirstNameEmpty,
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: InputTextWidget(
            controller: cubit.lastName,
            hintText: context.strings.lastName,
            keyboardType: TextInputType.name,
            prefixIcon: SvgPicture.asset(AppIcons.icPersonMale),
            textInputAction: TextInputAction.next,
            autoValidateMode: AutovalidateMode.onUserInteraction,
            textCapitalization: TextCapitalization.words,
            inputFormatters: [CapitalizeWordsFormatter()],
            validator: (value) => context.validator.validateEmptyField(
              value,
              context.strings.erLastNameEmpty,
            ),
          ),
        ),
      ],
    );
  }
}
