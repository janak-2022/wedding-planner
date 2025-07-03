import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class CreateTimetableScreen extends StatefulWidget {
  const CreateTimetableScreen({super.key});

  @override
  State<CreateTimetableScreen> createState() => _CreateTimetableScreenState();
}

class _CreateTimetableScreenState extends State<CreateTimetableScreen> {
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateTimetableCubit>();

    return ScaffoldWidget(
      safeArea: false,
      body: NestedScrollView(
        headerSliverBuilder: (context, _) {
          return [
            ValueListenableBuilder(
              valueListenable: cubit.image,
              builder: (context, snapshot, _) {
                return CollapsibleAppBar(
                  title: context.strings.timetable,
                  backgroundImage: snapshot,
                  expandedHeight: 260,
                  expandedForegroundColor: Colors.white,
                  collapsedForegroundColor: AppColors.cTextDark,
                  actionsBuilder: (context, collapsed) {
                    return IconButton(
                      onPressed: () => cubit.onSelectImage(context),
                      icon: SvgPicture.asset(
                        AppIcons.icEditDropdown,
                        width: 20,
                        height: 20,
                        colorFilter: ColorFilter.mode(
                          collapsed ? AppColors.cTextDark : Colors.white,
                          BlendMode.srcATop,
                        ),
                      ),
                      style: IconButton.styleFrom(minimumSize: const Size(40, 40)),
                    );
                  },
                );
              },
            ),
          ];
        },
        body: Padding(
          padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InputTextWidget(controller: cubit.title, hintText: 'Event Title'),
              SizedBox(height: 10),
              ValueListenableBuilder(
                valueListenable: cubit.date,
                builder: (context, snapshot, _) {
                  return DatePickerWidget(
                    hintText: context.strings.date,
                    selected: snapshot,
                    onDateChange: (value) {
                      cubit.date.value = value;
                    },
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
                          hintText: 'Start Time',
                          onTimeChange: (value) {
                            cubit.startTime.value = snapshot;
                          },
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
                          hintText: 'End Time',
                          onTimeChange: (value) {
                            cubit.endTime.value = snapshot;
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
