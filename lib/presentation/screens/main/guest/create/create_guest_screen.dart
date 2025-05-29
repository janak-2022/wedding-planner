import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class CreateGuestScreen extends StatelessWidget {
  const CreateGuestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateGuestCubit>();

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
                  GuestCompanionWidget(
                    firstname: cubit.firstname,
                    lastname: cubit.lastname,
                    status: cubit.status,
                    age: cubit.age,
                    gender: cubit.gender,
                    ageGroup: cubit.ageGroup,
                    table: cubit.table,
                    menu: cubit.menu,
                    event: cubit.event,
                  ),
                  SizedBox(height: 16),
                  ButtonWidget.elevated(
                    prefixIcon: Icon(
                      Icons.add_circle_outline_rounded,
                      size: 24,
                    ),
                    text: context.strings.addCompanion,
                    onPressed: () {},
                  ),
                  SizedBox(height: 16),
                  GuestRelationshipsWidget(),
                  SizedBox(height: 16),
                  _GuestAddressWidget(),
                  SizedBox(height: 16),
                  _GuestNotesWidget(),
                  SizedBox(height: 16),
                  GuestAccommodationsWidget(),
                  SizedBox(height: 16),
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
                  SizedBox(height: 16),
                  GuestGiftWidget(),
                  SizedBox(height: 16),
                  _AttachmentWidget(),
                  SizedBox(height: 32),
                  ButtonWidget.elevated(
                    text: context.strings.add,
                    onPressed: () {},
                    autoResize: false,
                  ),
                  SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ),
      ),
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
