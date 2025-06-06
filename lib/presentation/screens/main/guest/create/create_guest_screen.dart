import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class CreateGuestScreen extends StatefulWidget {
  const CreateGuestScreen({super.key});

  @override
  State<CreateGuestScreen> createState() => _CreateGuestScreenState();
}

class _CreateGuestScreenState extends State<CreateGuestScreen> {
  @override
  void initState() {
    super.initState();
    context.read<CreateGuestCubit>().init(context);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateGuestCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.guest,
      builder: (context, snapshot, child) {
        return ScaffoldWidget(
          appBar: AppBarWidget(
            title: snapshot != null
                ? context.strings.guestSummary
                : context.strings.addGuest,
            onBack: () => context.pop(snapshot),
          ),
          body: child ?? SizedBox.shrink(),
        );
      },
      child: BlocBuilder<CreateGuestCubit, CreateGuestState>(
        buildWhen: (_, state) {
          return state.maybeWhen(submit: () => false, orElse: () => true);
        },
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
                    GuestCompanionWidget(
                      firstname: cubit.firstname,
                      lastname: cubit.lastname,
                      status: cubit.status,
                      details: cubit.details,
                      age: cubit.age,
                      gender: cubit.gender,
                      ageGroup: cubit.ageGroup,
                      table: cubit.table,
                      menu: cubit.menu,
                      event: cubit.event,
                      tags: cubit.tags,
                    ),
                    SizedBox(height: 10),
                    GuestCompanionsListWidget(),
                    SizedBox(height: 10),
                    GuestRelationshipsWidget(notifier: cubit.relation),
                    SizedBox(height: 10),
                    _GuestAddressWidget(),
                    SizedBox(height: 10),
                    _GuestNotesWidget(),
                    SizedBox(height: 10),
                    GuestAccommodationsWidget(notifier: cubit.accommodation),
                    SizedBox(height: 10),
                    GuestExtraFieldsWidget(),
                    SizedBox(height: 10),
                    GuestGiftWidget(),
                    SizedBox(height: 10),
                    AttachmentWidget(
                      attachments: cubit.attachments,
                      foregroundColor: Theme.of(context).primaryColorDark,
                      onDelete: (String value, int index) {
                        if (value.isLocalFile) {
                          final items = [...cubit.attachments.value];
                          cubit.attachments.value = items..removeAt(index);
                        } else {
                          cubit.onDeleteAttachment(context, value);
                        }
                      },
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

class _ButtonContainerWidget extends StatelessWidget {
  const _ButtonContainerWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateGuestCubit>();

    return BlocBuilder<CreateGuestCubit, CreateGuestState>(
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
              onPressed: () => cubit.onCreateGuest(context),
            ),
            ...cubit.guest.value != null
                ? [
                    SizedBox(height: 16),
                    TextButton.icon(
                      label: Text(context.strings.deleteMainGuest),
                      icon: SvgPicture.asset(
                        AppIcons.icDelete,
                        width: 18,
                        height: 18,
                        colorFilter: ColorFilter.mode(
                          AppColors.cRed,
                          BlendMode.srcIn,
                        ),
                      ),
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.cRed,
                        textStyle: context.textStyles.textStyle16.copyWith(
                          fontWeight: FontWeight.w500,
                          height: 1.5,
                        ),
                        iconColor: AppColors.cRed,
                      ),
                      onPressed: () {
                        cubit.onDeleteGuest(context, cubit.guest.value?.id);
                      },
                    ),
                  ]
                : [],
          ],
        );
      },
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
      textInputAction: TextInputAction.next,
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
      textInputAction: TextInputAction.next,
    );
  }
}
