import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'create_countdown_cubit.freezed.dart';
part 'create_countdown_state.dart';

class CreateCountdownCubit extends Cubit<CreateCountdownState> {
  CreateCountdownCubit() : super(const CreateCountdownState.initial());

  // Mock data for demonstration
  final String partner1Name = 'James';
  final String partner2Name = 'Marie';
  final DateTime weddingDate = DateTime(2024, 8, 12, 12, 0, 0);

  // ValueNotifiers for reactive UI updates
  final remaining = ValueNotifier<Duration>(Duration());
  Timer? _timer;

  // Form-related ValueNotifiers
  final titleController = ValueNotifier<TextEditingController>(
    TextEditingController(),
  );
  final selectedDate = ValueNotifier<DateTime?>(null);
  final selectedLayout = ValueNotifier<String?>(null);
  final selectedImage = ValueNotifier<String?>(null);
  final showInWidget = ValueNotifier<bool>(true);
  final enableNotification = ValueNotifier<bool>(true);

  void init() {
    _updateCountdown();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (_) => _updateCountdown(),
    );
  }

  void _updateCountdown() {
    final now = DateTime.now();
    final newRemaining = weddingDate.difference(now).isNegative
        ? Duration.zero
        : weddingDate.difference(now);
    remaining.value = newRemaining;
  }

  // Form change methods
  void onDateChanged(DateTime? date) {
    selectedDate.value = date;
  }

  void onLayoutChanged(String? layout) {
    selectedLayout.value = layout;
  }

  void onSelectImage(BuildContext context) async {
    final type = await showImagePick(context);
    // TODO: Handle image picking logic
    if (type != null) {
      selectedImage.value =
          'selected_image_path'; // Replace with actual image path
    }
  }

  void onShowInWidgetChanged(bool value) {
    showInWidget.value = value;
  }

  void onEnableNotificationChanged(bool value) {
    enableNotification.value = value;
  }

  void onSave(BuildContext context, GlobalKey<FormState> formKey) {
    if (formKey.currentState?.validate() ?? false) {
      // TODO: Save logic
      emit(CreateCountdownState.loading());
      // Simulate save operation
      Future.delayed(const Duration(seconds: 1), () {
        emit(CreateCountdownState.success());
        Navigator.of(context).pop();
      });
    }
  }

  void onDelete(BuildContext context) {
    // TODO: Delete logic
    emit(CreateCountdownState.loading());
    // Simulate delete operation
    Future.delayed(const Duration(seconds: 1), () {
      emit(CreateCountdownState.success());
      Navigator.of(context).pop();
    });
  }

  void onEditCountdown() {
    // TODO: Navigate to edit countdown screen
  }

  void onCreateCountdown(BuildContext context) {
    CreateCountdownRoute().push<void>(context);
  }

  void dispose() {
    _timer?.cancel();
    titleController.value.dispose();
  }
}
