import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class TabSupplierCategoryWidget extends StatelessWidget {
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
            orElse: () => SizedBox.shrink(),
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
