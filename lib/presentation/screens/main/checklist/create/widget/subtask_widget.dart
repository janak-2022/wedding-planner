import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class SubtaskWidget extends StatelessWidget {
  const SubtaskWidget({super.key, required this.subtask});

  final ValueNotifier<List<Subtask>> subtask;

  void _onSubtaskUpdate(Subtask e, int index) {
    final item = e.copyWith(isCompleted: !e.isCompleted);
    subtask.value = [...subtask.value].updateAt(index, item);
  }

  void _onSubtaskDelete(int index) {
    subtask.value = [...subtask.value]..removeAt(index);
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: subtask,
      builder: (context, snapshot, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.strings.subtasks,
              style: context.textStyles.textStyle16.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            ListView.separated(
              itemCount: snapshot.length,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              padding: EdgeInsets.only(top: snapshot.isNotEmpty ? 10 : 0),
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final item = snapshot[index];

                return InkWell(
                  key: ValueKey(index),
                  borderRadius: const BorderRadius.all(Radius.circular(14)),
                  onTap: () => _showSubtaskCreateDialog(context, index: index),
                  child: BorderedContainerWidget(
                    padding: EdgeInsets.only(left: 14),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CheckboxWidget(
                          value: item.isCompleted,
                          onChanged: (value) => _onSubtaskUpdate(item, index),
                        ),
                        SizedBox(width: 10),
                        Text(
                          item.title,
                          style: context.textStyles.textStyle16.copyWith(
                            color: Theme.of(context).primaryColorDark,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Spacer(),
                        IconButton(
                          onPressed: () => _onSubtaskDelete(index),
                          icon: SvgPicture.asset(
                            AppIcons.icDelete,
                            width: 24,
                            height: 24,
                            colorFilter: ColorFilter.mode(
                              AppColors.cRed,
                              BlendMode.srcIn,
                            ),
                          ),
                          style: IconButton.styleFrom(
                            padding: EdgeInsets.all(14),
                            tapTargetSize: MaterialTapTargetSize.padded,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            SizedBox(height: 10),
            ButtonWidget.outline(
              text: context.strings.addSubtask,
              autoResize: false,
              prefixIcon: SvgPicture.asset(
                AppIcons.icEditCountdown,
                width: 24,
                height: 24,
              ),
              onPressed: () => _showSubtaskCreateDialog(context),
            ),
          ],
        );
      },
    );
  }

  Future<void> _showSubtaskCreateDialog(
    BuildContext context, {
    int index = -1,
  }) async {
    final item = index > -1 ? subtask.value[index] : Subtask();

    final result = await showFixedHeightBottomSheetDialog<Subtask>(
      context,
      fixedHeight: 250,
      child: _SubtaskCreateWidget(item: item),
    );

    if (result != null) {
      if (index == -1) {
        subtask.value = [...subtask.value, result];
      } else {
        subtask.value = [...subtask.value].updateAt(index, result);
      }
    }
  }
}

class _SubtaskCreateWidget extends StatefulWidget {
  const _SubtaskCreateWidget({required this.item});

  final Subtask item;

  @override
  State<_SubtaskCreateWidget> createState() => _SubtaskCreateWidgetState();
}

class _SubtaskCreateWidgetState extends State<_SubtaskCreateWidget> {
  final formKey = GlobalKey<FormState>();

  final name = TextEditingController();

  @override
  void initState() {
    super.initState();
    name.text = widget.item.title;
  }

  @override
  void dispose() {
    name.dispose();
    super.dispose();
  }

  void _onSaveSubtask() {
    if (formKey.currentState?.validate() ?? false) {
      final item = widget.item.copyWith(title: name.text.trim());
      context.pop(item);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.item.title.isNotEmpty
                  ? context.strings.editSubtask
                  : context.strings.addSubtask,
              style: context.textStyles.textStyle22.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 16),
            InputTextWidget(
              controller: name,
              hintText: context.strings.enterSubtask,
              textInputAction: TextInputAction.done,
              autoValidateMode: AutovalidateMode.onUserInteraction,
              validator: (value) => context.validator.validateEmptyField(
                value,
                context.strings.erSubtaskEmpty,
              ),
            ),
            Spacer(),
            ButtonWidget.elevated(
              text: context.strings.save,
              autoResize: false,
              onPressed: () => _onSaveSubtask(),
            ),
            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
