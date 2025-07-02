import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'timetable_cubit.freezed.dart';
part 'timetable_state.dart';

class TimetableCubit extends Cubit<TimetableState> {
  TimetableCubit() : super(const TimetableState.initial());

  // ValueNotifier to hold the list of events
  final ValueNotifier<List<TimetableEventData>> events = ValueNotifier([]);

  void loadEvents() {
    emit(const TimetableState.loading());

    // Simulate loading with sample data based on the image
    Future.delayed(Duration(milliseconds: 500), () {
      events.value = _getSampleEvents();
      emit(const TimetableState.success());
    });
  }

  void onCreateEvent(BuildContext context) {
    // TODO: Navigate to create event screen
    // For now, just add a sample event
    final newEvent = TimetableEventData(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: 'New Ceremony',
      description: 'Open the Tradebase app to get started.',
      imageUrl:
          'https://images.unsplash.com/photo-1606216794074-735e91aa2c92?w=400',
    );

    events.value = [...events.value, newEvent];
  }

  void onEventTap(BuildContext context, TimetableEventData event) {
    EventDetailsRoute().push<void>(context);
  }

  List<TimetableEventData> _getSampleEvents() {
    return [
      TimetableEventData(
        id: '1',
        title: 'Music Ceremony',
        description: 'Open the Tradebase app to get started.',
        imageUrl:
            'https://images.unsplash.com/photo-1519741497674-611481863552?w=400',
      ),
      TimetableEventData(
        id: '2',
        title: 'Afternoon Ceremony',
        description: 'Open the Tradebase app to get started.',
        imageUrl:
            'https://images.unsplash.com/photo-1606216794074-735e91aa2c92?w=400',
      ),
      TimetableEventData(
        id: '3',
        title: 'Music Ceremony',
        description: 'Open the Tradebase app to get started.',
        imageUrl:
            'https://images.unsplash.com/photo-1511285560929-80b456fea0bc?w=400',
      ),
      TimetableEventData(
        id: '4',
        title: 'Lunch Ceremony',
        description: 'Open the Tradebase app to get started.',
        imageUrl:
            'https://images.unsplash.com/photo-1464366400600-7168b8af9bc3?w=400',
      ),
    ];
  }

  @override
  Future<void> close() {
    events.dispose();
    return super.close();
  }
}
