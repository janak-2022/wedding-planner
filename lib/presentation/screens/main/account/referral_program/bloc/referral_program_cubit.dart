import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'referral_program_cubit.freezed.dart';
part 'referral_program_state.dart';

class ReferralProgramCubit extends Cubit<ReferralProgramState> {
  ReferralProgramCubit() : super(const ReferralProgramState.initial());
}
