import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SubscriptionCubit>();

    return ScaffoldWidget(
      appBar: AppBarWidget(title: context.strings.subscriptionPlan),
      body: BlocBuilder<SubscriptionCubit, SubscriptionState>(
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => Center(child: LoadingWidget()),
            failed: (message) => Center(
              child: FirstPageErrorWidget(
                onRetry: () => cubit.getSubscriptions(),
              ),
            ),
            success: (items) => _SubscriptionsWidget(items: items),
            orElse: () => SizedBox.shrink(),
          );
        },
      ),
    );
  }
}

class _SubscriptionsWidget extends StatefulWidget {
  const _SubscriptionsWidget({required this.items});

  final List<Subscriptions> items;

  @override
  State<_SubscriptionsWidget> createState() => _SubscriptionsWidgetState();
}

class _SubscriptionsWidgetState extends State<_SubscriptionsWidget>
    with SingleTickerProviderStateMixin {
  TabController? _tabController;
  CarouselSliderController controller = CarouselSliderController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: widget.items.length, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SubscriptionCubit>();

    final size = MediaQuery.of(context).size;

    return Column(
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
            tabs: List.generate(
              widget.items.length,
              (index) => Tab(
                text: widget.items[index].duration.when(
                  monthly: () => context.strings.monthly,
                  yearly: () => context.strings.yearly,
                  lifetime: () => context.strings.lifetime,
                ),
              ),
            ),
            onTap: controller.animateToPage,
          ),
        ),
        SizedBox(height: 20),
        Text(
          context.strings.subscriptionHeader,
          style: context.textStyles.textStyle14,
        ),
        SizedBox(height: 30),
        CarouselSlider.builder(
          carouselController: controller,
          itemCount: widget.items.length,
          itemBuilder: (context, index, _) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SubscriptionDetailsWidget(item: widget.items[index]),
            );
          },
          options: CarouselOptions(
            height: size.height * 0.65,
            viewportFraction: 0.75,
            enableInfiniteScroll: false,
            onPageChanged: (index, reason) => _tabController?.animateTo(index),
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
                padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
