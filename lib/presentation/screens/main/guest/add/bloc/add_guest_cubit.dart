import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'add_guest_cubit.freezed.dart';

part 'add_guest_state.dart';

class AddGuestCubit extends Cubit<AddGuestState> {
  AddGuestCubit() : super(const AddGuestState.initial());

  final firstname = TextEditingController();
  final lastname = TextEditingController();
  final age = TextEditingController();
  final gender = ValueNotifier<String?>(null);

  final status = ValueNotifier<String?>(null);
  final guestDetails = ValueNotifier(false);
  final guestType = ValueNotifier<String?>(null);
  final table = ValueNotifier<Dropdown?>(null);
  final menu = ValueNotifier<String?>(null);
  final event = ValueNotifier<String?>(null);
  final relation = ValueNotifier<String?>(null);
  final address = TextEditingController();
  final notes = TextEditingController();
  final accommodation = ValueNotifier<String?>(null);
  final giftDetails = ValueNotifier(false);
}
