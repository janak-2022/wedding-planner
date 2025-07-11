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
    final cubit = context.read<HomeCubit>();

    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (_, state) => state.maybeWhen(
        refresh: () => false,
        orElse: () => true,
      ),
      builder: (context, state) {
        return ScaffoldWidget(
          safeArea: false,
          backgroundColor: AppColors.cTabBackground,
          drawer: DrawerMenuWidget(context, theme: ThemeType.green),
          appBar: state.maybeWhen(
            loading: () {
              return AppBarWidget(
                automaticallyDrawer: true,
                title: context.strings.home,
              );
            },
            orElse: () => null,
          ),
          body: state.maybeWhen(
            loading: () => Center(child: LoadingWidget()),
            success: (data) {
              return NestedScrollView(
                headerSliverBuilder: (_, _) {
                  return [
                    CollapsibleAppBar(
                      titleBuilder: (collapsed) =>
                          collapsed ? context.strings.home : null,
                      cover: AppImages.imgIntro1,
                      coverContent: Positioned(
                        left: 20,
                        right: 20,
                        bottom: 60,
                        child: CountdownTimerWidget(
                          date: DateTime(2025, 07, 30, 12, 30, 00),
                        ),
                      ),
                      expandedHeight: 260,
                      expandedForegroundColor: Colors.white,
                      collapsedForegroundColor: AppColors.cTextDark,
                    ),
                  ];
                },
                body: RefreshIndicator(
                  onRefresh: () => cubit.refresh(),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: [
                        SizedBox(height: 16),
                        HomeMenuWidget(),
                        SizedBox(height: 16),
                        HomeEventsWidget(items: data.checklists),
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
                              textStyle: context.textStyles.textStyle14
                                  .copyWith(fontWeight: FontWeight.w700),
                            ),
                          ),
                        ),
                        SizedBox(height: 16),
                        HomeTasksWidget(data: data.checklistCount),
                        SizedBox(height: 16),
                        HomeBudgetWidget(data: data.budgetCount),
                        SizedBox(height: 16),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: HomeGuestsWidget(
                                data: data.guestCount,
                              ),
                            ),
                            SizedBox(width: 16),
                            Expanded(
                              child: HomeSuppliersWidget(
                                data: data.supplierCount,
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
                              textStyle: context.textStyles.textStyle14
                                  .copyWith(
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
              );
            },
            orElse: () => SizedBox.shrink(),
          ),
        );
      },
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
