import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class NoteDetailsScreen extends StatefulWidget {
  const NoteDetailsScreen({super.key});

  @override
  State<NoteDetailsScreen> createState() => _NoteDetailsScreenState();
}

class _NoteDetailsScreenState extends State<NoteDetailsScreen>
    with SingleTickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
    context.read<NoteDetailsCubit>().init(context);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<NoteDetailsCubit>();

    return ScaffoldWidget(
      appBar: AppBarWidget(
        title: context.strings.notes,
        onBack: () => cubit.onSaveNote(context),
        actions: [
          BlocBuilder<NoteDetailsCubit, NoteDetailsState>(
            builder: (context, state) {
              bool loading = state.maybeWhen(
                loading: () => true,
                orElse: () => false,
              );

              return ValueListenableBuilder(
                valueListenable: cubit.preview,
                builder: (context, snapshot, _) {
                  return IconButton(
                    onPressed: loading
                        ? null
                        : () => cubit.preview.value = !snapshot,
                    icon: SvgPicture.asset(
                      snapshot
                          ? AppIcons.icEditDropdown
                          : AppIcons.icPasswordVisible,
                      width: snapshot ? 22 : 18,
                      height: snapshot ? 22 : 18,
                      colorFilter: ColorFilter.mode(
                        AppColors.cTextDark,
                        BlendMode.srcATop,
                      ),
                    ),
                    style: IconButton.styleFrom(
                      minimumSize: const Size(40, 40),
                    ),
                  );
                },
              );
            },
          ),
          IconButton(
            icon: Icon(Icons.close_rounded),
            style: IconButton.styleFrom(minimumSize: const Size(40, 40)),
            onPressed: () => context.pop(cubit.data.value),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        child: Column(
          children: [
            Form(
              key: cubit.formKey,
              child: InputTextWidget(
                controller: cubit.title,
                hintText: context.strings.title,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.next,
                autoValidateMode: AutovalidateMode.onUserInteraction,
                prefixIcon: SvgPicture.asset(AppIcons.icNote),
                validator: (value) => context.validator.validateEmptyField(
                  value,
                  context.strings.erTitleEmpty,
                ),
              ),
            ),
            SizedBox(height: 16),
            Expanded(
              child: BorderedContainerWidget(
                padding: EdgeInsets.symmetric(horizontal: 10),
                background: AppColors.cTabBackground,
                child: ValueListenableBuilder(
                  valueListenable: cubit.preview,
                  builder: (context, snapshot, _) {
                    return snapshot
                        ? MarkupPreviewWidget(controller: cubit.description)
                        : MarkupEditorWidget(controller: cubit.description);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BlocBuilder<NoteDetailsCubit, NoteDetailsState>(
        builder: (context, state) {
          return BottomContainerWidget(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ButtonWidget.elevated(
                  text: context.strings.save,
                  state: state.maybeWhen(
                    loading: () => ButtonState.loading,
                    orElse: () => ButtonState.enable,
                  ),
                  onPressed: () => cubit.onSaveNote(context),
                ),
                ...cubit.data.value.id.isNotEmpty
                    ? [
                        SizedBox(height: 16),
                        DeleteButtonWidget(
                          name: context.strings.deleteNote,
                          onTap: () => cubit.onDeleteNote(context),
                        ),
                      ]
                    : [],
              ],
            ),
          );
        },
      ),
    );
  }
}
