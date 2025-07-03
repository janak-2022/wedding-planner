import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'timetables_cubit.freezed.dart';
part 'timetables_state.dart';

class TimetablesCubit extends Cubit<TimetablesState> {
  TimetablesCubit() : super(const TimetablesState.initial());

  final events = ValueNotifier<List<TimetableEventData>>([]);

  void init() {
    emit(const TimetablesState.loading());

    Future.delayed(Duration(milliseconds: 500), () {
      events.value = _getSampleEvents();
      emit(const TimetablesState.success());
    });
  }


  void onCreateTimetable(BuildContext context) {
    CreateTimetableRoute().push<dynamic>(context);
  }

  void onEventDetails(BuildContext context, {String? id}) {
    EventDetailsRoute(id: id).push<void>(context);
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
