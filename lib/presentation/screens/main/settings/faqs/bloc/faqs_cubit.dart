import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'faqs_cubit.freezed.dart';
part 'faqs_state.dart';

class FaqsCubit extends Cubit<FaqsState> {
  FaqsCubit(this._getFaqsUC) : super(const FaqsState.initial());

  final GetFaqsUC _getFaqsUC;

  final 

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

  void filter(List<FaqsCategory> items) {
    emit(FaqsState.success(state.items, [...items]));
  }
}
