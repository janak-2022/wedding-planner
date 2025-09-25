import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class SupplierScreen extends StatefulWidget {
  const SupplierScreen({super.key});

  @override
  State<SupplierScreen> createState() => _SupplierScreenState();
}

class _SupplierScreenState extends State<SupplierScreen>
    with SingleTickerProviderStateMixin {
  TabController? _tabController;

  final _tabKeys = List.generate(2, (_) => GlobalKey());
  final GlobalKey _fabKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    context.read<SupplierCubit>().init();
  }

  Future<void> _onMenuChanged(BuildContext context, MenuType type) async {
    final cubit = context.read<SupplierCubit>();
    switch (type) {
      case MenuType.sortFilter:
        cubit.openSortFilterDialog(context);
        break;
      case MenuType.analytics:
        SupplierAnalyticsRoutes().push<void>(context);
        break;
      case MenuType.select:
        cubit.selection.value = true;
        MoveDeleteAlertManager.instance.showMoveDeleteDialog(
          context,
          onActionSelected: (action) {
            if (action == context.strings.moveToButton) {
              if (cubit.getSupplierIds().isNotEmpty) {
                cubit.onMoveSuppliers(context);
              } else {
                context.strings.erMoveSupplierSelect.showToast();
              }
            } else if (action == context.strings.delete) {
              if (cubit.getSupplierIds().isNotEmpty) {
                cubit.onDeleteSuppliers(context);
              } else {
                context.strings.erDeleteSupplierSelect.showToast();
              }
            }
          },
        );
        break;
      case MenuType.search:
        SearchSupplierRoute().push<bool>(context);
        break;
      case MenuType.export:
        final result = await showExportFileAlert(context);
        if (result != null) {
          cubit.onExportSuppliers(context, result);
        }
        break;
      default:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SupplierCubit>();

    final tabs = SupplierTabs.values;

    final descriptions = [
      context.strings.tutorialSupplierStatus,
      context.strings.tutorialSupplierCategory,
    ];

    return ShowCaseWrapper(
      tag: ScreenTag.supplier,
      steps: [..._tabKeys, _fabKey],
      builder: (context, controller) {
        return ValueListenableBuilder(
          valueListenable: cubit.selection,
          builder: (context, snapshot, _) {
            return ValueListenableBuilder(
              valueListenable: cubit.count,
              builder: (context, count, child) {
                return ScaffoldWidget(
                  drawer: DrawerMenuWidget(context, theme: ThemeType.orange),
                  appBar: AppBarWidget(
                    title: snapshot
                        ? '${context.strings.selected} ($count)'
                        : context.strings.supplier,
                    automaticallyDrawer: true,
                    onFilter: snapshot
                        ? null
                        : (type) => _onMenuChanged(context, type),
                    onClose: !snapshot ? null : () => cubit.onClearSelection(),
                  ),
                  floatingActionButton: snapshot
                      ? null
                      : CircleShowCase(
                          showcaseKey: _fabKey,
                          title: context.strings.tutorialSupplierAddTitle,
                          description:
                              context.strings.tutorialSupplierAddMessage,
                          controller: controller,
                          child: FloatingActionButton(
                            child: const Icon(Icons.add),
                            heroTag: context.strings.supplier,
                            onPressed: () => cubit.onCreateSupplierTap(context),
                          ),
                        ),
                  body: Column(
                    children: [
                      BlocBuilder<SupplierCubit, SupplierState>(
                        builder: (context, state) {
                          return Container(
                            height: kToolbarHeight - 15,
                            decoration: BoxDecoration(
                              color: AppColors.cTabBackground,
                            ),
                            child: TabBar(
                              controller: _tabController,
                              tabAlignment: TabAlignment.fill,
                              tabs: List.generate(tabs.length, (index) {
                                return index == 0 || index == 1
                                    ? RectShowcaseWidget(
                                        showcaseKey: index == 0
                                            ? _tabKeys.first
                                            : _tabKeys.last,
                                        title: tabs[index].localizedValue(
                                          context,
                                        ),
                                        description: index == 0
                                            ? descriptions.first
                                            : descriptions.last,
                                        controller: controller,
                                        child: Tab(
                                          text: tabs[index].localizedValue(
                                            context,
                                          ),
                                        ),
                                      )
                                    : Tab(
                                        text: tabs[index].localizedValue(
                                          context,
                                        ),
                                      );
                              }),
                              onTap: (index) {
                                if (state.isLoading) {
                                  _tabController?.index =
                                      _tabController?.previousIndex ?? 0;
                                } else {
                                  if (cubit.tab.value != tabs[index]) {
                                    cubit.tab.value = tabs[index];
                                    cubit.onUpdateCounter();
                                  }
                                }
                              },
                            ),
                          );
                        },
                      ),
                      _SupplierFilterWidget(),
                      Expanded(
                        child: TabBarView(
                          controller: _tabController,
                          physics: const NeverScrollableScrollPhysics(),
                          children: [
                            TabSupplierStatusWidget(),
                            TabSupplierCategoryWidget(),
                            TabSupplierFavouriteWidget(),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}

class _SupplierFilterWidget extends StatelessWidget {
  const _SupplierFilterWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SupplierCubit>();

    return ValueListenableBuilder(
      valueListenable: cubit.filter,
      builder: (context, snapshot, _) {
        return snapshot.filtered
            ? Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                child: Row(
                  children: [
                    InkWell(
                      splashColor: Colors.transparent,
                      child: FilterIconWidget(),
                      onTap: () => cubit.openSortFilterDialog(context),
                    ),
                    SizedBox(width: 10),
                    Expanded(child: _SupplierFiltersWidget(data: snapshot)),
                  ],
                ),
              )
            : SizedBox.shrink();
      },
    );
  }
}

class _SupplierFiltersWidget extends StatelessWidget {
  const _SupplierFiltersWidget({required this.data});

  final SupplierFilterData data;

  void _onFilterUpdated(BuildContext context, SupplierFilterData data) {
    final cubit = context.read<SupplierCubit>();
    cubit.filter.value = data;
    cubit.onRefresh();
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> filters = [];

    if (data.sortBy != null) {
      filters.add(
        FilterItemWidget(
          text: data.sortBy!.name,
          onRemove: () {
            _onFilterUpdated(context, data.copyWith(sortBy: null));
          },
        ),
      );
    }

    if (data.status != null) {
      filters.add(
        FilterItemWidget(
          text: data.status!.localizedValue(context),
          onRemove: () {
            _onFilterUpdated(context, data.copyWith(status: null));
          },
        ),
      );
    }

    if (data.payment != null) {
      filters.add(
        FilterItemWidget(
          text: data.payment!.when(
            noPayment: () => context.strings.noPayment,
            partialPayment: () => context.strings.partial,
            fullPayment: () => context.strings.fullPayment,
          ),
          onRemove: () {
            _onFilterUpdated(context, data.copyWith(payment: null));
          },
        ),
      );
    }

    if (data.category != null) {
      filters.add(
        FilterItemWidget(
          text: data.category!.name,
          onRemove: () {
            _onFilterUpdated(context, data.copyWith(category: null));
          },
        ),
      );
    }

    if (data.price != Constants.budget) {
      filters.add(
        FilterItemWidget(
          text:
          '${context.strings.budget}: ${data.price.min} - ${data.price.max}',
          onRemove: () {
            _onFilterUpdated(
              context,
              data.copyWith(price: Constants.budget),
            );
          },
        ),
      );
    }

    if (data.rating != Constants.rating) {
      filters.add(
        FilterItemWidget(
          text:
          '${context.strings.rating}: ${data.rating.min} - ${data.rating.max}',
          onRemove: () {
            _onFilterUpdated(
              context,
              data.copyWith(rating: Constants.rating),
            );
          },
        ),
      );
    }

    return filters.isNotEmpty
        ? SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(children: filters),
          )
        : const SizedBox.shrink();
  }
}
