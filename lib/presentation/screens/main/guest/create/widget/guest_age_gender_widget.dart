import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class GuestAgeGenderWidget extends StatelessWidget {
  const GuestAgeGenderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateGuestCubit>();

    return Row(
      children: [
        Expanded(
          child: InputTextWidget(
            controller: cubit.age,
            hintText: context.strings.age,
            prefixIcon: SvgPicture.asset(AppIcons.icPersonMale),
          ),
        ),
        SizedBox(width: 10),
        Expanded(child: _GenderSelector()),
      ],
    );
  }
}

class _GenderSelector extends StatefulWidget {
  @override
  State<_GenderSelector> createState() => _GenderSelectorState();
}

class _GenderSelectorState extends State<_GenderSelector> {
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateGuestCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.gender,
      builder: (context, snapshot, _) {
        return Container(
          decoration: BoxDecoration(
            color: AppColors.cDivider,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.cDivider),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: InkWell(
                  splashColor: Colors.transparent,
                  onTap: () => cubit.gender.value = context.strings.m,
                  child: _GuestMaleWidget(
                    checked: snapshot == context.strings.m,
                  ),
                ),
              ),
              SizedBox(width: 1),
              Expanded(
                child: InkWell(
                  splashColor: Colors.transparent,
                  onTap: () => cubit.gender.value = context.strings.f,
                  child: _GuestFemaleWidget(
                    checked: snapshot == context.strings.f,
                  ),
                ),
              ),
              SizedBox(width: 1),
              Expanded(
                child: InkWell(
                  splashColor: Colors.transparent,
                  onTap: () => cubit.gender.value = context.strings.d,
                  child: _GuestOtherWidget(
                    checked: snapshot == context.strings.d,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _GuestMaleWidget extends StatelessWidget {
  const _GuestMaleWidget({required this.checked});

  final bool checked;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.horizontal(left: Radius.circular(10)),
      ),
      child: Container(
        margin: EdgeInsets.zero,
        padding: EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: checked ? AppColors.bluePrimarySwatch.shade100 : Colors.white,
          borderRadius: BorderRadius.horizontal(left: Radius.circular(10)),
        ),
        alignment: Alignment.center,
        child: _GenderTabWidget(
          title: context.strings.m,
          icon: AppIcons.icGenderMale,
          checked: checked,
        ),
      ),
    );
  }
}

class _GuestFemaleWidget extends StatelessWidget {
  const _GuestFemaleWidget({required this.checked});

  final bool checked;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: Colors.white),
      child: Container(
        margin: EdgeInsets.zero,
        padding: EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: checked ? AppColors.bluePrimarySwatch.shade100 : Colors.white,
        ),
        alignment: Alignment.center,
        child: _GenderTabWidget(
          title: context.strings.f,
          icon: AppIcons.icGenderFemale,
          checked: checked,
        ),
      ),
    );
  }
}

class _GuestOtherWidget extends StatelessWidget {
  const _GuestOtherWidget({required this.checked});

  final bool checked;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.horizontal(right: Radius.circular(10)),
      ),
      child: Container(
        margin: EdgeInsets.zero,
        padding: EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: checked ? AppColors.bluePrimarySwatch.shade100 : Colors.white,
          borderRadius: BorderRadius.horizontal(right: Radius.circular(10)),
        ),
        alignment: Alignment.center,
        child: _GenderTabWidget(
          title: context.strings.d,
          icon: AppIcons.icGenderOther,
          checked: checked,
        ),
      ),
    );
  }
}

class _GenderTabWidget extends StatelessWidget {
  const _GenderTabWidget({
    required this.title,
    required this.icon,
    required this.checked,
  });

  final String title;
  final String icon;
  final bool checked;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          style: context.textStyles.textStyle16.copyWith(
            color: checked ? AppColors.cTextBlue : AppColors.cTextDark,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(width: 4),
        SvgPicture.asset(
          icon,
          colorFilter: ColorFilter.mode(
            checked ? AppColors.cTextBlue : AppColors.cTextDark,
            BlendMode.srcIn,
          ),
        ),
      ],
    );
  }
}
