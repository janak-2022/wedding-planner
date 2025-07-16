import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class CreateTimetableScreen extends StatefulWidget {
  const CreateTimetableScreen({super.key});

  @override
  State<CreateTimetableScreen> createState() => _CreateTimetableScreenState();
}

class _CreateTimetableScreenState extends State<CreateTimetableScreen> {
  @override
  void initState() {
    super.initState();
    context.read<CreateTimetableCubit>().init(context);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateTimetableCubit>();

    return ScaffoldWidget(
      safeArea: false,
      bottomNavigationBar:
          BlocBuilder<CreateTimetableCubit, CreateTimetableState>(
            builder: (context, state) {
              return BottomContainerWidget(
                child: ButtonWidget.elevated(
                  text: context.strings.save,
                  autoResize: false,
                  state: state.maybeWhen(
                    submit: () => ButtonState.loading,
                    orElse: () => ButtonState.enable,
                  ),
                  onPressed: () => cubit.onSaveTimetable(context),
                ),
              );
            },
          ),
      body: BlocBuilder<CreateTimetableCubit, CreateTimetableState>(
        buildWhen: (_, state) =>
            state.maybeWhen(submit: () => false, orElse: () => true),
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => Center(child: LoadingWidget()),
            orElse: () => NestedScrollView(
              headerSliverBuilder: (context, _) => [
                ValueListenableBuilder(
                  valueListenable: cubit.image,
                  builder: (context, snapshot, _) {
                    return CollapsibleAppBar(
                      titleBuilder: (_) => context.strings.timetable,
                      cover: snapshot,
                      expandedHeight: 260,
                      expandedForegroundColor: Colors.white,
                      collapsedForegroundColor: AppColors.cTextDark,
                      onBack: () async {
                        final result = await showSaveConfirmationAlert(context);
                        if (result == true) {
                          cubit.onSaveTimetable(context);
                        } else {
                          context.pop();
                        }
                      },
                      actionsBuilder: (context, collapsed) {
                        return IconButton(
                          onPressed: () =>
                              cubit.onSelectImage(context, snapshot),
                          icon: Icon(Icons.add_photo_alternate_outlined),
                          style: IconButton.styleFrom(
                            foregroundColor: collapsed
                                ? AppColors.cTextDark
                                : Colors.white,
                            minimumSize: const Size(40, 40),
                            padding: EdgeInsets.symmetric(horizontal: 20),
                          ),
                        );
                      },
                    );
                  },
                ),
              ],
              body: Form(
                key: cubit.formKey,
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      InputTextWidget(
                        controller: cubit.title,
                        hintText: context.strings.eventTitle,
                        prefixIcon: SvgPicture.asset(AppIcons.icEvent),
                        textCapitalization: TextCapitalization.words,
                        inputFormatters: [CapitalizeWordsFormatter()],
                        validator: (value) =>
                            context.validator.validateEmptyField(
                              value,
                              context.strings.erEventNameEmpty,
                            ),
                      ),
                      SizedBox(height: 10),
                      ValueListenableBuilder(
                        valueListenable: cubit.date,
                        builder: (context, snapshot, _) {
                          return DatePickerWidget(
                            hintText: context.strings.date,
                            selected: snapshot,
                            onDateChange: (value) => cubit.date.value = value,
                            validator: (value) =>
                                context.validator.validateEmptyField(
                                  value,
                                  context.strings.erEventDateEmpty,
                                ),
                          );
                        },
                      ),
                      SizedBox(height: 10),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: ValueListenableBuilder(
                              valueListenable: cubit.startTime,
                              builder: (context, snapshot, _) {
                                return TimePickerWidget(
                                  hintText: context.strings.startTime,
                                  selected: snapshot,
                                  onTimeChange: (value) =>
                                      cubit.startTime.value = value,
                                  validator: (value) =>
                                      context.validator.validateEmptyField(
                                        value,
                                        context.strings.erStartTimeEmpty,
                                      ),
                                );
                              },
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: ValueListenableBuilder(
                              valueListenable: cubit.endTime,
                              builder: (context, snapshot, _) {
                                return TimePickerWidget(
                                  hintText: context.strings.endTime,
                                  selected: snapshot,
                                  onTimeChange: (value) =>
                                      cubit.endTime.value = value,
                                  validator: (value) =>
                                      context.validator.validateEmptyField(
                                        value,
                                        context.strings.erEndTimeEmpty,
                                      ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      InputTextWidget(
                        controller: cubit.description,
                        hintText: context.strings.addANotes,
                        maxLines: 5,
                        maxLength: 400,
                        autoValidateMode: AutovalidateMode.onUserInteraction,
                        validator: (value) =>
                            context.validator.validateEmptyField(
                              value,
                              context.strings.erEventNoteEmpty,
                            ),
                      ),
                      _TimetableActivitiesWidget(),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _TimetableActivitiesWidget extends StatelessWidget {
  const _TimetableActivitiesWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateTimetableCubit>();

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ValueListenableBuilder(
          valueListenable: cubit.activities,
          builder: (context, snapshot, _) {
            return snapshot.isNotEmpty
                ? ListView.builder(
                    itemCount: snapshot.length,
                    shrinkWrap: true,
                    padding: EdgeInsets.symmetric(vertical: 20),
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final item = snapshot[index];

                      final timeSlot = item.date?.formatSlot(
                        startTime:
                            item.startTime ?? TimeOfDay(hour: 0, minute: 0),
                        endTime:
                            item.endTime ?? TimeOfDay(hour: 23, minute: 59),
                      );

                      return Stack(
                        children: [
                          EventActivityDetailsWidget(
                            index: index,
                            length: snapshot.length,
                            name: item.name,
                            date: timeSlot ?? context.strings.notAssigned,
                            note: item.note,
                          ),
                          Positioned(
                            top: 0,
                            right: 30,
                            child: IconButton(
                              onPressed: () =>
                                  cubit.onActivitySelected(context, item: item),
                              icon: SvgPicture.asset(
                                AppIcons.icEditDropdown,
                                width: 16,
                                height: 16,
                              ),
                              style: IconButton.styleFrom(
                                iconSize: 26,
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                padding: EdgeInsets.symmetric(
                                  vertical: 12,
                                  horizontal: 12,
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  )
                : SizedBox(height: 20);
          },
        ),
        TextButton.icon(
          label: Text(context.strings.addNewActivity),
          icon: Icon(Icons.add_circle_outline),
          style: TextButton.styleFrom(
            foregroundColor: Theme.of(context).primaryColor,
            textStyle: context.textStyles.textStyle16.copyWith(
              fontWeight: FontWeight.w500,
              height: 1.5,
            ),
            iconSize: 20,
          ),
          onPressed: () => cubit.onActivitySelected(context),
        ),
      ],
    );
  }
}
