import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class AddGuestScreen extends StatefulWidget {
  const AddGuestScreen({super.key});

  @override
  State<AddGuestScreen> createState() => _AddGuestScreenState();
}

class _AddGuestScreenState extends State<AddGuestScreen> {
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
                  // Name fields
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
                  SizedBox(height: 12),
                  // Add New Field (dotted border)
                  _DashedBorderButton(
                    onTap: () {},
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
                  SizedBox(height: 16),
                  // Gifts Section
                  Row(
                    children: [
                      Text(
                        context.strings.gifts,
                        style: context.textStyles.textStyle16.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Icon(Icons.expand_less, size: 18),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: InputTextWidget(
                          controller: TextEditingController(),
                          hintText: context.strings.description,
                          prefixIcon: Icon(Icons.card_giftcard_outlined),
                        ),
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: InputTextWidget(
                          controller: TextEditingController(),
                          hintText: context.strings.value,
                          prefixIcon: Icon(Icons.euro),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  TextButton.icon(
                    onPressed: () {},
                    icon: Icon(Icons.add_circle_outline, size: 25),
                    label: Text(
                      context.strings.addAttachment,
                      style: context.textStyles.textStyle16.copyWith(
                        color: AppColors.cTextBlue,
                      ),
                    ),
                  ),
                  SizedBox(height: 18),
                  // Add Button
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

  @override
  void dispose() {
    super.dispose();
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
          dropdownItems: ['Table 1', 'Table 2', 'Table 3'],
          onChanged: (value) => cubit.table.value = value,
          itemBuilder: (item) {
            return Row(
              children: [Text(item, style: context.textStyles.textStyle16)],
            );
          },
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
          dropdownItems: ['Menu 1', 'Menu 2', 'Menu 3'],
          onChanged: (value) => cubit.menu.value = value,
          itemBuilder: (item) {
            return Row(
              children: [Text(item, style: context.textStyles.textStyle16)],
            );
          },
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
          dropdownItems: ['Event 1', 'Event 2', 'Event 3'],
          onChanged: (value) => cubit.event.value = value,
          itemBuilder: (item) {
            return Row(
              children: [Text(item, style: context.textStyles.textStyle16)],
            );
          },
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
          dropdownItems: ['Relation 1', 'Relation 2', 'Relation 3'],
          onChanged: (value) => cubit.relation.value = value,
          itemBuilder: (item) {
            return Row(
              children: [Text(item, style: context.textStyles.textStyle16)],
            );
          },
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
      prefixIcon: Icon(Icons.edit_outlined),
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
          value: snapshot,
          dropdownItems: [
            'Accommodation 1',
            'Accommodation 2',
            'Accommodation 3',
          ],
          onChanged: (value) => cubit.accommodation.value = value,
          itemBuilder: (item) {
            return Row(
              children: [Text(item, style: context.textStyles.textStyle16)],
            );
          },
        );
      },
    );
  }
}

class _DashedBorderButton extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;

  const _DashedBorderButton({required this.child, this.onTap});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _DashedBorderPainter(),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 16),
          alignment: Alignment.center,
          child: child,
        ),
      ),
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint =
        Paint()
          ..color = AppColors.bluePrimary
          ..strokeWidth = 1
          ..style = PaintingStyle.stroke;
    const dashWidth = 6.0;
    const dashSpace = 4.0;
    final double x = 0;
    final double y = 0;
    final double w = size.width;
    final double h = size.height;
    // Top
    _drawDashedLine(
      canvas,
      Offset(x, y),
      Offset(x + w, y),
      paint,
      dashWidth,
      dashSpace,
    );
    // Right
    _drawDashedLine(
      canvas,
      Offset(x + w, y),
      Offset(x + w, y + h),
      paint,
      dashWidth,
      dashSpace,
    );
    // Bottom
    _drawDashedLine(
      canvas,
      Offset(x + w, y + h),
      Offset(x, y + h),
      paint,
      dashWidth,
      dashSpace,
    );
    // Left
    _drawDashedLine(
      canvas,
      Offset(x, y + h),
      Offset(x, y),
      paint,
      dashWidth,
      dashSpace,
    );
  }

  void _drawDashedLine(
    Canvas canvas,
    Offset start,
    Offset end,
    Paint paint,
    double dashWidth,
    double dashSpace,
  ) {
    double dx = end.dx - start.dx;
    double dy = end.dy - start.dy;
    double distance = math.sqrt(dx * dx + dy * dy);
    double dashCount = distance / (dashWidth + dashSpace);
    double x = start.dx;
    double y = start.dy;
    double stepX = dx / dashCount;
    double stepY = dy / dashCount;
    for (int i = 0; i < dashCount; i++) {
      final x2 = x + stepX * (dashWidth / (dashWidth + dashSpace));
      final y2 = y + stepY * (dashWidth / (dashWidth + dashSpace));
      canvas.drawLine(Offset(x, y), Offset(x2, y2), paint);
      x += stepX;
      y += stepY;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
