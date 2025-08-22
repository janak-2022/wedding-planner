import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen>
    with SingleTickerProviderStateMixin {
  TabController? _tabController;
  CarouselSliderController controller = CarouselSliderController();

  @override
  void initState() {
    super.initState();
    context.read<SubscriptionCubit>().init();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SubscriptionCubit>();

    final size = MediaQuery.of(context).size;

    return ScaffoldWidget(
      appBar: AppBarWidget(title: context.strings.subscriptionPlan),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            height: kToolbarHeight - 15,
            child: TabBar(
              controller: _tabController,
              tabAlignment: TabAlignment.fill,
              labelPadding: EdgeInsets.zero,
              indicatorWeight: 3,
              indicator: BoxDecoration(
                color: Colors.transparent,
                border: Border(
                  bottom: BorderSide(
                    color: Theme.of(context).primaryColor,
                    width: 3,
                  ),
                ),
              ),
              labelColor: Theme.of(context).primaryColor,
              unselectedLabelColor: AppColors.cTextLight,
              dividerColor: Theme.of(context).dividerColor,
              labelStyle: context.textStyles.textStyle14.copyWith(
                fontWeight: FontWeight.w500,
              ),
              unselectedLabelStyle: context.textStyles.textStyle14.copyWith(
                fontWeight: FontWeight.w500,
              ),
              tabs: [
                Tab(text: context.strings.monthly),
                Tab(text: context.strings.yearly),
                Tab(text: context.strings.lifetime),
              ],
              onTap: controller.animateToPage,
            ),
          ),
          SizedBox(height: 20),
          Text(
            'Enjoy all our feature by subscribing regularly',
            style: context.textStyles.textStyle14,
          ),
          SizedBox(height: 30),
          CarouselSlider.builder(
            carouselController: controller,
            itemCount: 3,
            itemBuilder: (context, index, _) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: index == 0
                    ? const SubscriptionMonthlyWidget()
                    : index == 1
                    ? const SubscriptionYearlyWidget()
                    : const SubscriptionLifetimeWidget(),
              );
            },
            options: CarouselOptions(
              height: size.height * 0.65,
              viewportFraction: 0.75,
              enableInfiniteScroll: false,
              onPageChanged: (index, reason) =>
                  _tabController?.animateTo(index),
            ),
          ),
          Expanded(
            child: Center(
              child: TextButton.icon(
                onPressed: () => cubit.onRestorePurchase(),
                iconAlignment: IconAlignment.start,
                label: Text(context.strings.restorePurchase),
                icon: Icon(Icons.refresh),
                style: TextButton.styleFrom(
                  foregroundColor: Colors.blueAccent,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  textStyle: context.textStyles.textStyle16.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                  padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10)
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
