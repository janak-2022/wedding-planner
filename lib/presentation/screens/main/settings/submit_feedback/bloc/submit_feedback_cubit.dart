import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'submit_feedback_cubit.freezed.dart';
part 'submit_feedback_state.dart';

class SubmitFeedbackCubit extends Cubit<SubmitFeedbackState> {
  SubmitFeedbackCubit() : super(SubmitFeedbackState.initial());
}
