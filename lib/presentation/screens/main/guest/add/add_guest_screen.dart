import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class AddGuestScreen extends StatelessWidget {
  const AddGuestScreen({super.key});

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
                  _GuestDetailsWidget(),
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
                  _GuestGiftWidget(),
                  SizedBox(height: 10),
                  _AddAttachmentWidget(),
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
    final cubit = context.read<AddGuestCubit>();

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

class _GuestDetailsWidget extends StatelessWidget {
  const _GuestDetailsWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AddGuestCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.guestDetails,
      builder: (context, snapshot, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextButton.icon(
              onPressed: () => cubit.guestDetails.value = !snapshot,
              label: Text(
                snapshot ? context.strings.less : context.strings.more,
              ),
              iconAlignment: IconAlignment.end,
              icon: Icon(snapshot ? Icons.expand_less : Icons.expand_more),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.cTextBlue,
                textStyle: context.textStyles.textStyle14.copyWith(
                  color: AppColors.cTextBlue,
                  fontWeight: FontWeight.w700,
                ),
                padding: EdgeInsets.symmetric(vertical: 5),
              ),
            ),
            ...snapshot
                ? [
                    GuestAgeGenderWidget(),
                    SizedBox(height: 10),
                    _GuestTypeWidget(),
                    SizedBox(height: 10),
                    GuestTablesWidget(),
                    SizedBox(height: 10),
                    GuestMenusWidget(),
                    SizedBox(height: 10),
                    GuestEventWidget(),
                  ]
                : [],
          ],
        );
      },
    );
  }
}

class _GuestTypeWidget extends StatelessWidget {
  const _GuestTypeWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AddGuestCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.guestType,
      builder: (context, snapshot, _) {
        return GuestTabsWidget(
          selected: snapshot,
          tabs: [
            context.strings.adult,
            context.strings.child,
            context.strings.baby,
          ],
          onTabSelected: (value, index) => cubit.guestType.value = value,
        );
      },
    );
  }
}

class _GuestAddressWidget extends StatelessWidget {
  const _GuestAddressWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AddGuestCubit>();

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
    final cubit = context.read<AddGuestCubit>();

    return InputTextWidget(
      controller: cubit.notes,
      hintText: context.strings.notes,
      prefixIcon: SvgPicture.asset(AppIcons.icNote),
    );
  }
}

class _GuestGiftWidget extends StatelessWidget {
  const _GuestGiftWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AddGuestCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.giftDetails,
      builder: (BuildContext context, snapshot, Widget? child) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextButton.icon(
              onPressed: () => cubit.giftDetails.value = !snapshot,
              label: Text(context.strings.gifts),
              iconAlignment: IconAlignment.end,
              icon: Icon(snapshot ? Icons.expand_less : Icons.expand_more),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.cTextBlue,
                textStyle: context.textStyles.textStyle14.copyWith(
                  color: AppColors.cTextBlue,
                  fontWeight: FontWeight.w700,
                ),
                padding: EdgeInsets.symmetric(vertical: 5),
              ),
            ),
            SizedBox(height: 10),
            ...snapshot
                ? [
                    Row(
                      children: [
                        Expanded(
                          child: InputTextWidget(
                            controller: TextEditingController(),
                            hintText: context.strings.description,
                            prefixIcon: Icon(Icons.card_giftcard_outlined),
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: InputTextWidget(
                            controller: TextEditingController(),
                            hintText: context.strings.value,
                            prefixIcon: Icon(Icons.euro),
                          ),
                        ),
                      ],
                    ),
                  ]
                : [],
          ],
        );
      },
    );
  }
}

class _AddAttachmentWidget extends StatelessWidget {
  const _AddAttachmentWidget();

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
