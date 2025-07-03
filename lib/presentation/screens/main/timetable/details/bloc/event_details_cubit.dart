import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'event_details_cubit.freezed.dart';
part 'event_details_state.dart';

class EventDetailsCubit extends Cubit<EventDetailsState> {
  EventDetailsCubit() : super(const EventDetailsState.initial());

  final image = ValueNotifier(null);

  final eventActivityList = [
    EventActivityData(
      id: '0',
      title: 'Bridal Hair & Makeup',
      date: 'Thursday, 5:00 AM-6:00 AM',
      description:
          'Planning bridal hair and makeup is a crucial part of preparing for a wedding. Here are steps and considerations to ensure that the bride looks her best on her big day',
    ),
    EventActivityData(
      id: '1',
      title: 'Photographer',
      date: 'Thursday, 6:00 AM-7:00 AM',
      description: 'Add a Notes...',
    ),
  ];

  Future<void> openEditEventDialog(BuildContext context) async {
    final result = await showFixedHeightBottomSheetDialog<GuestFilterData>(
      context,
      child: EditEventWidget(),
      isDraggable: true,
      fixedHeight: MediaQuery.of(context).size.height * 0.6,
    );

    if (result != null) {}
  }
}
