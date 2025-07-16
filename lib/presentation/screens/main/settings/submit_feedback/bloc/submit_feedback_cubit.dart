import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'submit_feedback_state.dart';

class SubmitFeedbackCubit extends Cubit<SubmitFeedbackState> {
  SubmitFeedbackCubit() : super(SubmitFeedbackInitial());
}
