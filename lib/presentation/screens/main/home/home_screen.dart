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
    final cubit = context.read<HomeCubit>();

    return ProfileListenerWidget(
      listener: (context, state) => state.maybeWhen(
        success: (data) => cubit.refresh(),
        orElse: () => null,
      ),
      child: BlocBuilder<HomeCubit, HomeState>(
        buildWhen: (_, state) =>
            state.maybeWhen(refresh: () => false, orElse: () => true),
        builder: (context, state) => ScaffoldWidget(
          safeArea: false,
          backgroundColor: AppColors.cTabBackground,
          drawer: DrawerMenuWidget(context, theme: ThemeType.green),
          appBar: state.maybeWhen(
            success: (_) => null,
            orElse: () => AppBarWidget(
              automaticallyDrawer: true,
              title: context.strings.home,
            ),
          ),
          body: state.maybeWhen(
            loading: () => Center(child: LoadingWidget()),
            success: (data) {
              return NestedScrollView(
                headerSliverBuilder: (_, _) {
                  return [
                    CollapsibleAppBar(
                      key: UniqueKey(),
                      titleBuilder: (collapsed) =>
                          collapsed ? context.strings.home : null,
                      cover: data.countdown.cover.isNotEmpty
                          ? data.countdown.cover
                          : AppImages.imgIntro1,
                      coverContent: Positioned(
                        left: 20,
                        right: 20,
                        bottom: 60,
                        child: InkWell(
                          splashColor: Colors.transparent,
                          onTap: () => cubit.onCountdownDetails(context, data),
                          child: CountdownTimerWidget(
                            date: data.countdown.date ?? DateTime.now(),
                          ),
                        ),
                      ),
                      expandedHeight: 260,
                      expandedForegroundColor: Colors.white,
                      collapsedForegroundColor: AppColors.cTextDark,
                      actionsBuilder: (context, collapsed) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: IconButton(
                            onPressed: () =>
                                NotificationsRoute().push<void>(context),
                            icon: SvgPicture.asset(
                              collapsed
                                  ? AppIcons.icNotificationBlack
                                  : AppIcons.icNotificationWhite,
                            ),
                            style: IconButton.styleFrom(
                              minimumSize: const Size(40, 40),
                            ),
                          ),
                        );
                      },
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
                          button: context.strings.buy,
                          buttonPadding: EdgeInsets.symmetric(
                            vertical: 4,
                            horizontal: 30,
                          ),
                          onTap: () async {
                            final result = await showBuyPremiumAlert(context);
                            if (result == true) {
                              SubscriptionRoute().push<void>(context);
                            }
                          },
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
                        ProfileBuilderWidget(
                          builder: (context, data) {
                            return PremiumContentWidget(
                              icon: AppIcons.icInvitePremium,
                              message: context.strings.invitePremiumDescription,
                              button: context.strings.invite,
                              buttonPadding: EdgeInsets.symmetric(
                                vertical: 4,
                                horizontal: 30,
                              ),
                              onTap: () => cubit.onSendInvitation(
                                context,
                                data.name,
                                data.wedding?.inviteCode ?? '',
                              ),
                            );
                          },
                        ),
                        SizedBox(height: 16),
                        HomeArticlesWidget(items: data.blogs),
                        SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),
              );
            },
            failed: () => Center(
              child: FirstPageErrorWidget(
                message: context.strings.noHomeDescription,
                onRetry: () => cubit.init(context),
              ),
            ),
            orElse: () => SizedBox.shrink(),
          ),
        ),
      ),
    );
  }
}
