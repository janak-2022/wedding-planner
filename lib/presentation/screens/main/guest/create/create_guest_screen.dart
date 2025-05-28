import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class CreateGuestScreen extends StatelessWidget {
  const CreateGuestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScaffoldWidget(
      appBar: AppBarWidget(
        title: context.strings.addGuest,
        onFilterMenuTap: () {},
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 400),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _GuestNameWidget(),
                  SizedBox(height: 16),
                  GuestInvitationTabsWidget(),
                  SizedBox(height: 10),
                  GuestDetailsWidget(),
                  SizedBox(height: 10),
                  TagsWidget(
                    borderColor: AppColors.bluePrimary,
                    foregroundColor: AppColors.cTextBlue,
                  ),
                  SizedBox(height: 10),
                  ButtonWidget.elevated(
                    prefixIcon: Icon(
                      Icons.add_circle_outline_rounded,
                      size: 24,
                    ),
                    text: context.strings.addCompanion,
                    onPressed: () {},
                  ),
                  SizedBox(height: 10),
                  GuestRelationshipsWidget(),
                  SizedBox(height: 10),
                  _GuestAddressWidget(),
                  SizedBox(height: 10),
                  _GuestNotesWidget(),
                  SizedBox(height: 10),
                  GuestAccommodationsWidget(),
                  SizedBox(height: 10),
                  DashButtonWidget(
                    autoResize: false,
                    text: context.strings.addNewField,
                    prefixIcon: Icon(
                      Icons.add_circle_outline_rounded,
                      size: 24,
                    ),
                    foregroundColor: AppColors.cTextBlue,
                    onPressed: () {},
                  ),
                  SizedBox(height: 10),
                  GuestGiftWidget(),
                  SizedBox(height: 10),
                  _AttachmentWidget(),
                  SizedBox(height: 32),
                  ButtonWidget.elevated(
                    text: context.strings.add,
                    onPressed: () {},
                    autoResize: false,
                  ),
                  SizedBox(height: 10),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _GuestNameWidget extends StatelessWidget {
  const _GuestNameWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateGuestCubit>();

    return Row(
      children: [
        Expanded(
          child: InputTextWidget(
            controller: cubit.firstname,
            hintText: context.strings.firstName,
            autoValidateMode: AutovalidateMode.onUserInteraction,
          ),
        ),
        SizedBox(width: 10),
        Expanded(
          child: InputTextWidget(
            controller: cubit.lastname,
            hintText: context.strings.lastName,
            autoValidateMode: AutovalidateMode.onUserInteraction,
          ),
        ),
      ],
    );
  }
}

class _GuestAddressWidget extends StatelessWidget {
  const _GuestAddressWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateGuestCubit>();

    return InputTextWidget(
      controller: cubit.address,
      hintText: context.strings.address,
      prefixIcon: Icon(Icons.location_on_outlined),
    );
  }
}

class _GuestNotesWidget extends StatelessWidget {
  const _GuestNotesWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateGuestCubit>();

    return InputTextWidget(
      controller: cubit.notes,
      hintText: context.strings.notes,
      prefixIcon: SvgPicture.asset(AppIcons.icNote),
    );
  }
}

class _AttachmentWidget extends StatelessWidget {
  const _AttachmentWidget();

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: () {},
      icon: Icon(Icons.add_circle_outline, size: 25),
      label: Text(
        context.strings.addAttachment,
        style: context.textStyles.textStyle16.copyWith(
          color: AppColors.cTextBlue,
        ),
      ),
    );
  }
}
