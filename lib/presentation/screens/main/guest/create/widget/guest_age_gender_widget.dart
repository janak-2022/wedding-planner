import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class GuestAgeGenderWidget extends StatelessWidget {
  const GuestAgeGenderWidget({
    super.key,
    required this.age,
    required this.gender,
    this.enabled = true,
  });

  final bool enabled;
  final TextEditingController age;
  final ValueNotifier<Gender?> gender;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: InputTextWidget(
            controller: age,
            hintText: context.strings.age,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.next,
            enabled: enabled,
            autoValidateMode: AutovalidateMode.onUserInteraction,
            prefixIcon: SvgPicture.asset(AppIcons.icPersonMale),
          ),
        ),
        SizedBox(width: 10),
        Expanded(
          child: GenderSelector(gender: gender, enabled: enabled),
        ),
      ],
    );
  }
}

class GenderSelector extends StatelessWidget {
  const GenderSelector({
    required this.gender,
    this.enabled = true,
  });

  final bool enabled;
  final ValueNotifier<Gender?> gender;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: gender,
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
                child: _GuestMaleWidget(
                  checked: snapshot == Gender.male,
                  onTap: (value) {
                    gender.value = enabled
                        ? (gender.value == Gender.male ? null : value)
                        : null;
                  },
                ),
              ),
              SizedBox(width: 1),
              Expanded(
                child: _GuestFemaleWidget(
                  checked: snapshot == Gender.female,
                  onTap: (value) {
                    gender.value = enabled
                        ? (gender.value == Gender.female ? null : value)
                        : null;
                  },
                ),
              ),
              SizedBox(width: 1),
              Expanded(
                child: _GuestOtherWidget(
                  checked: snapshot == Gender.trans,
                  onTap: (value) {
                    gender.value = enabled
                        ? (gender.value == Gender.trans ? null : value)
                        : null;
                  },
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
  const _GuestMaleWidget({required this.checked, required this.onTap});

  final bool checked;
  final void Function(Gender value) onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      onTap: () => onTap.call(Gender.male),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.horizontal(left: Radius.circular(10)),
        ),
        child: Container(
          margin: EdgeInsets.zero,
          padding: EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: checked
                ? AppColors.bluePrimarySwatch.shade100
                : Colors.white,
            borderRadius: BorderRadius.horizontal(left: Radius.circular(10)),
          ),
          alignment: Alignment.center,
          child: _GenderTabWidget(
            title: context.strings.m,
            icon: AppIcons.icGenderMale,
            checked: checked,
          ),
        ),
      ),
    );
  }
}

class _GuestFemaleWidget extends StatelessWidget {
  const _GuestFemaleWidget({required this.checked, required this.onTap});

  final bool checked;
  final void Function(Gender value) onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      onTap: () => onTap.call(Gender.female),
      child: Container(
        decoration: BoxDecoration(color: Colors.white),
        child: Container(
          margin: EdgeInsets.zero,
          padding: EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: checked
                ? AppColors.bluePrimarySwatch.shade100
                : Colors.white,
          ),
          alignment: Alignment.center,
          child: _GenderTabWidget(
            title: context.strings.f,
            icon: AppIcons.icGenderFemale,
            checked: checked,
          ),
        ),
      ),
    );
  }
}

class _GuestOtherWidget extends StatelessWidget {
  const _GuestOtherWidget({required this.checked, required this.onTap});

  final bool checked;
  final void Function(Gender) onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      onTap: () => onTap.call(Gender.trans),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.horizontal(right: Radius.circular(10)),
        ),
        child: Container(
          margin: EdgeInsets.zero,
          padding: EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: checked
                ? AppColors.bluePrimarySwatch.shade100
                : Colors.white,
            borderRadius: BorderRadius.horizontal(right: Radius.circular(10)),
          ),
          alignment: Alignment.center,
          child: _GenderTabWidget(
            title: context.strings.d,
            icon: AppIcons.icGenderOther,
            checked: checked,
          ),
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
            color: checked
                ? Theme.of(context).primaryColorDark
                : AppColors.cTextDark,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(width: 4),
        SvgPicture.asset(
          icon,
          colorFilter: ColorFilter.mode(
            checked ? Theme.of(context).primaryColorDark : AppColors.cTextDark,
            BlendMode.srcIn,
          ),
        ),
      ],
    );
  }
}
