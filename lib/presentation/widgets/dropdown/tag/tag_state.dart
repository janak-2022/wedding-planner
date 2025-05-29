part of 'tag_cubit.dart';

@freezed
class TagState with _$TagState {
  const factory TagState.initial() = _Initial;

  const factory TagState.loading() = _Loading;

  const factory TagState.success() = _Success;

  const factory TagState.failed() = _Failed;
}
