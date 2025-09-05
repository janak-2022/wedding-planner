import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class GuestAnalyticsScreen extends StatefulWidget {
  const GuestAnalyticsScreen({super.key});

  @override
  State<GuestAnalyticsScreen> createState() => _GuestAnalyticsScreenState();
}

class _GuestAnalyticsScreenState extends State<GuestAnalyticsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<AnalyticsCubit>().getGuestAnalytics();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AnalyticsCubit>();

    return ScaffoldWidget(
      appBar: AppBarWidget(title: context.strings.guestAnalytics),
      backgroundColor: AppColors.cTabBackground,
      body: RefreshIndicator(
        onRefresh: () => cubit.getGuestAnalytics(refresh: true),
        child: BlocBuilder<AnalyticsCubit, AnalyticsState>(
          buildWhen: (_, state) {
            return state.maybeWhen(refresh: () => false, orElse: () => true);
          },
          builder: (context, state) {
            return state.maybeWhen(
              loading: () => Center(child: LoadingWidget()),
              success: () {
                return ValueListenableBuilder(
                  valueListenable: cubit.guestData,
                  builder: (context, snapshot, _) {
                    return snapshot != null
                        ? _AnalyticsContentWidget(data: snapshot)
                        : SizedBox.shrink();
                  },
                );
              },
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

  final GuestAnalytics data;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TitleContainerWidget(
            title: context.strings.overview,
            content: _AnalyticsOverviewWidget(
              totalInvited: data.totalInvited,
              totalAttending: data.totalAttending,
            ),
          ),
          SizedBox(height: 10),
          TitleContainerWidget(
            title: context.strings.inviteStatus,
            infoButton: true,
            content: _AnalyticsInviteStatusWidget(data: data.distinctStatus),
          ),
          SizedBox(height: 10),
          TitleContainerWidget(
            title: context.strings.guestsRelationship,
            infoButton: true,
            content: _AnalyticsGuestsRelationshipWidget(
              data: data.distinctRelationship,
            ),
          ),
          SizedBox(height: 10),
          TitleContainerWidget(
            title: context.strings.ageGroup,
            infoButton: true,
            content: _AnalyticsAgeGroupWidget(data: data.distinctAgeGroup),
          ),
          SizedBox(height: 10),
          TitleContainerWidget(
            title: context.strings.menu,
            infoButton: true,
            content: _AnalyticsMenuWidget(data: data.distinctMenu),
          ),
          SizedBox(height: 10),
          TitleContainerWidget(
            title: context.strings.gender,
            infoButton: true,
            content: _AnalyticsGenderWidget(data: data.distinctGender),
          ),
        ],
      ),
    );
  }
}

class _AnalyticsOverviewWidget extends StatelessWidget {
  const _AnalyticsOverviewWidget({
    required this.totalInvited,
    required this.totalAttending,
  });

  final int totalInvited;
  final int totalAttending;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: _buildDataWidget(
            context,
            icon: AppIcons.icTotalInvited,
            title: context.strings.totalInvited,
            count: totalInvited.toString(),
          ),
        ),
        Expanded(
          child: _buildDataWidget(
            context,
            icon: AppIcons.icTotalAttending,
            title: context.strings.totalAttending,
            count: totalAttending.toString(),
          ),
        ),
      ],
    );
  }

  Widget _buildDataWidget(
    BuildContext context, {
    required String icon,
    required String title,
    required String count,
  }) {
    return Row(
      children: [
        ThemeIconWidget(icon: icon, size: 44),
        SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: context.textStyles.textStyle12.copyWith(
                color: AppColors.cTextLight,
              ),
            ),
            Text(
              '${count}',
              style: context.textStyles.textStyle24.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _AnalyticsInviteStatusWidget extends StatelessWidget {
  const _AnalyticsInviteStatusWidget({required this.data});

  final List<GuestAnalyticsCount> data;

  @override
  Widget build(BuildContext context) {
    final items = data.reversed.map((e) {
      final status = e.status?.when(
        toInvite: () => context.strings.toInvite,
        invited: () => context.strings.invited,
        declined: () => context.strings.declined,
        attending: () => context.strings.attending,
      );

      return ChartData(
        value: e.count,
        label: status ?? context.strings.notSelected,
      );
    }).toList();

    return DoughnutChartWidget(data: items);
  }
}

class _AnalyticsGuestsRelationshipWidget extends StatelessWidget {
  const _AnalyticsGuestsRelationshipWidget({required this.data});

  final List<GuestAnalyticsCount> data;

  @override
  Widget build(BuildContext context) {
    final items = data.map((e) {
      return ChartData(
        value: e.count,
        label: e.name.isNotEmpty ? e.name : context.strings.notSelected,
      );
    }).toList();

    items.sort((a, b) {
      if (a.label == context.strings.notSelected) return 1;
      if (b.label == context.strings.notSelected) return -1;
      return 0;
    });

    return PieChartWidget(data: items);
  }
}

class _AnalyticsAgeGroupWidget extends StatelessWidget {
  const _AnalyticsAgeGroupWidget({required this.data});

  final List<GuestAnalyticsCount> data;

  @override
  Widget build(BuildContext context) {
    final items = data.map((e) {
      final ageGroup = e.ageGroup?.when(
        adult: () => context.strings.adult,
        child: () => context.strings.child,
        baby: () => context.strings.baby,
      );

      return ChartData(
        value: e.count,
        label: ageGroup ?? context.strings.notSelected,
      );
    }).toList();

    items.sort((a, b) {
      if (a.label == context.strings.notSelected) return 1;
      if (b.label == context.strings.notSelected) return -1;
      return 0;
    });

    return Padding(
      padding: EdgeInsets.only(top: 10),
      child: BarChartWidget(data: items),
    );
  }
}

class _AnalyticsMenuWidget extends StatelessWidget {
  const _AnalyticsMenuWidget({required this.data});

  final List<GuestAnalyticsCount> data;

  @override
  Widget build(BuildContext context) {
    final items = data.map((e) {
      return ChartData(
        value: e.count,
        label: e.name.isNotEmpty ? e.name : context.strings.notSelected,
      );
    }).toList();

    items.sort((a, b) {
      if (a.label == context.strings.notSelected) return 1;
      if (b.label == context.strings.notSelected) return -1;
      return 0;
    });

    return PieChartWidget(data: items);
  }
}

class _AnalyticsGenderWidget extends StatelessWidget {
  const _AnalyticsGenderWidget({required this.data});

  final List<GuestAnalyticsCount> data;

  @override
  Widget build(BuildContext context) {
    final items = data.map((e) {
      final label = e.gender?.when(
        male: () => context.strings.male,
        female: () => context.strings.female,
        trans: () => context.strings.trans,
      );

      return ChartData(
        value: e.count,
        label: label ?? context.strings.notSelected,
      );
    }).toList();

    items.sort((a, b) {
      if (a.label == context.strings.notSelected) return 1;
      if (b.label == context.strings.notSelected) return -1;
      return 0;
    });

    return Padding(
      padding: EdgeInsets.only(top: 10),
      child: BarChartWidget(data: items),
    );
  }
}
