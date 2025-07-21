import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'earnings_cubit.freezed.dart';

part 'earnings_state.dart';

class EarningsCubit extends Cubit<EarningsState> {
  EarningsCubit() : super(const EarningsState.initial());

  final selectedTabIndex = ValueNotifier(0);
  final totalEarnings = ValueNotifier('€150.00');

  final earningsData = ValueNotifier<List<FlSpot>>([
    const FlSpot(0, 30),
    const FlSpot(1, 45),
    const FlSpot(2, 35),
    const FlSpot(3, 50),
    const FlSpot(4, 40),
    const FlSpot(5, 60),
    const FlSpot(6, 55),
    const FlSpot(7, 70),
    const FlSpot(8, 70),
    const FlSpot(9, 70),
    const FlSpot(10, 70),
    const FlSpot(11, 70),
  ]);

  final transactions = ValueNotifier<List<TransactionData>>([
    TransactionData(
      name: 'Reena Malik',
      date: '20.10.2023 13:45',
      amount: '+€50.00',
    ),
    TransactionData(
      name: 'John Smith',
      date: '19.10.2023 10:30',
      amount: '+€75.00',
    ),
    TransactionData(
      name: 'Sarah Johnson',
      date: '18.10.2023 15:20',
      amount: '+€25.00',
    ),
  ]);

  void onTabChanged(int index) {
    selectedTabIndex.value = index;
    // Here you would typically fetch different data based on the tab
    // For now, we'll just update the UI
  }

  void onWithdrawPressed() {
    // Handle withdraw action
    'Withdraw functionality coming soon'.showToast();
  }

  Future<void> loadEarningsData({bool refresh = false}) async {
    if (refresh) {
      emit(const EarningsState.refresh());
    } else {
      emit(const EarningsState.loading());
    }

    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));

    // Here you would typically fetch data from your API
    // For now, we'll use the default data

    emit(const EarningsState.success());
  }
}

class TransactionData {
  final String name;
  final String date;
  final String amount;

  TransactionData({
    required this.name,
    required this.date,
    required this.amount,
  });
}
