import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:primer_progress_bar/primer_progress_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScaffoldWidget(
      drawer: DrawerMenuWidget(context, theme: ThemeType.green),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: false,
            expandedHeight: 300,
            backgroundColor: Colors.transparent,
            elevation: 0,
            flexibleSpace: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(
                  AppImages.imgIntro1,
                  fit: BoxFit.cover,
                ),
                Container(color: Colors.black.withOpacity(0.3)),
                Center(
                  child: CountdownTimerWidget(
                    date: DateTime(2025, 07, 30, 12, 30, 00),
                  ),
                ),
              ],
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: const [
                  SizedBox(height: 12),
                  MenuWidget(),
                  SizedBox(height: 16),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  _UpcomingTaskWidget(
                    title: 'Upcoming Task',
                    tasks: [
                      TaskItem(title: 'Book Wedding Dress', desc: '10.12.2024'),
                      TaskItem(title: 'Book Photographer', desc: '10.12.2024'),
                      TaskItem(title: 'Book Makeup Artist', desc: '10.12.2024'),
                    ],
                    isFromTask: false,
                  ),
                  SizedBox(height: 16),
                  _BuildPremiumBox(
                    AppIcons.icBuyPremium,
                    context.strings.buyPremiumDescription,
                    context.strings.buy,
                  ),
                  SizedBox(height: 16),
                  _UpcomingTaskWidget(
                    title: '${context.strings.totalTasks}: 09',
                    tasks: [
                      TaskItem(
                        title: context.strings.done,
                        desc: '03',
                        dotColor: AppColors.greenPrimary.getColorShade(
                          1,
                          totalShades: 3,
                        ),
                      ),
                      TaskItem(
                        title: context.strings.inProgress,
                        desc: '03',
                        dotColor: AppColors.greenPrimary.getColorShade(
                          2,
                          totalShades: 3,
                        ),
                      ),
                      TaskItem(
                        title: context.strings.todo,
                        desc: '03',
                        dotColor: AppColors.greenPrimary.getColorShade(
                          3,
                          totalShades: 3,
                        ),
                      ),
                    ],
                    isFromTask: true,
                  ),
                  SizedBox(height: 16),
                  _UpcomingTaskWidget(
                    title: '${context.strings.totalBudget}: 2.000€',
                    tasks: [
                      TaskItem(
                        title: context.strings.paid,
                        desc: '345€',
                        dotColor: AppColors.pinkPrimary.getColorShade(
                          1,
                          totalShades: 3,
                        ),
                      ),
                      TaskItem(
                        title: context.strings.planning,
                        desc: '345€',
                        dotColor: AppColors.pinkPrimary.getColorShade(
                          2,
                          totalShades: 3,
                        ),
                      ),
                      TaskItem(
                        title: context.strings.booked,
                        desc: '1.310€',
                        dotColor: AppColors.pinkPrimary.getColorShade(
                          3,
                          totalShades: 3,
                        ),
                      ),
                    ],
                    isFromTask: true,
                  ),
                  SizedBox(height: 16),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: TitleContainerWidget(
                          title: '${context.strings.guests} : 26',

                          content: _AnalyticsInviteStatusWidget(data: []),
                        ),
                      ),
                      Expanded(
                        child: TitleContainerWidget(
                          title: '${context.strings.supplier} : 100',
                          content: _AnalyticsRatingWidget(
                            data: [],
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  _BuildPremiumBox(
                    AppIcons.icBuyPremium,
                    context.strings.invitePremiumDescription,
                    context.strings.invite,
                  ),
                  SizedBox(height: 16),
                  SizedBox(
                    height: 90,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: 5,
                      itemBuilder: (context, index) {
                        return const Padding(
                          padding: EdgeInsets.only(right: 12),
                          child: _ArticleCardWidget(),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MenuWidget extends StatelessWidget {
  const MenuWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      height: 150,
      // padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.strings.menu,
            style: context.textStyles.textStyle16.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _MenuItem(
                icon: AppIcons.icHomeChecklist,
                label: context.strings.checklist,
              ),
              _MenuItem(
                icon: AppIcons.icHomeGuest,
                label: context.strings.guest,
              ),
              _MenuItem(
                icon: AppIcons.icHomeBudget,
                label: context.strings.budget,
              ),
              _MenuItem(
                icon: AppIcons.icHomeSupplier,
                label: context.strings.supplier,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final String icon;
  final String label;
  final VoidCallback? onTap;

  const _MenuItem({
    Key? key,
    required this.icon,
    required this.label,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ThemeIconWidget(icon: icon, size: 50),
          const SizedBox(height: 8),
          Text(
            label,
            style: context.textStyles.textStyle14.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.cTextDark,
            ),
          ),
        ],
      ),
    );
  }
}

class _UpcomingTaskWidget extends StatelessWidget {
  const _UpcomingTaskWidget({
    super.key,
    required this.title,
    required this.tasks,
    required this.isFromTask,
  });

  final String title;
  final List<TaskItem> tasks;
  final bool isFromTask;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 10,
        horizontal: 16,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Row(
            children: [
              SvgPicture.asset(
                AppIcons.icUpcomingEventHeader,
                width: 24,
                height: 24,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: context.textStyles.textStyle14.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 16),
            ],
          ),

          const Divider(height: 24),

          // Task Items
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: tasks.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              return Row(
                children: [
                  isFromTask
                      ? Container(
                          width: 8,
                          height: 8,
                          margin: const EdgeInsets.only(right: 8),
                          decoration: BoxDecoration(
                            color: tasks[index].dotColor,
                            shape: BoxShape.circle,
                          ),
                        )
                      : SvgPicture.asset(
                          AppIcons.icUpcomingEvent,
                          width: 24,
                          height: 24,
                        ),

                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      tasks[index].title,
                      style: context.textStyles.textStyle12,
                    ),
                  ),
                  Text(
                    tasks[index].desc,
                    style: context.textStyles.textStyle10,
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 10),
          isFromTask
              ? PrimerProgressBar(
                  showLegend: false,
                  maxTotalValue: 5 > 0 ? 3 : 1,
                  barStyle: SegmentedBarStyle(
                    gap: 0.1,
                    padding: EdgeInsets.zero,
                    backgroundColor: tasks.first.dotColor,
                  ),
                  segments: [],
                )
              : Container(),
          const SizedBox(height: 10),
          isFromTask
              ? Text(
                  '3 out of 5 Done',
                  style: context.textStyles.textStyle10.copyWith(
                    color: AppColors.cTextLight,
                    fontWeight: FontWeight.w500,
                  ),
                )
              : Container(),
        ],
      ),
    );
  }
}

class _BuildPremiumBox extends StatelessWidget {
  const _BuildPremiumBox(this.image, this.description, this.buttonText);

  final String image;
  final String description;
  final String buttonText;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Row(
        children: [
          SvgPicture.asset(image),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              description,
              style: context.textStyles.textStyle12.copyWith(
                color: AppColors.cTextLight,
              ),
            ),
          ),
          const SizedBox(width: 10),
          ElevatedButton(
            onPressed: () {},
            child: Text(buttonText),
            style: ElevatedButton.styleFrom(
              foregroundColor: Colors.white,
              backgroundColor: AppColors.greenPrimary,
              minimumSize: const Size(0, 0),
              padding: EdgeInsets.symmetric(vertical: 4, horizontal: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              textStyle: context.textStyles.textStyle14.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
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

class _ArticleCardWidget extends StatelessWidget {
  const _ArticleCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      height: 110,

      padding: EdgeInsets.only(
        top: 10,
        left: 10,
        right: 10,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(width: 0.1),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left Image
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              AppImages.imgIntro1,
              width: 48,
              height: 48,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 8),
          // Right Text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Collectivity Plays the Music of Jimi',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: context.textStyles.textStyle16.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.cTextDark,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'By Maries',
                  style: context.textStyles.textStyle12.copyWith(
                    color: AppColors.cTextLight,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TaskItem {
  final String title;
  final String desc;
  final Color? dotColor;

  TaskItem({
    required this.title,
    required this.desc,
    this.dotColor,
  });
}
