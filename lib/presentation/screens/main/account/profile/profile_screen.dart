import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ProfileCubit>().getProfile();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProfileCubit>();

    return ScaffoldWidget(
      appBar: AppBarWidget(title: context.strings.myProfile),
      backgroundColor: Colors.white,
      bottomNavigationBar: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) {
          return state.maybeWhen(
            success: (_) => BottomContainerWidget(
              child: ButtonWidget.elevated(
                text: context.strings.save,
                onPressed: () {},
              ),
            ),
            orElse: () => SizedBox.shrink(),
          );
        },
      ),
      body: BlocBuilder<ProfileCubit, ProfileState>(
        buildWhen: (_, state) => state.maybeWhen(
          refresh: () => false,
          orElse: () => true,
        ),
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => Center(child: LoadingWidget()),
            success: (data) => SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.strings.profile,
                    style: context.textStyles.textStyle16.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 10),
                  InputTextWidget(
                    controller: cubit.name,
                    hintText: context.strings.name,
                    keyboardType: TextInputType.name,
                    prefixIcon: SvgPicture.asset(AppIcons.icPersonMale),
                    autoValidateMode: AutovalidateMode.onUserInteraction,
                    textInputAction: TextInputAction.next,
                    validator: (value) => context.validator.validateName(value),
                  ),
                  SizedBox(height: 16),
                  MobileNumberInputWidget(
                    controller: cubit.phone,
                    validator: (value) =>
                        context.validator.validatePhoneNumber(value),
                  ),
                  SizedBox(height: 16),
                  InputTextWidget(
                    controller: cubit.email,
                    hintText: context.strings.email,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    autoValidateMode: AutovalidateMode.onUserInteraction,
                    prefixIcon: SvgPicture.asset(AppIcons.icMail),
                    validator: (value) =>
                        context.validator.validateEmail(value),
                  ),
                  SizedBox(height: 16),
                  Text(
                    context.strings.myWeddingDetails,
                    style: context.textStyles.textStyle16.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 10),
                  _PartnerDetailsWidget(),
                  SizedBox(height: 16),
                  ValueListenableBuilder(
                    valueListenable: cubit.date,
                    builder: (context, snapshot, _) {
                      return DatePickerWidget(
                        hintText: context.strings.weddingDate,
                        selected: snapshot,
                        onDateChange: (value) => cubit.date.value = value,
                        validator: (value) {
                          return context.validator.validateEmptyField(
                            value,
                            context.strings.erWeddingDateEmpty,
                          );
                        },
                      );
                    },
                  ),
                  SizedBox(height: 16),
                  _WeddingYearWidget(),
                  SizedBox(height: 16),
                  _WeddingSeasonWidget(),
                  SizedBox(height: 16),
                  _WeddingDayWidget(),
                ],
              ),
            ),
            orElse: () => SizedBox.shrink(),
          );
        },
      ),
    );
  }
}

class _PartnerDetailsWidget extends StatelessWidget {
  const _PartnerDetailsWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProfileCubit>();

    return Column(
      children: [
        ValueListenableBuilder(
          valueListenable: cubit.partnerType1,
          builder: (context, snapshot, _) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 3,
                  child: PartnerTypeSelectionWidget(
                    value: snapshot,
                    onChanged: (value) => cubit.partnerType1.value = value,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 4,
                  child: InputTextWidget(
                    controller: cubit.partnerName1,
                    hintText: snapshot?.label == context.strings.groom
                        ? context.strings.enterGroomName
                        : snapshot?.label == context.strings.bride
                        ? context.strings.enterBrideName
                        : context.strings.enterName,
                    autoValidateMode: AutovalidateMode.onUserInteraction,
                    keyboardType: TextInputType.name,
                    textInputAction: TextInputAction.next,
                    textCapitalization: TextCapitalization.words,
                    inputFormatters: [CapitalizeWordsFormatter()],
                    validator: (value) {
                      return context.validator.validateEmptyField(
                        value,
                        context.strings.erNameEmpty,
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
        SizedBox(height: 16),
        ValueListenableBuilder(
          valueListenable: cubit.partnerType2,
          builder: (context, snapshot, _) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 3,
                  child: PartnerTypeSelectionWidget(
                    value: snapshot,
                    onChanged: (value) => cubit.partnerType2.value = value,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 4,
                  child: InputTextWidget(
                    controller: cubit.partnerName2,
                    hintText: snapshot?.label == context.strings.groom
                        ? context.strings.enterGroomName
                        : snapshot?.label == context.strings.bride
                        ? context.strings.enterBrideName
                        : context.strings.enterName,
                    autoValidateMode: AutovalidateMode.onUserInteraction,
                    keyboardType: TextInputType.name,
                    textInputAction: TextInputAction.next,
                    textCapitalization: TextCapitalization.words,
                    inputFormatters: [CapitalizeWordsFormatter()],
                    validator: (value) {
                      return context.validator.validateEmptyField(
                        value,
                        context.strings.erNameEmpty,
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _WeddingYearWidget extends StatelessWidget {
  const _WeddingYearWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProfileCubit>();

    final years = List.generate(5, (index) {
      return (DateTime.now().year + index).toString();
    });

    return ValueListenableBuilder(
      valueListenable: cubit.year,
      builder: (context, snapshot, _) {
        return CustomFormDropdownButton2<String>(
          value: snapshot,
          hint: context.strings.year,
          hintIcon: SvgPicture.asset(AppIcons.icYear),
          dropdownItems: years,
          itemBuilder: (item, index) {
            return SizedBox(
              width: double.infinity,
              child: Text(
                item,
                style: context.textStyles.textStyle16.copyWith(
                  fontWeight: FontWeight.w500,
                  color: snapshot == item
                      ? AppColors.cTextDark
                      : AppColors.cTextLight,
                ),
              ),
            );
          },
          selectedItemBuilder: (value, index) {
            return Row(
              children: [
                SvgPicture.asset(AppIcons.icYear),
                SizedBox(width: 10),
                Text(
                  value,
                  style: context.textStyles.textStyle16.copyWith(
                    fontWeight: FontWeight.w500,
                    color: AppColors.cTextDark,
                  ),
                ),
              ],
            );
          },
          onChanged: (value) => cubit.year.value = value,
        );
      },
    );
  }
}

class _WeddingSeasonWidget extends StatelessWidget {
  const _WeddingSeasonWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProfileCubit>();

    final seasons = [
      context.strings.summer,
      context.strings.winter,
      context.strings.autumn,
      context.strings.spring,
    ];

    return ValueListenableBuilder(
      valueListenable: cubit.season,
      builder: (context, snapshot, _) {
        return CustomFormDropdownButton2<String>(
          value: snapshot,
          hint: context.strings.season,
          hintIcon: SvgPicture.asset(AppIcons.icSeason),
          dropdownItems: seasons,
          itemBuilder: (item, index) {
            return SizedBox(
              width: double.infinity,
              child: Text(
                item,
                style: context.textStyles.textStyle16.copyWith(
                  fontWeight: FontWeight.w500,
                  color: snapshot == item
                      ? AppColors.cTextDark
                      : AppColors.cTextLight,
                ),
              ),
            );
          },
          selectedItemBuilder: (value, index) {
            return Row(
              children: [
                SvgPicture.asset(AppIcons.icSeason),
                SizedBox(width: 10),
                Text(
                  value,
                  style: context.textStyles.textStyle16.copyWith(
                    fontWeight: FontWeight.w500,
                    color: AppColors.cTextDark,
                  ),
                ),
              ],
            );
          },
          onChanged: (value) => cubit.season.value = value,
        );
      },
    );
  }
}

class _WeddingDayWidget extends StatelessWidget {
  const _WeddingDayWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProfileCubit>();

    final days = [context.strings.monToThurs, context.strings.friToSun];

    return ValueListenableBuilder(
      valueListenable: cubit.day,
      builder: (context, snapshot, _) {
        return CustomFormDropdownButton2<String>(
          value: snapshot,
          hint: context.strings.day,
          hintIcon: SvgPicture.asset(AppIcons.icDay),
          dropdownItems: days,
          itemBuilder: (item, index) {
            return SizedBox(
              width: double.infinity,
              child: Text(
                item,
                style: context.textStyles.textStyle16.copyWith(
                  fontWeight: FontWeight.w500,
                  color: snapshot == item
                      ? AppColors.cTextDark
                      : AppColors.cTextLight,
                ),
              ),
            );
          },
          selectedItemBuilder: (value, index) {
            return Row(
              children: [
                SvgPicture.asset(AppIcons.icDay),
                SizedBox(width: 10),
                Text(
                  value,
                  style: context.textStyles.textStyle16.copyWith(
                    fontWeight: FontWeight.w500,
                    color: AppColors.cTextDark,
                  ),
                ),
              ],
            );
          },
          onChanged: (value) => cubit.day.value = value,
        );
      },
    );
  }
}
