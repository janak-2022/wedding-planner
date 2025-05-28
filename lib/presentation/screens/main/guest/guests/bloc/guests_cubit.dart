import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'guests_cubit.freezed.dart';
part 'guests_state.dart';

class GuestsCubit extends Cubit<GuestsState> {
  GuestsCubit() : super(const GuestsState.initial());

  final sortByValue = ValueNotifier<String?>(null);
  final filterValue = ValueNotifier<String?>(null);
  final guestType = ValueNotifier<String?>(null);
}
