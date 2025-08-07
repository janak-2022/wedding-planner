part of 'faqs_cubit.dart';

@freezed
class FaqsState with _$FaqsState {
  const factory FaqsState.initial() = _Initial;

  const factory FaqsState.loading() = _Loading;

  const factory FaqsState.success(List<Faqs> items) = _Success;

  const factory FaqsState.failed(String message) = _Failed;
}
