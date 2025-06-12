import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class ChecklistAnalyticsScreen extends StatefulWidget {
  const ChecklistAnalyticsScreen({super.key});

  @override
  State<ChecklistAnalyticsScreen> createState() =>
      _ChecklistAnalyticsScreenState();
}

class _ChecklistAnalyticsScreenState extends State<ChecklistAnalyticsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<AnalyticsCubit>().initChecklistAnalytics();
  }

  @override
  Widget build(BuildContext context) {
    return ScaffoldWidget(
      appBar: AppBarWidget(title: context.strings.guestAnalytics),
      backgroundColor: AppColors.cTabBackground,
      body: BlocBuilder<AnalyticsCubit, AnalyticsState>(
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => Center(child: LoadingWidget()),
            success: () => _AnalyticsContentWidget(),
            orElse: () => SizedBox.shrink(),
          );
        },
      ),
    );
  }
}

class _AnalyticsContentWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
