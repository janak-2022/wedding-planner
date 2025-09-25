import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:primer_progress_bar/primer_progress_bar.dart';

class SupplierAnalyticsScreen extends StatefulWidget {
  const SupplierAnalyticsScreen({super.key});

  @override
  State<SupplierAnalyticsScreen> createState() =>
      _SupplierAnalyticsScreenState();
}

class _SupplierAnalyticsScreenState extends State<SupplierAnalyticsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<AnalyticsCubit>().getSupplierAnalytics();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AnalyticsCubit>();

    return ScaffoldWidget(
      appBar: AppBarWidget(title: context.strings.supplierAnalytics),
      backgroundColor: AppColors.cTabBackground,
      body: RefreshIndicator(
        onRefresh: () => cubit.getSupplierAnalytics(refresh: true),
        child: BlocBuilder<AnalyticsCubit, AnalyticsState>(
          buildWhen: (_, state) {
            return state.maybeWhen(refresh: () => false, orElse: () => true);
          },
          builder: (context, state) {
            return state.maybeWhen(
              loading: () => Center(child: LoadingWidget()),
              success: () {
                return ValueListenableBuilder(
                  valueListenable: cubit.supplierData,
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

  final SupplierAnalytics data;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AnalyticsCubit>();

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TitleContainerWidget(
            title: context.strings.overview,
            content: _AnalyticsOverviewWidget(
              totalSuppliers: data.totalSuppliers,
              totalActive: data.totalActiveSuppliers,
            ),
          ),
          SizedBox(height: 10),
          TitleContainerWidget(
            title: context.strings.rating,
            infoButton: true,
            content: _AnalyticsRatingWidget(
              data: data.distinctRating,
            ),
          ),
          SizedBox(height: 10),
          TitleContainerWidget(
            title: context.strings.status,
            infoButton: true,
            content: _AnalyticsStatusWidget(data: data.distinctStatus),
          ),
          SizedBox(height: 10),
          ValueListenableBuilder(
            valueListenable: cubit.epCategory,
            builder: (context, snapshot, _) {
              return Column(
                children: [
                  TitleContainerWidget(
                    title: context.strings.category,
                    infoButton: true,
                    content: _AnalyticsCategoryWidget(
                      data: data.distinctCategory,
                      expanded: snapshot,
                    ),
                  ),
                  ...data.distinctCategory.length > 3
                      ? [
                          SizedBox(height: 10),
                          ShowMoreButtonWidget(
                            expanded: snapshot,
                            onPressed: () => cubit.epCategory.value = !snapshot,
                          ),
                        ]
                      : [],
                ],
              );
            },
          ),
          SizedBox(height: 10),
        ],
      ),
    );
  }
}

class _AnalyticsOverviewWidget extends StatelessWidget {
  const _AnalyticsOverviewWidget({
    required this.totalSuppliers,
    required this.totalActive,
  });

  final int totalSuppliers;
  final int totalActive;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: _buildDataWidget(
            context,
            icon: AppIcons.icTotalSupplier,
            title: context.strings.totalSupplier,
            count: totalSuppliers.toString(),
          ),
        ),
        Expanded(
          child: _buildDataWidget(
            context,
            icon: AppIcons.icTotalSupplierActive,
            title: context.strings.totalActive,
            count: totalActive.toString(),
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

class _AnalyticsRatingWidget extends StatelessWidget {
  const _AnalyticsRatingWidget({required this.data});

  final List<SupplierAnalyticsCount> data;

  @override
  Widget build(BuildContext context) {
    final items = data.map((e) {
      return ChartData(
        value: e.count,
        label: context.strings.ratingStar.format([ratingToJson(e.rating)]),
      );
    }).toList();

    items.sort((a, b) {
      final aRating =
          int.tryParse(RegExp(r'\d+').firstMatch(a.label)?.group(0) ?? '0') ??
          0;
      final bRating =
          int.tryParse(RegExp(r'\d+').firstMatch(b.label)?.group(0) ?? '0') ??
          0;
      return aRating.compareTo(bRating);
    });

    return PieChartWidget(data: items);
  }
}

class _AnalyticsStatusWidget extends StatelessWidget {
  const _AnalyticsStatusWidget({required this.data});

  final List<SupplierAnalyticsCount> data;

  @override
  Widget build(BuildContext context) {
    final items = data.map((e) {
      final status = e.status?.when(
        identified: () => context.strings.identified,
        requested: () => context.strings.requested,
        rejected: () => context.strings.rejected,
        booked: () => context.strings.booked,
      );

      return ChartData(
        value: e.count,
        label: status ?? context.strings.notSelected,
      );
    }).toList();

    return DoughnutChartWidget(data: items);
  }
}

class _AnalyticsCategoryWidget extends StatelessWidget {
  const _AnalyticsCategoryWidget({required this.data, this.expanded = false});

  final List<SupplierAnalyticsCount> data;
  final bool expanded;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).primaryColor;

    return ListView.separated(
      itemCount: expanded ? data.length : min(3, data.length),
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      separatorBuilder: (_, _) => SizedBox(height: 10),
      itemBuilder: (context, index) {
        final item = data[index];
        final icon = CategoryIcon.fromName(item.icon);

        return Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.cTabBackground,
                shape: BoxShape.circle,
              ),
              child: icon != null
                  ? CategoryIconWidget(icon: icon, size: 24)
                  : SvgPicture.asset(
                      AppIcons.icCategory,
                      width: 24,
                      height: 24,
                    ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        item.name.isNotEmpty
                            ? item.name
                            : context.strings.others,
                        style: context.textStyles.textStyle14.copyWith(
                          height: 1,
                        ),
                      ),
                      Text(
                        '${item.bookedCount}/${item.count}',
                        style: context.textStyles.textStyle12.copyWith(
                          color: AppColors.cTextLight,
                          fontWeight: FontWeight.w500,
                          height: 1,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  PrimerProgressBar(
                    showLegend: false,
                    maxTotalValue: item.total > 0 ? item.total : 1,
                    barStyle: SegmentedBarStyle(
                      gap: 0.1,
                      size: 6,
                      padding: EdgeInsets.zero,
                      backgroundColor: color.getColorShade(4),
                    ),
                    segments: [
                      Segment(
                        value: item.bookedCount,
                        color: color.getColorShade(1, totalShades: 4),
                      ),
                      Segment(
                        value: item.rejectedCount,
                        color: color.getColorShade(2, totalShades: 4),
                      ),
                      Segment(
                        value: item.requestedCount,
                        color: color.getColorShade(3, totalShades: 4),
                      ),
                      Segment(
                        value: item.identifiedCount,
                        color: color.getColorShade(4, totalShades: 4),
                      ),
                    ],
                  ),
                  SizedBox(height: 2),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
