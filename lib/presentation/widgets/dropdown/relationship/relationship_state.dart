part of 'relationship_cubit.dart';

@freezed
class RelationshipState with _$RelationshipState {
  const factory RelationshipState.initial() = _Initial;

  const factory RelationshipState.loading() = _Loading;

  const factory RelationshipState.success() = _Success;

  const factory RelationshipState.failed() = _Failed;
}
