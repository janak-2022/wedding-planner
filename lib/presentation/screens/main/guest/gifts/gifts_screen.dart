import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class GiftsScreen extends StatefulWidget {
  const GiftsScreen({super.key});

  @override
  State<GiftsScreen> createState() => _GiftsScreenState();
}

class _GiftsScreenState extends State<GiftsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<GiftsCubit>().init();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GiftsCubit>();

    return ScaffoldWidget(
      appBar: AppBarWidget(title: context.strings.gifts),
      body: BlocBuilder<GiftsCubit, GiftsState>(
        buildWhen: (_, state) => state.maybeWhen(
          refresh: () => false,
          orElse: () => true,
        ),
        builder: (context, state) {
          return state.maybeWhen(
            loading: () => Center(child: LoadingWidget()),
            success: (data) {
              if (data == null || data.gifts.isEmpty) {
                return Center(
                  child: NoDataFoundWidget(
                    image: AppImages.imgNoEventData,
                    title: context.strings.noGiftsTitle,
                    description: context.strings.noGiftsMessage,
                  ),
                );
              } else {
                return _GiftsContentWidget(data: data);
              }
            },
            failed: (message) => Center(
              child: FirstPageErrorWidget(
                message: context.strings.erGiftsMessage,
                onRetry: () => cubit.init(),
              ),
            ),
            orElse: () => SizedBox.shrink(),
          );
        },
      ),
    );
  }
}

class _GiftsContentWidget extends StatelessWidget {
  const _GiftsContentWidget({required this.data});

  final GiftResponse data;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GiftsCubit>();

    return RefreshIndicator(
      onRefresh: () async => await cubit.refresh(),
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _CountsHeaderWidget(data: data),
            SizedBox(height: 16),
            ListView.separated(
              itemCount: data.gifts.length,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              separatorBuilder: (_, __) => SizedBox(height: 10),
              itemBuilder: (context, index) {
                final item = data.gifts[index];
                return _GiftWidget(key: ValueKey(item.id), item: item);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _CountsHeaderWidget extends StatelessWidget {
  const _CountsHeaderWidget({required this.data});

  final GiftResponse data;

  @override
  Widget build(BuildContext context) {
    return CountHeaderWidget(
      title: context.strings.totalGifts,
      total: data.totalGiftCount.toString(),
      items: [
        CountData(count: data.totalGiftCount, name: context.strings.totalGifts),
        CountData(count: data.totalAttending, name: context.strings.attending),
        CountData(count: data.totalGiftValue, name: context.strings.totalValue),
      ],
    );
  }
}

class _GiftWidget extends StatelessWidget {
  const _GiftWidget({super.key, required this.item});

  final GiftData item;

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Text(
                  item.fullName,
                  style: context.textStyles.textStyle16.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              ...item.status != null
                  ? [
                      SizedBox(width: 10),
                      ColoredLabelWidget(
                        text: item.status!.when(
                          toInvite: () => context.strings.toInvite,
                          invited: () => context.strings.invite,
                          declined: () => context.strings.declined,
                          attending: () => context.strings.attending,
                        ),
                      ),
                    ]
                  : [],
            ],
          ),
          SizedBox(height: 6),
          Text(
            '${context.strings.description}: ${item.gift.description}',
            style: context.textStyles.textStyle14.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 6),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CurrencyBuilderWidget(
                builder: (context, data) {
                  return Text(
                    '${context.strings.value}: ${data.symbol}${item.gift.value}',
                    style: context.textStyles.textStyle14.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  );
                },
              ),
              ...item.relationship.name.isNotEmpty
                  ? [
                      Spacer(),
                      ColoredLabelWidget(text: item.relationship.name),
                    ]
                  : [],
            ],
          ),
        ],
      ),
    );
  }
}
