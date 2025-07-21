import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class EarningsScreen extends StatefulWidget {
  const EarningsScreen({super.key});

  @override
  State<EarningsScreen> createState() => _EarningsScreenState();
}

class _EarningsScreenState extends State<EarningsScreen>
    with SingleTickerProviderStateMixin {
  TabController? _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);

    final cubit = context.read<EarningsCubit>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      cubit.loadEarningsData();
    });
  }

  @override
  void dispose() {
    _tabController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<EarningsCubit>();

    return BlocBuilder<EarningsCubit, EarningsState>(
      builder: (context, state) {
        return ScaffoldWidget(
          appBar: AppBarWidget(title: context.strings.myEarnings),
          body: Column(
            children: [
              EarningsTabWidget(controller: _tabController),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    EarningsMonthTabWidget(),
                    EarningsYearTabWidget(),
                  ],
                ),
              ),
            ],
          ),
          bottomNavigationBar: BottomContainerWidget(
            child: ButtonWidget.elevated(
              text: context.strings.withdraw,
              autoResize: false,
              onPressed: () => cubit.onWithdrawPressed(),
            ),
          ),
        );
      },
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
