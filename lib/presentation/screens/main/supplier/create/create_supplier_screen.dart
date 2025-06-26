import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class CreateSupplierScreen extends StatefulWidget {
  const CreateSupplierScreen({super.key});

  @override
  State<CreateSupplierScreen> createState() => _CreateSupplierScreenState();
}

class _CreateSupplierScreenState extends State<CreateSupplierScreen> {
  @override
  void initState() {
    super.initState();
    context.read<CreateSupplierCubit>().init(context);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateSupplierCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.supplier,
      builder: (context, snapshot, child) {
        return ScaffoldWidget(
          appBar: AppBarWidget(
            title: snapshot != null ? context.strings.editSupplier : context.strings.addSupplier,
            onBack: () => context.pop(snapshot),
          ),
          body: child ?? SizedBox.shrink(),
        );
      },
      child: BlocBuilder<CreateSupplierCubit, CreateSupplierState>(
        buildWhen: (_, state) => state.maybeWhen(submit: () => false, orElse: () => true),
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => Center(child: LoadingWidget()),
            orElse: () => SingleChildScrollView(
              padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
              child: Form(
                key: cubit.formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InputTextWidget(
                      controller: cubit.name,
                      hintText: context.strings.supplierName,
                      autoValidateMode: AutovalidateMode.onUserInteraction,
                      keyboardType: TextInputType.name,
                      textInputAction: TextInputAction.next,
                      prefixIcon: SvgPicture.asset(AppIcons.icPersonMale),
                      validator: (value) => context.validator.validateName(value),
                    ),
                    SizedBox(height: 12),
                    ValueListenableBuilder(
                      valueListenable: cubit.category,
                      builder: (context, snapshot, _) {
                        final icon = CategoryIcon.fromName(snapshot?.icon ?? '');

                        return InputTextWidget(
                          controller: TextEditingController(text: snapshot?.name ?? ''),
                          hintText: context.strings.category,
                          prefixIcon: icon != null
                              ? CategoryIconWidget(icon: icon, size: 24)
                              : SvgPicture.asset(AppIcons.icCategory),
                          suffixIcon: Icon(Icons.chevron_right_rounded),
                          textInputAction: TextInputAction.next,
                          onTap: () => cubit.onSelectCategory(context),
                        );
                      },
                    ),
                    SizedBox(height: 12),
                    InputTextWidget(
                      controller: cubit.notes,
                      hintText: context.strings.notes,
                      prefixIcon: SvgPicture.asset(AppIcons.icNote),
                      textInputAction: TextInputAction.next,
                    ),
                    SizedBox(height: 12),
                    _MoreDetailsWidget(),
                    SizedBox(height: 12),
                    _OtherDetailsWidget(),
                    SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: TextButton.icon(
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.all(12),
                          alignment: Alignment.centerLeft,
                          backgroundColor: Theme.of(context).primaryColor.withAlpha(80),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () => cubit.onLinkBudget(context),
                        icon: SvgPicture.asset(
                          AppIcons.icBudgetActive,
                          colorFilter: ColorFilter.mode(
                            Theme.of(context).primaryColor,
                            BlendMode.srcIn,
                          ),
                        ),
                        label: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              context.strings.budgetAlreadyAdded,
                              style: context.textStyles.textStyle12,
                            ),
                            SizedBox(width: 6),
                            Text(
                              context.strings.linkNow,
                              style: context.textStyles.textStyle12.copyWith(
                                fontWeight: FontWeight.w600,
                                color: AppColors.cBlueColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 32),
                    _ButtonContainerWidget(),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _MoreDetailsWidget extends StatelessWidget {
  const _MoreDetailsWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateSupplierCubit>();

    return LabelSectionWidget(
      title: (snapshot) => snapshot ? context.strings.more : context.strings.less,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MobileNumberInputWidget(
            controller: cubit.mobile,
            validator: (value) => context.validator.validatePhoneNumber(value),
          ),
          SizedBox(height: 12),
          InputTextWidget(
            controller: cubit.email,
            hintText: context.strings.email,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            autoValidateMode: AutovalidateMode.onUserInteraction,
            prefixIcon: SvgPicture.asset(AppIcons.icMail),
            validator: (value) => context.validator.validateEmail(value),
          ),
          SizedBox(height: 12),
          InputTextWidget(
            controller: cubit.address,
            hintText: context.strings.address,
            prefixIcon: Icon(Icons.location_on_outlined),
            textInputAction: TextInputAction.next,
          ),
          SizedBox(height: 12),
          _SocialMediaWidget(),
          SizedBox(height: 12),
        ],
      ),
    );
  }
}

class _SocialMediaWidget extends StatelessWidget {
  const _SocialMediaWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateSupplierCubit>();
    return ValueListenableBuilder(
      valueListenable: cubit.socialMedia,
      builder: (context, snapshot, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomFormDropdownButton2<String>(
              hint: context.strings.socialMedia,
              value: snapshot,
              hintIcon: SvgPicture.asset(AppIcons.icHash),
              dropdownItems: ['Facebook', 'Instagram'],
              onChanged: (value) => cubit.socialMedia.value = value,
              itemBuilder: (value, int) {
                return Row(
                  children: [
                    Text(
                      value,
                      style: context.textStyles.textStyle16.copyWith(
                        fontWeight: FontWeight.w500,
                        color: snapshot == value ? AppColors.cTextDark : AppColors.cTextLight,
                      ),
                    ),
                  ],
                );
              },
              selectedItemBuilder: (item, index) {
                return Row(
                  children: [
                    SvgPicture.asset(AppIcons.icHash),
                    const SizedBox(width: 10),
                    Text(item, style: context.textStyles.textStyle16),
                  ],
                );
              },
            ),
            ...snapshot != null
                ? [
                    const SizedBox(height: 12),
                    InputTextWidget(
                      controller: cubit.website,
                      hintText: context.strings.website,
                      prefixIcon: SvgPicture.asset(AppIcons.icGlobe),
                      textInputAction: TextInputAction.next,
                    ),
                  ]
                : [],
          ],
        );
      },
    );
  }
}

class _OtherDetailsWidget extends StatelessWidget {
  const _OtherDetailsWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateSupplierCubit>();

    return LabelSectionWidget(
      title: (_) => context.strings.others,
      foreground: AppColors.cTextDark,
      expanded: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ValueListenableBuilder(
            valueListenable: cubit.favourite,
            builder: (context, snapshot, _) {
              return TextButton.icon(
                onPressed: () => cubit.favourite.value = !snapshot,
                label: Text(context.strings.markAsFavourite),
                icon: SvgPicture.asset(
                  snapshot ? AppIcons.icHeartFill : AppIcons.icHeartOutline,
                ),
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.cTextLight,
                  textStyle: context.textStyles.textStyle16.copyWith(
                    fontWeight: FontWeight.w500,
                    height: 1.5,
                  ),
                ),
              );
            },
          ),
          SizedBox(height: 12),
          _SupplierStatusWidget(),
          SizedBox(height: 12),
          _SupplierRatingWidget(),
          SizedBox(height: 12),
          AttachmentWidget(
            attachments: cubit.attachments,
            onDelete: (String value, int index) {
              if (value.isLocalFile) {
                final items = [...cubit.attachments.value];
                cubit.attachments.value = items..removeAt(index);
              } else {
                cubit.onDeleteAttachment(context, value);
              }
            },
          ),
          SizedBox(height: 12),
          ValueListenableBuilder(
            valueListenable: cubit.budgets,
            builder: (context, snapshot, _) {
              return ListView.separated(
                itemCount: snapshot.length,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                separatorBuilder: (_, _) => SizedBox(height: 10),
                itemBuilder: (context, index) {
                  return PaymentsWidget(
                    items: snapshot[index].paymentParams,
                    onTap: (item) {
                      // create or update selected payment
                    },
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

class _SupplierStatusWidget extends StatelessWidget {
  const _SupplierStatusWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateSupplierCubit>();

    final segments = [
      SegmentData(title: context.strings.identified),
      SegmentData(title: context.strings.requested),
      SegmentData(title: context.strings.rejected),
      SegmentData(title: context.strings.booked),
    ];

    return ValueListenableBuilder(
      valueListenable: cubit.status,
      builder: (context, snapshot, _) {
        return SegmentButtonsWidget(
          selected: snapshot?.when(
            identified: () => segments[0],
            requested: () => segments[1],
            rejected: () => segments[2],
            booked: () => segments[3],
          ),
          segments: segments,
          onTabSelected: (value, index) {
            cubit.status.value = SupplierStatus.values[index];
          },
        );
      },
    );
  }
}

class _SupplierRatingWidget extends StatelessWidget {
  const _SupplierRatingWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateSupplierCubit>();

    return BorderedContainerWidget(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      borderRadius: BorderRadius.circular(10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextButton.icon(
            onPressed: null,
            label: Text(context.strings.rating),
            icon: SvgPicture.asset(AppIcons.icStarOutline),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.cTextLight,
              textStyle: context.textStyles.textStyle16.copyWith(
                fontWeight: FontWeight.w500,
                height: 1.5,
              ),
              iconSize: 30,
            ),
          ),
          ValueListenableBuilder(
            valueListenable: cubit.rating,
            builder: (context, snapshot, _) {
              return RatingBar.builder(
                initialRating: snapshot,
                minRating: 1,
                direction: Axis.horizontal,
                allowHalfRating: true,
                itemCount: 5,
                itemSize: 30,
                unratedColor: AppColors.cDivider,
                itemPadding: EdgeInsets.symmetric(horizontal: 4),
                itemBuilder: (context, _) => SvgPicture.asset(
                  AppIcons.icStarFill,
                  colorFilter: ColorFilter.mode(Theme.of(context).primaryColor, BlendMode.srcATop),
                ),
                onRatingUpdate: (rating) => cubit.rating.value = rating,
              );
            },
          ),
        ],
      ),
    );
  }
}

class _ButtonContainerWidget extends StatelessWidget {
  const _ButtonContainerWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateSupplierCubit>();

    return BlocBuilder<CreateSupplierCubit, CreateSupplierState>(
      builder: (context, state) {
        return Column(
          children: [
            ButtonWidget.elevated(
              text: context.strings.save,
              autoResize: false,
              state: state.maybeWhen(
                submit: () => ButtonState.loading,
                orElse: () => ButtonState.enable,
              ),
              onPressed: () => cubit.onCreateSupplier(context),
            ),
            ...cubit.supplier.value != null
                ? [
                    SizedBox(height: 12),
                    TextButton.icon(
                      label: Text(context.strings.deleteSupplier),
                      icon: SvgPicture.asset(
                        AppIcons.icDelete,
                        width: 18,
                        height: 18,
                        colorFilter: ColorFilter.mode(AppColors.cRed, BlendMode.srcIn),
                      ),
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.cRed,
                        textStyle: context.textStyles.textStyle16.copyWith(
                          fontWeight: FontWeight.w500,
                          height: 1.5,
                        ),
                        iconColor: AppColors.cRed,
                      ),
                      onPressed: () => cubit.onDeleteSupplier(context),
                    ),
                  ]
                : [],
          ],
        );
      },
    );
  }
}
