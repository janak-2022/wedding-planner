import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class GuestCompanionsListWidget extends StatelessWidget {
  const GuestCompanionsListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateGuestCubit>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ValueListenableBuilder(
          valueListenable: cubit.companions,
          builder: (context, snapshot, child) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                snapshot.isNotEmpty
                    ? ListView.separated(
                        itemCount: snapshot.length,
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        separatorBuilder: (_, __) => SizedBox(height: 10),
                        padding: EdgeInsets.only(bottom: 0),
                        itemBuilder: (context, index) {
                          return _CompanionDetailsWidget(
                            key: ValueKey(index),
                            index: index,
                            item: snapshot[index],
                            onDelete: () {
                              if (snapshot[index].id?.isNotEmpty ?? false) {
                                cubit.onDeleteGuest(
                                  context,
                                  snapshot[index].id,
                                );
                              } else {
                                final items = [...snapshot]..removeAt(index);
                                cubit.companions.value = items;
                              }
                            },
                          );
                        },
                      )
                    : SizedBox.shrink(),
                SizedBox(height: snapshot.isNotEmpty ? 10 : 0),
                child ?? SizedBox.shrink(),
              ],
            );
          },
          child: ButtonWidget.elevated(
            text: context.strings.addCompanion,
            prefixIcon: Icon(Icons.add_circle_outline_rounded, size: 24),
            onPressed: () {
              final items = [
                ...cubit.companions.value,
                CompanionParams(firstName: '', lastName: ''),
              ];
              cubit.companions.value = items;
            },
          ),
        ),
      ],
    );
  }
}

class _CompanionDetailsWidget extends StatefulWidget {
  const _CompanionDetailsWidget({
    super.key,
    required this.index,
    required this.item,
    required this.onDelete,
  });

  final int index;
  final CompanionParams item;
  final VoidCallback onDelete;

  @override
  State<_CompanionDetailsWidget> createState() =>
      _CompanionDetailsWidgetState();
}

class _CompanionDetailsWidgetState extends State<_CompanionDetailsWidget> {
  final firstname = TextEditingController();
  final lastname = TextEditingController();
  final status = ValueNotifier<Status?>(null);
  final details = ValueNotifier(false);
  final age = TextEditingController();
  final gender = ValueNotifier<Gender?>(null);
  final ageGroup = ValueNotifier<AgeGroup?>(null);
  final table = ValueNotifier<DropDown?>(null);
  final menu = ValueNotifier<DropDown?>(null);
  final event = ValueNotifier<DropDown?>(null);
  final tags = ValueNotifier<List<DropDown>>([]);

  final expanded = ValueNotifier(false);

  @override
  void initState() {
    super.initState();

    firstname.text = widget.item.firstName;
    lastname.text = widget.item.lastName;
    status.value = widget.item.status;
    age.text = widget.item.age?.toString() ?? '';
    gender.value = widget.item.gender;
    ageGroup.value = widget.item.ageGroup;
    table.value = widget.item.table;
    menu.value = widget.item.menu;
    event.value = widget.item.event;
    tags.value = widget.item.tag ?? [];

    _initDataChanged(context);
  }

  void _onUpdateItem(BuildContext context, CompanionParams item) {
    final cubit = context.read<CreateGuestCubit>();
    final items = [...cubit.companions.value].updateAt(widget.index, item);
    cubit.companions.value = items;
  }

  void _initDataChanged(BuildContext context) {
    firstname.addListener(() {
      final item = widget.item.copyWith(firstName: firstname.text.trim());
      _onUpdateItem(context, item);
    });

    lastname.addListener(() {
      final item = widget.item.copyWith(lastName: lastname.text.trim());
      _onUpdateItem(context, item);
    });

    status.addListener(() {
      final item = widget.item.copyWith(status: status.value);
      _onUpdateItem(context, item);
    });

    age.addListener(() {
      final item = widget.item.copyWith(age: int.tryParse(age.text.trim()));

      if ((item.age ?? 0) > 0 && (item.age ?? 0) <= 2) {
        ageGroup.value = AgeGroup.baby;
        _onUpdateItem(context, item.copyWith(ageGroup: AgeGroup.baby));
      } else if ((item.age ?? 0) > 2 && (item.age ?? 0) <= 17) {
        ageGroup.value = AgeGroup.child;
        _onUpdateItem(context, item.copyWith(ageGroup: AgeGroup.child));
      } else if ((item.age ?? 0) > 17) {
        ageGroup.value = AgeGroup.adult;
        _onUpdateItem(context, item.copyWith(ageGroup: AgeGroup.adult));
      } else {
        ageGroup.value = null;
        _onUpdateItem(context, item.copyWith(ageGroup: null));
      }
    });

    gender.addListener(() {
      final item = widget.item.copyWith(gender: gender.value);
      _onUpdateItem(context, item);
    });

    ageGroup.addListener(() {
      final item = widget.item.copyWith(ageGroup: ageGroup.value);
      _onUpdateItem(context, item);
    });

    table.addListener(() {
      final item = widget.item.copyWith(table: table.value);
      _onUpdateItem(context, item);
    });

    menu.addListener(() {
      final item = widget.item.copyWith(menu: menu.value);
      _onUpdateItem(context, item);
    });

    event.addListener(() {
      final item = widget.item.copyWith(event: event.value);
      _onUpdateItem(context, item);
    });

    tags.addListener(() {
      final item = widget.item.copyWith(tag: tags.value);
      _onUpdateItem(context, item);
    });
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: expanded,
      builder: (context, snapshot, _) {
        return Column(
          children: [
            InkWell(
              splashColor: Colors.transparent,
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                decoration: BoxDecoration(
                  color: AppColors.cTabBackground,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: _CompanionHeaderWidget(
                        index: widget.index,
                        onDelete: widget.onDelete,
                      ),
                    ),
                    SizedBox(width: 10),
                    Transform.rotate(
                      angle: snapshot ? math.pi / 2 : -math.pi / 2,
                      child: Icon(
                        Icons.arrow_back_ios_new_rounded,
                        size: 16,
                        color: AppColors.cInputIcon,
                      ),
                    ),
                  ],
                ),
              ),
              onTap: () => expanded.value = !snapshot,
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 100),
              curve: Curves.easeInOut,
              alignment: Alignment.topCenter,
              child: snapshot
                  ? Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: GuestCompanionWidget(
                        firstname: firstname,
                        lastname: lastname,
                        status: status,
                        details: details,
                        age: age,
                        gender: gender,
                        ageGroup: ageGroup,
                        table: table,
                        menu: menu,
                        event: event,
                        tags: tags,
                        expandable: false,
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        );
      },
    );
  }
}

class _CompanionHeaderWidget extends StatelessWidget {
  const _CompanionHeaderWidget({required this.index, required this.onDelete});

  final int index;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          '${context.strings.guest} ${index + 2}',
          style: context.textStyles.textStyle16.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        TextButton.icon(
          label: Text(context.strings.delete),
          icon: SvgPicture.asset(
            AppIcons.icDelete,
            width: 14,
            height: 14,
            colorFilter: ColorFilter.mode(AppColors.cRed, BlendMode.srcIn),
          ),
          style: TextButton.styleFrom(
            foregroundColor: AppColors.cRed,
            textStyle: context.textStyles.textStyle14.copyWith(
              fontWeight: FontWeight.w500,
            ),
            iconColor: AppColors.cRed,
          ),
          onPressed: onDelete,
        ),
      ],
    );
  }
}
