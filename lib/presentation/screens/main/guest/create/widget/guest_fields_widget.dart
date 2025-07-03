import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class GuestExtraFieldsWidget extends StatelessWidget {
  const GuestExtraFieldsWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateGuestCubit>();

    return Column(
      children: [
        ValueListenableBuilder(
          valueListenable: cubit.fields,
          builder: (context, snapshot, _) {
            return snapshot.isNotEmpty
                ? ListView.separated(
                    itemCount: snapshot.length,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    separatorBuilder: (_, __) => SizedBox(height: 10),
                    padding: EdgeInsets.only(bottom: 16),
                    itemBuilder: (context, index) {
                      return InputTextWidget(
                        key: ValueKey(snapshot[index].id),
                        controller: cubit.fieldControllers[index],
                        hintText: snapshot[index].key ?? '',
                        textInputAction: TextInputAction.done,
                        autoValidateMode: AutovalidateMode.onUserInteraction,
                        prefixIcon: SvgPicture.asset(AppIcons.icField),
                        suffixIcon: IconButton(
                          icon: Icon(
                            Icons.cancel,
                            color: Theme.of(context).primaryColor,
                          ),
                          onPressed: () {
                            cubit.fieldControllers.removeAt(index);
                            cubit.fields.value = [...snapshot]..removeAt(index);
                          },
                        ),
                      );
                    },
                  )
                : SizedBox.shrink();
          },
        ),
        DashButtonWidget(
          autoResize: false,
          text: context.strings.addNewField,
          prefixIcon: Icon(Icons.add_circle_outline_rounded, size: 24),
          foregroundColor: Theme.of(context).primaryColorDark,
          onPressed: () async {
            final result =
                await showFixedHeightBottomSheetDialog<DynamicFieldParams>(
                  context,
                  fixedHeight: 400,
                  child: _FieldCreateWidget(),
                );

            if (result != null) {
              final cubit = context.read<CreateGuestCubit>();
              final id = cubit.fields.value.length + 1;
              final item = result.copyWith(id: '$id}');
              cubit.fieldControllers.add(TextEditingController());
              cubit.fields.value = [...cubit.fields.value, item];
            }
          },
        ),
      ],
    );
  }
}

class _FieldCreateWidget extends StatefulWidget {
  const _FieldCreateWidget();

  @override
  State<_FieldCreateWidget> createState() => _FieldCreateWidgetState();
}

class _FieldCreateWidgetState extends State<_FieldCreateWidget> {
  final formKey = GlobalKey<FormState>();

  final name = TextEditingController();
  final defaultMenu = ValueNotifier(false);

  @override
  void dispose() {
    name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final items = [context.strings.bookedVehicle, context.strings.newMenu];

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              context.strings.addNewField,
              style: context.textStyles.textStyle22.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 16),
            ItemSelectionListWidget(
              items: items,
              onChanged: (value, index) {
                defaultMenu.value = index == items.length - 1;
                name.text = index == items.length - 1 ? '' : items[index];
              },
            ),
            SizedBox(height: 16),
            ValueListenableBuilder(
              valueListenable: defaultMenu,
              builder: (context, snapshot, child) {
                return snapshot && child != null ? child : SizedBox.shrink();
              },
              child: InputTextWidget(
                controller: name,
                hintText: context.strings.enterFieldName,
                textInputAction: TextInputAction.done,
                autoValidateMode: AutovalidateMode.onUserInteraction,
                prefixIcon: SvgPicture.asset(AppIcons.icField),
                validator: (value) => context.validator.validateEmptyField(
                  value,
                  context.strings.erFieldNameEmpty,
                ),
              ),
            ),
            Spacer(),
            ButtonWidget.elevated(
              text: context.strings.save,
              autoResize: false,
              onPressed: () {
                if (formKey.currentState?.validate() ?? false) {
                  if (name.text.trim().isNotEmpty) {
                    context.pop(DynamicFieldParams(key: name.text.trim()));
                  } else {
                    context.strings.erFieldNameSelect.showToast();
                  }
                }
              },
            ),
            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
