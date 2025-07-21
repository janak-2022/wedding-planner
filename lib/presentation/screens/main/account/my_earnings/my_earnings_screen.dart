import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:fl_chart/fl_chart.dart';
import 'bloc/my_earnings_cubit.dart';

class MyEarningsScreen extends StatefulWidget {
  const MyEarningsScreen({super.key});

  @override
  State<MyEarningsScreen> createState() => _MyEarningsScreenState();
}

class _MyEarningsScreenState extends State<MyEarningsScreen> {
  @override
  void initState() {
    super.initState();
    final cubit = context.read<MyEarningsCubit>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      cubit.loadEarningsData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<MyEarningsCubit>();

    return BlocBuilder<MyEarningsCubit, MyEarningsState>(
      builder: (context, state) {
        return ScaffoldWidget(
          appBar: AppBarWidget(
            title: context.strings.myEarnings,
          ),
          body: ColoredBox(
            color: AppColors.greenPrimary,
            child: Column(
              children: [
                ValueListenableBuilder<int>(
                  valueListenable: cubit.selectedTabIndex,
                  builder: (context, selectedIndex, _) {
                    return _TabSection(
                      selectedIndex: selectedIndex,
                      onTabChanged: (index) {
                        cubit.onTabChanged(index);
                      },
                    );
                  },
                ),
                Expanded(
                  child: Container(
                    child: state.maybeWhen(
                      loading: () => const Center(
                        child: LoadingWidget(),
                      ),
                      initial: () => const Center(
                        child: LoadingWidget(),
                      ),
                      refresh: () => const Center(
                        child: LoadingWidget(),
                      ),
                      orElse: () => SingleChildScrollView(
                        child: Column(
                          children: [
                            ValueListenableBuilder<String>(
                              valueListenable: cubit.totalEarnings,
                              builder: (context, totalEarnings, _) {
                                return _EarningsSummary(
                                  totalEarnings: totalEarnings,
                                );
                              },
                            ),
                            const SizedBox(height: 30),
                            ValueListenableBuilder<List<FlSpot>>(
                              valueListenable: cubit.earningsData,
                              builder: (context, earningsData, _) {
                                return _EarningsGraph(
                                  earningsData: earningsData,
                                );
                              },
                            ),
                            const SizedBox(height: 30),
                            ValueListenableBuilder<List<TransactionData>>(
                              valueListenable: cubit.transactions,
                              builder: (context, transactions, _) {
                                return _TransactionHistory(
                                  transactions: transactions,
                                );
                              },
                            ),
                            const SizedBox(height: 30),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          bottomNavigationBar: _WithdrawButton(
            onPressed: () => cubit.onWithdrawPressed(),
          ),
        );
      },
    );
  }
}

class _TabSection extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTabChanged;

  const _TabSection({
    required this.selectedIndex,
    required this.onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        children: [
          Expanded(
            child: _TabButton(
              text: 'Month',
              isSelected: selectedIndex == 0,
              onTap: () => onTabChanged(0),
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: _TabButton(
              text: 'Year',
              isSelected: selectedIndex == 1,
              onTap: () => onTabChanged(1),
            ),
          ),
        ],
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback onTap;

  const _TabButton({
    required this.text,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Text(
            text,
            style: context.textStyles.textStyle16.copyWith(
              color: Colors.white,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            height: 2,
            decoration: BoxDecoration(
              color: isSelected ? Colors.white : Colors.transparent,
              borderRadius: BorderRadius.circular(1),
            ),
          ),
        ],
      ),
    );
  }
}

class _EarningsSummary extends StatelessWidget {
  final String totalEarnings;

  const _EarningsSummary({required this.totalEarnings});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          totalEarnings,
          style: context.textStyles.textStyle32.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: 48,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Total Earning',
          style: context.textStyles.textStyle16.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class _EarningsGraph extends StatelessWidget {
  final List<FlSpot> earningsData;

  const _EarningsGraph({required this.earningsData});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: AppColors.greenPrimary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: LineChart(
        LineChartData(
          gridData: FlGridData(show: false),
          titlesData: FlTitlesData(
            leftTitles: AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            rightTitles: AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            topTitles: AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  const months = [
                    'Jan',
                    'Feb',
                    'Mar',
                    'Apr',
                    'May',
                    'Jun',
                    'Jul',
                    'Aug',
                  ];
                  if (value.toInt() >= 0 && value.toInt() < months.length) {
                    return Padding(
                      padding: EdgeInsets.only(top: 10),
                      child: Text(
                        months[value.toInt()],
                        style: context.textStyles.textStyle12.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    );
                  }
                  return const Text('');
                },
                reservedSize: 30,
              ),
            ),
          ),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: earningsData,
              isCurved: true,
              color: Colors.white,
              barWidth: 3,
              dotData: FlDotData(
                show: true,
                getDotPainter: (spot, percent, barData, index) {
                  return FlDotCirclePainter(
                    radius: 4,
                    color: Colors.white,
                    strokeWidth: 2,
                    strokeColor: Colors.white,
                  );
                },
              ),
              belowBarData: BarAreaData(
                show: true,
                color: AppColors.greenPrimary.withOpacity(0.2),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TransactionHistory extends StatelessWidget {
  final List<TransactionData> transactions;

  const _TransactionHistory({required this.transactions});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'History',
            style: context.textStyles.textStyle18.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.cTextDark,
            ),
          ),
          const SizedBox(height: 16),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: transactions.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final transaction = transactions[index];
              return _TransactionItem(
                name: transaction.name,
                date: transaction.date,
                amount: transaction.amount,
              );
            },
          ),
        ],
      ),
    );
  }
}

class _TransactionItem extends StatelessWidget {
  final String name;
  final String date;
  final String amount;

  const _TransactionItem({
    required this.name,
    required this.date,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      borderRadius: BorderRadius.circular(12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: context.textStyles.textStyle14.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.cTextDark,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  date,
                  style: context.textStyles.textStyle12.copyWith(
                    color: AppColors.cTextLight,
                  ),
                ),
              ],
            ),
          ),
          Text(
            amount,
            style: context.textStyles.textStyle16.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _WithdrawButton extends StatelessWidget {
  final VoidCallback onPressed;

  const _WithdrawButton({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(20),
      child: ButtonWidget.elevated(
        text: 'Withdraw',
        autoResize: false,
        onPressed: onPressed,
      ),
    );
  }
}
