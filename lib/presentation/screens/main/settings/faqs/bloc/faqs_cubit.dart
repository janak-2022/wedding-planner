import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'faqs_cubit.freezed.dart';
part 'faqs_state.dart';

class FaqsCubit extends Cubit<FaqsState> {
  FaqsCubit(this._getFaqsUC) : super(const FaqsState.initial());

  final GetFaqsUC _getFaqsUC;

  final controller = TextEditingController();

  void init() => _getFaqs();

  Future<void> _getFaqs() async {
    emit(const FaqsState.loading());
    (await _getFaqsUC()).fold(
      (error) => emit(FaqsState.failed(error.message)),
      (response) {
        emit(FaqsState.success(response, response));
      },
    );
  }

  void search(String query) {
    final items = state.items.map((e) {
      final faqs = e.faqs.where((faq) {
        return faq.question.toLowerCase().contains(query.toLowerCase());
      }).toList();

      return e.copyWith(faqs: faqs);
    }).toList();

    final faqs = items.where((e) => e.faqs.isNotEmpty);

    emit(FaqsState.success(state.items, [...faqs]));
  }

  void filter(List<FaqsCategory> items) {
    emit(FaqsState.success(state.items, [...items]));
  }
}
