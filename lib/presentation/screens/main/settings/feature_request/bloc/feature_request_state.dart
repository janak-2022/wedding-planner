part of 'feature_request_cubit.dart';

@freezed
class FeatureRequestState with _$FeatureRequestState {
  const factory FeatureRequestState.initial() = _Initial;

  const factory FeatureRequestState.loading() = _Loading;

  const factory FeatureRequestState.success() = _Success;

  const factory FeatureRequestState.failed() = _Failed;
}
