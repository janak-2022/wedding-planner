part of 'timetables_cubit.dart';

@freezed
class TimetablesState with _$TimetablesState {
  const factory TimetablesState.initial() = _Initial;

  const factory TimetablesState.refresh() = _Refreshing;

  const factory TimetablesState.loading() = _Loading;

  const factory TimetablesState.success(
    List<Timetable> items,
    List<Timetable> templates,
  ) = _Success;

  const factory TimetablesState.failed(String message) = _Failed;
}

extension TimetablesStateX on TimetablesState {
  List<Timetable> get items => maybeWhen(
    success: (items, _) => [...items],
    orElse: () => <Timetable>[],
  );

  List<Timetable> get templates => maybeWhen(
    success: (_, items) => items,
    orElse: () => <Timetable>[],
  );
}
