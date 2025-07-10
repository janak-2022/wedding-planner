import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
                children: [
                  SizedBox(height: 16),
                  HomeMenuWidget(),
                  SizedBox(height: 16),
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
                  PremiumContentWidget(
                    icon: AppIcons.icBuyPremium,
                    message: context.strings.buyPremiumDescription,
                    button: ElevatedButton(
                      onPressed: () {},
                      child: Text(context.strings.buy),
                      style: ElevatedButton.styleFrom(
                        foregroundColor: Colors.white,
                        backgroundColor: AppColors.greenPrimary,
                        minimumSize: const Size(0, 0),
                        padding: EdgeInsets.symmetric(
                          vertical: 4,
                          horizontal: 30,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        textStyle: context.textStyles.textStyle14.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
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
                    ],
                  ),
                  SizedBox(height: 16),
                  PremiumContentWidget(
                    icon: AppIcons.icInvitePremium,
                    message: context.strings.invitePremiumDescription,
                    button: ElevatedButton(
                      onPressed: () {},
                      child: Text(context.strings.invite),
                      style: ElevatedButton.styleFrom(
                        foregroundColor: Colors.white,
                        backgroundColor: AppColors.greenPrimary,
                        minimumSize: const Size(0, 0),
                        padding: EdgeInsets.symmetric(
                          vertical: 4,
                          horizontal: 30,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        textStyle: context.textStyles.textStyle14.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                  SizedBox(
                    height: 94,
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

class _ArticleCardWidget extends StatelessWidget {
  const _ArticleCardWidget();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 320,
      child: ContainerWidget(
        background: Colors.white,
        padding: EdgeInsets.all(10),
        borderRadius: BorderRadius.circular(10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                AppImages.imgIntro1,
                width: 74,
                height: 74,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Collectivity Plays the Music of Jimi',
                    style: context.textStyles.textStyle16,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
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
      ),
    );
  }
}
