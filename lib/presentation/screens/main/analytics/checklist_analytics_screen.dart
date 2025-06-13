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
    context.read<AnalyticsCubit>().getChecklistAnalytics();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AnalyticsCubit>();

    return ScaffoldWidget(
      appBar: AppBarWidget(title: context.strings.checklistAnalytics),
      backgroundColor: AppColors.cTabBackground,
      body: RefreshIndicator(
        onRefresh: () => cubit.getChecklistAnalytics(refresh: true),
        child: BlocBuilder<AnalyticsCubit, AnalyticsState>(
          buildWhen: (_, state) {
            return state.maybeWhen(refresh: () => false, orElse: () => true);
          },
          builder: (context, state) {
            return state.maybeWhen(
              loading: () => Center(child: LoadingWidget()),
              success: () => ValueListenableBuilder(
                valueListenable: cubit.checklistData,
                builder: (context, snapshot, _) {
                  return snapshot != null
                      ? _AnalyticsContentWidget(data: snapshot)
                      : SizedBox.shrink();
                },
              ),
              orElse: () => SizedBox.shrink(),
            );
          },
        ),
      ),
    );
  }
}

class _AnalyticsContentWidget extends StatelessWidget {
  const _AnalyticsContentWidget({required this.data});

  final ChecklistAnalytics data;

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
