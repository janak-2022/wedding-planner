part of 'notes_cubit.dart';

@freezed
class NotesState with _$NotesState {
  const factory NotesState.initial() = _Initial;

  const factory NotesState.loading() = _Loading;

  const factory NotesState.refresh() = _Refresh;

  const factory NotesState.success(List<dynamic> items) = _Success;

  const factory NotesState.failed(String message) = _Failed;
}
