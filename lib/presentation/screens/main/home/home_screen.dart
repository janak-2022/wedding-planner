import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    context.read<HomeCubit>().init(context);
  }

  @override
  Widget build(BuildContext context) {
    return ScaffoldWidget(
      drawer: DrawerMenuWidget(context, theme: ThemeType.green),
      backgroundColor: AppColors.cTabBackground,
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
                Container(color: Colors.black.withValues(alpha: 0.3)),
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
                  SizedBox(height: 16),
                  HomeMenuWidget(),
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
                  HomeEventsWidget(
                    items: [
                      Timetable(
                        name: 'Book Wedding Dress',
                        date: DateTime.now(),
                      ),
                      Timetable(
                        name: 'Book Wedding Dress',
                        date: DateTime.now(),
                      ),
                      Timetable(
                        name: 'Book Wedding Dress',
                        date: DateTime.now(),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  _BuildPremiumBox(
                    AppIcons.icBuyPremium,
                    context.strings.buyPremiumDescription,
                    context.strings.buy,
                  ),
                  SizedBox(height: 16),
                  HomeTasksWidget(
                    items: [
                      ChecklistGroup(groupName: context.strings.done, count: 3),
                      ChecklistGroup(
                        groupName: context.strings.inProgress,
                        count: 4,
                      ),
                      ChecklistGroup(groupName: context.strings.todo, count: 6),
                    ],
                  ),
                  SizedBox(height: 16),
                  HomeBudgetWidget(
                    items: [
                      BudgetGroup(groupName: context.strings.paid, count: 3),
                      BudgetGroup(groupName: 'Planned', count: 4),
                      BudgetGroup(groupName: 'Remaining', count: 6),
                    ],
                  ),
                  SizedBox(height: 16),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: HomeGuestsWidget(
                          items: [
                            GuestGroup(groupName: 'invited', count: 100),
                            GuestGroup(groupName: 'to invite', count: 100),
                            GuestGroup(groupName: 'declined', count: 100),
                            GuestGroup(groupName: 'attending', count: 100),
                          ],
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: HomeSuppliersWidget(
                          items: [
                            SupplierGroup(groupName: 'identified', count: 100),
                            SupplierGroup(groupName: 'requested', count: 100),
                            SupplierGroup(groupName: 'rejected', count: 100),
                            SupplierGroup(groupName: 'booked', count: 100),
                          ],
                        ),
                      ),
                      /*Expanded(
                        child: TitleContainerWidget(
                          title: '${context.strings.guests} : 26',
                          content: _AnalyticsInviteStatusWidget(data: []),
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: TitleContainerWidget(
                          title: '${context.strings.supplier} : 100',
                          content: _AnalyticsRatingWidget(
                            data: [],
                          ),
                        ),
                      ),*/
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
  const _ArticleCardWidget();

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
