import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class TabSupplierFavouriteWidget extends StatelessWidget {
  const TabSupplierFavouriteWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SupplierCubit>();

    return RefreshIndicator(
      key: cubit.favouriteRefreshKey,
      onRefresh: () async =>
          await cubit.getSuppliers(tab: SupplierTabs.favorite, refresh: true),
      child: BlocBuilder<SupplierCubit, SupplierState>(
        buildWhen: (_, state) => state.maybeWhen(
          loading: () => cubit.favourites.value.isEmpty,
          refresh: () => false,
          orElse: () => true,
        ),
        builder: (context, state) {
          return state.maybeWhen(
            success: () => ValueListenableBuilder(
              valueListenable: cubit.favourites,
              builder: (_, snapshot, _) {
                return ListView(
                  padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                  children: [
                    _CountsHeaderWidget(),
                    SizedBox(height: 16),
                    snapshot.isNotEmpty
                        ? _SuppliersWidget(
                            items: snapshot,
                            onTap: (value, index) {
                              if (cubit.selection.value) {
                                final items = [...snapshot]..[index] = value;
                                cubit.favourites.value = items;
                                cubit.onUpdateCounter();
                              } else {
                                cubit.onCreateSupplierTap(
                                  context,
                                  id: value.id,
                                );
                              }
                            },
                          )
                        : Padding(
                            padding: const EdgeInsets.only(top: 100),
                            child: NoDataFoundWidget(
                              image: AppImages.imgNoBudgetData,
                              title: context.strings.noBudgetTitle,
                              description: context.strings.noBudgetDescription,
                            ),
                          ),
                    SizedBox(height: 70),
                  ],
                );
              },
            ),
            failed: (error) => Center(
              child: FirstPageErrorWidget(
                message: context.strings.erSupplierMessage,
                onRetry: () => cubit.init(),
              ),
            ),
            orElse: () => Center(child: LoadingWidget()),
          );
        },
      ),
    );
  }
}

class _CountsHeaderWidget extends StatelessWidget {
  const _CountsHeaderWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SupplierCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.counts,
      builder: (context, snapshot, _) {
        final counts = snapshot.getSupplierStatus(context);

        return CountHeaderWidget(
          title: context.strings.totalSuppliers,
          total: snapshot.total.toString(),
          items: List.generate(counts.length, (index) {
            return CountData(
              count: counts[index].count,
              name: counts[index].groupName,
            );
          }),
        );
      },
    );
  }
}

class _SuppliersWidget extends StatelessWidget {
  const _SuppliersWidget({required this.items, required this.onTap});

  final List<Supplier> items;
  final void Function(Supplier item, int index) onTap;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SupplierCubit>();

    return ListView.separated(
      itemCount: items.length,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      separatorBuilder: (_, _) => SizedBox(height: 10),
      itemBuilder: (context, index) {
        final item = items[index];

        return InkWell(
          splashColor: Colors.transparent,
          onTap: () {
            if (cubit.selection.value) {
              onTap.call(item.copyWith(selected: !item.selected), index);
            } else {
              onTap.call(item, index);
            }
          },
          child: _SupplierInfoWidget(
            item: item,
            onSelect: (item) => onTap.call(item, index),
          ),
        );
      },
    );
  }
}

class _SupplierInfoWidget extends StatelessWidget {
  const _SupplierInfoWidget({required this.item, required this.onSelect});

  final Supplier item;
  final void Function(Supplier item) onSelect;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SupplierCubit>();

    return ContainerWidget(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          cubit.selection.value
              ? Padding(
                  padding: EdgeInsets.only(right: 10),
                  child: CheckboxWidget(
                    value: item.selected,
                    size: 20,
                    onChanged: (value) {
                      onSelect.call(item.copyWith(selected: value));
                    },
                  ),
                )
              : SizedBox.shrink(),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      item.fullName,
                      style: context.textStyles.textStyle14.copyWith(
                        fontWeight: FontWeight.w500,
                        height: 1,
                      ),
                    ),
                    Spacer(),
                    item.rating != Rating.none
                        ? ContainerWidget(
                            padding: EdgeInsets.fromLTRB(8, 2, 6, 2),
                            background: Theme.of(
                              context,
                            ).primaryColor.withAlpha(60),
                            child: Row(
                              children: [
                                Text(
                                  ratingToJson(item.rating).toString(),
                                  style: context.textStyles.textStyle12
                                      .copyWith(
                                        height: 1,
                                        letterSpacing: 1,
                                      ),
                                ),
                                SizedBox(width: 2),
                                SvgPicture.asset(
                                  AppIcons.icStarFill,
                                  colorFilter: ColorFilter.mode(
                                    Theme.of(context).primaryColor,
                                    BlendMode.srcIn,
                                  ),
                                  width: 12,
                                  height: 12,
                                ),
                              ],
                            ),
                          )
                        : SizedBox.shrink(),
                    SizedBox(width: 6),
                    item.status?.when(
                          identified: () => ColoredLabelWidget(
                            text: context.strings.identified,
                            background: Theme.of(
                              context,
                            ).primaryColor.withAlpha(80),
                            foreground: Theme.of(context).primaryColorDark,
                          ),
                          requested: () => ColoredLabelWidget(
                            text: context.strings.requested,
                            background: Theme.of(
                              context,
                            ).primaryColor.withAlpha(200),
                            foreground: Theme.of(context).primaryColorDark,
                          ),
                          rejected: () => ColoredLabelWidget(
                            text: context.strings.rejected,
                            background: Theme.of(
                              context,
                            ).primaryColor.withAlpha(120),
                            foreground: Theme.of(context).primaryColorDark,
                          ),
                          booked: () => ColoredLabelWidget(
                            text: context.strings.booked,
                            background: Theme.of(context).primaryColor,
                            foreground: Colors.white,
                          ),
                        ) ??
                        SizedBox.shrink(),
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      item.category?.name ?? '',
                      style: context.textStyles.textStyle14.copyWith(
                        color: AppColors.cTextLight,
                        height: 1,
                      ),
                    ),
                    Spacer(),
                    Text(
                      '${item.amount ?? '0'}',
                      style: context.textStyles.textStyle14.copyWith(
                        color: AppColors.cTextLight,
                        height: 1,
                      ),
                    ),
                    CurrencyIconWidget(size: 14, color: AppColors.cTextLight),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
