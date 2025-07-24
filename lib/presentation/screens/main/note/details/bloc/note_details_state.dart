part of 'note_details_cubit.dart';

@freezed
class NoteDetailsState with _$NoteDetailsState {
  const factory NoteDetailsState.initial() = _Initial;

  const factory NoteDetailsState.loading() = _Loading;

  const factory NoteDetailsState.success() = _Success;

  const factory NoteDetailsState.failed() = _Failed;
}
