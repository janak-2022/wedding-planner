import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class AddGuestScreen extends StatelessWidget {
  const AddGuestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScaffoldWidget(
      appBar: AppBarWidget(title: 'Add Guest'),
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
                  TagsWidget(items: ['Mandatory', 'Optional']),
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
                  _GuestRelationshipWidget(),
                  SizedBox(height: 10),
                  _GuestAddressWidget(),
                  SizedBox(height: 10),
                  _GuestNotesWidget(),
                  SizedBox(height: 10),
                  _GuestAccommodation(),
                  SizedBox(height: 10),
                  _GuestAddNewFieldButton(),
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
                    _GuestTableWidget(),
                    SizedBox(height: 10),
                    _GuestMenuWidget(),
                    SizedBox(height: 10),
                    _GuestEventWidget(),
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

class _GuestTableWidget extends StatelessWidget {
  const _GuestTableWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AddGuestCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.table,
      builder: (context, snapshot, _) {
        return CustomDropdownButton2<String>(
          hint: context.strings.table,
          value: snapshot,
          hintIcon: SvgPicture.asset(AppIcons.icTable),
          dropdownItems: ['Table 1', 'Table 2', 'Table 3'],
          onChanged: (value) => cubit.table.value = value,
          itemBuilder: (item, index) {
            return Row(
              children: [
                Text(item, style: context.textStyles.textStyle16),
                Spacer(),
                Text('4/8', style: context.textStyles.textStyle16),
                SizedBox(width: 30),
                InkWell(
                  child: SvgPicture.asset(
                    AppIcons.icEditDropdown,
                    width: 18,
                    height: 18,
                  ),
                  onTap: () {},
                ),
              ],
            );
          },
          selectedItemBuilder: (item, index) {
            return Row(
              children: [
                SvgPicture.asset(AppIcons.icTable),
                const SizedBox(width: 10),
                Text(item, style: context.textStyles.textStyle16),
                Spacer(),
                Text('4/8', style: context.textStyles.textStyle16),
                SizedBox(width: 10),
              ],
            );
          },
          bottomWidget: BlueAddTextButtonInfoWidget(
            text: context.strings.addNewTable,
            onPressed: () {},
          ),
        );
      },
    );
  }
}

class _GuestMenuWidget extends StatelessWidget {
  const _GuestMenuWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AddGuestCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.menu,
      builder: (context, snapshot, _) {
        return CustomDropdownButton2<String>(
          hint: context.strings.menu,
          value: snapshot,
          hintIcon: SvgPicture.asset(AppIcons.icMenu),
          dropdownItems: [context.strings.nonVeg, context.strings.veg],
          onChanged: (value) => cubit.menu.value = value,
          itemBuilder: (item, index) {
            return Row(
              children: [
                Text(item, style: context.textStyles.textStyle16),
                Spacer(),
                InkWell(
                  child: SvgPicture.asset(
                    AppIcons.icEditDropdown,
                    width: 18,
                    height: 18,
                  ),
                  onTap: () {},
                ),
              ],
            );
          },
          selectedItemBuilder: (item, index) {
            return Row(
              children: [
                SvgPicture.asset(AppIcons.icMenu),
                const SizedBox(width: 10),
                Text(item, style: context.textStyles.textStyle16),
              ],
            );
          },
          bottomWidget: BlueAddTextButtonInfoWidget(
            text: context.strings.addNewMenu,
            onPressed: () {},
          ),
        );
      },
    );
  }
}

class _GuestEventWidget extends StatelessWidget {
  const _GuestEventWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AddGuestCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.event,
      builder: (context, snapshot, _) {
        return CustomDropdownButton2<String>(
          hint: context.strings.additionalEvent,
          value: snapshot,
          hintIcon: SvgPicture.asset(AppIcons.icEvent),
          dropdownItems: ['Event 1', 'Event 2', 'Event 3'],
          onChanged: (value) => cubit.event.value = value,
          itemBuilder: (item, index) {
            return Row(
              children: [
                Text(item, style: context.textStyles.textStyle16),
                Spacer(),
                InkWell(
                  child: SvgPicture.asset(
                    AppIcons.icEditDropdown,
                    width: 18,
                    height: 18,
                  ),
                  onTap: () {},
                ),
              ],
            );
          },
          selectedItemBuilder: (item, index) {
            return Row(
              children: [
                SvgPicture.asset(AppIcons.icEvent),
                const SizedBox(width: 10),
                Text(item, style: context.textStyles.textStyle16),
              ],
            );
          },
          bottomWidget: BlueAddTextButtonInfoWidget(
            text: context.strings.addNewEvent,
            onPressed: () {},
          ),
        );
      },
    );
  }
}

class _GuestRelationshipWidget extends StatelessWidget {
  const _GuestRelationshipWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AddGuestCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.relation,
      builder: (context, snapshot, _) {
        return CustomDropdownButton2<String>(
          hint: context.strings.relationship,
          value: snapshot,
          hintIcon: SvgPicture.asset(AppIcons.icUsers),
          dropdownItems: [
            context.strings.brideFriends,
            context.strings.brideFamily,
            context.strings.groomFriends,
            context.strings.groomFamily,
          ],
          onChanged: (value) => cubit.relation.value = value,
          itemBuilder: (item, index) {
            return Row(
              children: [Text(item, style: context.textStyles.textStyle16)],
            );
          },
          selectedItemBuilder: (item, index) {
            return Row(
              children: [
                SvgPicture.asset(AppIcons.icUsers),
                const SizedBox(width: 10),
                Text(item, style: context.textStyles.textStyle16),
              ],
            );
          },
          bottomWidget: BlueAddTextButtonInfoWidget(
            text: context.strings.addNewRelationship,
            onPressed: () {},
          ),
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

class _GuestAccommodation extends StatelessWidget {
  const _GuestAccommodation();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AddGuestCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.accommodation,
      builder: (context, snapshot, _) {
        return CustomDropdownButton2<String>(
          hint: context.strings.accommodation,
          hintIcon: SvgPicture.asset(AppIcons.icUsers),
          value: snapshot,
          dropdownItems: ['Room No. 1', 'Room No. 2', 'Room No. 3'],
          onChanged: (value) => cubit.accommodation.value = value,
          itemBuilder: (item, index) {
            return Row(
              children: [
                Text(item, style: context.textStyles.textStyle16),
                Spacer(),
                Text('4/8', style: context.textStyles.textStyle16),
                SizedBox(width: 30),
                InkWell(
                  child: SvgPicture.asset(
                    AppIcons.icEditDropdown,
                    width: 18,
                    height: 18,
                  ),
                  onTap: () {},
                ),
              ],
            );
          },
          selectedItemBuilder: (item, index) {
            return Row(
              children: [
                SvgPicture.asset(AppIcons.icUsers),
                const SizedBox(width: 10),
                Text(item, style: context.textStyles.textStyle16),
              ],
            );
          },
          bottomWidget: BlueAddTextButtonInfoWidget(
            text: context.strings.addNewAccommodation,
            onPressed: () {},
          ),
        );
      },
    );
  }
}

class _GuestAddNewFieldButton extends StatelessWidget {
  const _GuestAddNewFieldButton();

  @override
  Widget build(BuildContext context) {
    return DottedBorder(
      options: RoundedRectDottedBorderOptions(
        radius: Radius.circular(10),
        borderPadding: EdgeInsets.zero,
        padding: EdgeInsets.zero,
        strokeWidth: 1.5,
        color: Theme.of(context).primaryColor,
        dashPattern: [10, 5],
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () {},
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 16),
          alignment: Alignment.center,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.add_circle, color: AppColors.cTextBlue),
              SizedBox(width: 8),
              Text(
                context.strings.addNewField,
                style: context.textStyles.textStyle16.copyWith(
                  color: AppColors.cTextBlue,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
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
