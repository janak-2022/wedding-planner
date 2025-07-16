import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/core/common/index.dart';
import 'package:perfect_wedding_planner/index.dart';
import '../../../../widgets/scaffold_widget.dart';

class ContactUsScreen extends StatefulWidget {
  const ContactUsScreen({super.key});

  @override
  State<ContactUsScreen> createState() => _ContactUsScreenState();
}

class _ContactUsScreenState extends State<ContactUsScreen> {
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ContactUsCubit>();

    return ScaffoldWidget(
      backgroundColor: AppColors.cTabBackground,
      appBar: AppBarWidget(
        title: context.strings.contactUs,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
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
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  _HeaderWidget(),
                  const SizedBox(height: 24),
                  _NameWidget(),

                  const SizedBox(height: 10),
                  InputTextWidget(
                    controller: cubit.email,
                    hintText: context.strings.email,
                    keyboardType: TextInputType.name,
                    prefixIcon: SvgPicture.asset(AppIcons.icMail),
                    autoValidateMode: AutovalidateMode.onUserInteraction,
                    textInputAction: TextInputAction.next,
                    validator: (value) => context.validator.validateName(value),
                  ),

                  const SizedBox(height: 10),
                  MobileNumberInputWidget(
                    controller: cubit.phone,
                    validator: (value) =>
                        context.validator.validatePhoneNumber(value),
                  ),
                  const SizedBox(height: 10),
                  InputTextWidget(
                    controller: cubit.description,
                    hintText: context.strings.writeYourMessage,
                    maxLines: 5,
                    maxLength: 400,
                    autoValidateMode: AutovalidateMode.onUserInteraction,
                    validator: (value) => context.validator.validateEmptyField(
                      value,
                      context.strings.erEventNoteEmpty,
                    ),
                  ),
                  const SizedBox(height: 16),
                  AttachmentWidget(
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
                  ButtonWidget(
                    autoResize: false,
                    text: context.strings.sendMessage,
                    onPressed: () {},
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeaderWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.greenPrimary.withAlpha(50),
        borderRadius: BorderRadius.circular(12),
      ),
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
          SvgPicture.asset(
            AppIcons.icDrawerAppLogo,
            height: 62,
          ),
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
  const _NameWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ContactUsCubit>();

    return Row(
      children: [
        Expanded(
          child: InputTextWidget(
            controller: cubit.firstName,
            hintText: context.strings.firstName,
            keyboardType: TextInputType.name,
            prefixIcon: SvgPicture.asset(AppIcons.icPersonMale),
            autoValidateMode: AutovalidateMode.onUserInteraction,
            textInputAction: TextInputAction.next,
            validator: (value) => context.validator.validateName(value),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: InputTextWidget(
            controller: cubit.lastName,
            hintText: context.strings.lastName,
            keyboardType: TextInputType.name,
            prefixIcon: SvgPicture.asset(AppIcons.icPersonMale),
            autoValidateMode: AutovalidateMode.onUserInteraction,
            textInputAction: TextInputAction.next,
            validator: (value) => context.validator.validateName(value),
          ),
        ),
      ],
    );
  }
}
