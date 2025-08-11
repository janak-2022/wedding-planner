part of 'faqs_cubit.dart';

@freezed
class FaqsState with _$FaqsState {
  const factory FaqsState.initial() = _Initial;

  const factory FaqsState.loading() = _Loading;

  const factory FaqsState.success(
    List<FaqsCategory> items,
    List<FaqsCategory> filtered,
  ) = _Success;

  const factory FaqsState.failed(String message) = _Failed;
}

extension FaqsStateX on FaqsState {
  List<FaqsCategory> get items => maybeWhen(
    success: (items, filtered) => items,
    orElse: () => const [],
  );
}
