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
      appBar: AppBarWidget(title: context.strings.addGuest),
      body: SingleChildScrollView(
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
              GuestRelationshipsWidget(),
              SizedBox(height: 10),
              _GuestAddressWidget(),
              SizedBox(height: 10),
              _GuestNotesWidget(),
              SizedBox(height: 10),
              GuestAccommodationsWidget(),
              SizedBox(height: 10),
              GuestExtraFieldsWidget(),
              SizedBox(height: 10),
              GuestGiftWidget(),
              SizedBox(height: 10),
              _AttachmentWidget(),
              SizedBox(height: 32),
              BlocBuilder<CreateGuestCubit, CreateGuestState>(
                builder: (context, state) {
                  return ButtonWidget.elevated(
                    text: context.strings.save,
                    autoResize: false,
                    state: state.maybeWhen(
                      loading: () => ButtonState.loading,
                      orElse: () => ButtonState.enable,
                    ),
                    onPressed: () => cubit.onCreateGuest(context),
                  );
                },
              ),
            ],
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
    final cubit = context.read<CreateGuestCubit>();

    return TextButton.icon(
      onPressed: () => cubit.onSelectImage(context),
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
