import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class TabSupplierCategoryWidget extends BaseTabContainerWidget {
  const TabSupplierCategoryWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SupplierCubit>();

    return RefreshIndicator(
      key: cubit.categoryRefreshKey,
      onRefresh: () async => await cubit.getSuppliers(tab: SupplierTabs.category, refresh: true),
      child: BlocBuilder<SupplierCubit, SupplierState>(
        buildWhen: (_, state) => state.maybeWhen(
          loading: () => cubit.categories.value.isEmpty,
          refresh: () => false,
          orElse: () => true,
        ),
        builder: (context, state) {
          return state.maybeWhen(
            success: () => ValueListenableBuilder(
              valueListenable: cubit.categories,
              builder: (_, snapshot, _) {
                return ListView(
                  padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                  children: [
                    _CountsHeaderWidget(),
                    SizedBox(height: 16),
                    snapshot.isNotEmpty
                        ? _SupplierContentWidget(
                            items: snapshot,
                            onTap: (value) {
                              // Goto Details on Supplier Select
                            },
                            onSelect: (value, index) {
                              final index = snapshot.indexWhere(
                                (e) => e.groupName == value.groupName,
                              );

                              if (index >= 0) {
                                final data = [...snapshot]..[index] = value;
                                cubit.categories.value = data;
                                cubit.onUpdateCounter();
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
                    SizedBox(height: cubit.selection.value ? 80 : 70),
                  ],
                );
              },
            ),
            failed: (error) {
              return Center(
                child: NoDataFoundWidget(
                  image: AppImages.imgNoSupplierData,
                  title: context.strings.noSupplierTitle,
                  description: context.strings.noSupplierDescription,
                ),
              );
            },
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
          total: snapshot.total,
          items: List.generate(counts.length, (index) {
            return CountData(count: counts[index].count, name: counts[index].groupName);
          }),
        );
      },
    );
  }
}

class _SupplierContentWidget extends StatelessWidget {
  const _SupplierContentWidget({required this.items, required this.onTap, required this.onSelect});

  final List<SupplierGroup> items;
  final void Function(Supplier item) onTap;
  final void Function(SupplierGroup item, int index) onSelect;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SupplierCubit>();

    return ListView.separated(
      itemCount: items.length,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      separatorBuilder: (_, __) => SizedBox(height: 10),
      itemBuilder: (_, index) {
        final item = items[index];

        final icon = CategoryIcon.fromName(item.groupIcon);

        return ProfileBuilderWidget(
          builder: (context, data) {
            return CollapsibleSectionWidget(
              key: ValueKey(item.groupName),
              title: item.groupName.isNotEmpty ? item.groupName : context.strings.others,
              icon: Padding(
                padding: EdgeInsets.only(right: 10),
                child: icon != null
                    ? CategoryIconWidget(icon: icon)
                    : SvgPicture.asset(AppIcons.icCategory),
              ),
              count: '${item.count}',
              selectionWidget: cubit.selection.value
                  ? Padding(
                      padding: EdgeInsets.only(right: 10),
                      child: CheckboxWidget(
                        value: item.selected,
                        size: 20,
                        onChanged: (value) {
                          onSelect.call(item.toggleSelection(value), index);
                        },
                      ),
                    )
                  : SizedBox.shrink(),
              content: _SupplierWidget(
                items: item.suppliers,
                onTap: (value, i) {
                  if (cubit.selection.value) {
                    final items = [...item.suppliers]..[i] = value;
                    onSelect.call(item.copyWith(suppliers: items), index);
                  } else {
                    onTap.call(value);
                  }
                },
              ),
            );
          },
        );
      },
    );
  }
}

class _SupplierWidget extends StatelessWidget {
  const _SupplierWidget({required this.items, required this.onTap});

  final List<Supplier> items;
  final void Function(Supplier item, int index) onTap;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SupplierCubit>();

    return ListView.separated(
      itemCount: items.length,
      shrinkWrap: true,
      padding: EdgeInsets.only(left: 16, top: items.isNotEmpty ? 10 : 0),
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
          child: _SupplierInfoWidget(item: item, onSelect: (item) => onTap.call(item, index)),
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
                    item.status?.when(
                          identified: () => ColoredLabelWidget(
                            text: context.strings.identified,
                            background: Theme.of(context).primaryColor.withAlpha(80),
                            foreground: Theme.of(context).primaryColorDark,
                          ),
                          requested: () => ColoredLabelWidget(
                            text: context.strings.requested,
                            background: Theme.of(context).primaryColor.withAlpha(200),
                            foreground: Theme.of(context).primaryColorDark,
                          ),
                          rejected: () => ColoredLabelWidget(
                            text: context.strings.rejected,
                            background: Theme.of(context).primaryColor.withAlpha(120),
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
                SizedBox(height: (item.rating != Rating.none || item.isFavorite) ? 6 : 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      item.amount.toString(),
                      style: context.textStyles.textStyle14.copyWith(
                        color: AppColors.cTextLight,
                        height: 1,
                      ),
                    ),
                    CurrencyIconWidget(size: 14, color: AppColors.cTextLight),
                    Spacer(),
                    item.rating != Rating.none
                        ? ContainerWidget(
                            padding: EdgeInsets.fromLTRB(8, 2, 6, 2),
                            background: Theme.of(context).primaryColor.withAlpha(60),
                            child: Row(
                              children: [
                                Text(
                                  ratingToJson(item.rating).toString(),
                                  style: context.textStyles.textStyle12.copyWith(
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
                    ...item.isFavorite
                        ? [
                            SizedBox(width: 6),
                            ContainerWidget(
                              padding: EdgeInsets.symmetric(vertical: 2, horizontal: 2),
                              background: Theme.of(context).primaryColor.withAlpha(60),
                              child: SvgPicture.asset(AppIcons.icHeartFill, width: 12, height: 12),
                            ),
                          ]
                        : [],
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
