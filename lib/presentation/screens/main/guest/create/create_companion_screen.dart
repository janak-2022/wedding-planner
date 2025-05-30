import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class CreateCompanionScreen extends StatelessWidget {
  const CreateCompanionScreen({super.key});

  void _onSaveCompanion(BuildContext context) {
    final cubit = context.read<CreateGuestCubit>();
    if (cubit.formKey.currentState?.validate() ?? false) {
      final item = Companion(
        firstName: cubit.firstname.text.trim(),
        lastName: cubit.lastname.text.trim(),
        status: cubit.status.value,
        age: int.tryParse(cubit.age.text.trim()) ?? 0,
        gender: cubit.gender.value,
        ageGroup: cubit.ageGroup.value,
        table: cubit.table.value?.id,
        menu: cubit.menu.value?.id,
        event: cubit.event.value?.id,
      );

      context.pop(item);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateGuestCubit>();

    return ScaffoldWidget(
      appBar: AppBarWidget(title: context.strings.addCompanion),
      bottomNavigationBar: BottomContainerWidget(
        child: ButtonWidget.elevated(
          text: context.strings.addCompanion,
          autoResize: false,
          onPressed: () => _onSaveCompanion(context),
        ),
      ),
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
                details: cubit.details..value = true,
                age: cubit.age,
                gender: cubit.gender,
                ageGroup: cubit.ageGroup,
                table: cubit.table,
                menu: cubit.menu,
                event: cubit.event,
              ),
              SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
