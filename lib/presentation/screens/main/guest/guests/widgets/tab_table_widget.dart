import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class TabTableWidget extends StatelessWidget {
  const TabTableWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GuestsCubit>();
    return cubit.state.maybeWhen(
      success: () {
        return ValueListenableBuilder(
          valueListenable: cubit.table,
          builder: (context, snapshot, child) {
            return ListView(
              padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
              children: [
                GuestCounterWidget(
                  baseColor: AppColors.bluePrimary,
                  items: List.generate(snapshot.length, (index) {
                    return CountData(
                      guestCount: snapshot[index].count,
                      statusName: snapshot[index].groupValue.capitalizeFirst(),
                    );
                  }),
                ),
              ],
            );
          },
        );
      },
      orElse: () => Center(child: LoadingWidget()),
    );
    /*return BlocBuilder<GuestsCubit, GuestsState>(
      builder: (context, state) {
        return state.maybeWhen(
          success: (items) {
            return ListView(
              padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
              children: [
                GuestCounterWidget(
                  baseColor: AppColors.bluePrimary,
                  items: [
                    CountData(
                      guestCount: 20,
                      statusName: context.strings.allocatedFully,
                    ),
                    CountData(
                      guestCount: 13,
                      statusName: context.strings.partiallyFilled,
                    ),
                    CountData(
                      guestCount: 0,
                      statusName: context.strings.notAllocated,
                    ),
                  ],
                ),
                SizedBox(height: 16),
                CollapsibleSectionWidget(
                  title: context.strings.notAllocated,
                  count: 0,
                  content: _TableListWidget(count: 0),
                ),
                SizedBox(height: 16),
                CollapsibleSectionWidget(
                  title: context.strings.partiallyFilled,
                  count: 13,
                  content: _TableListWidget(count: 13),
                ),
                SizedBox(height: 16),
                CollapsibleSectionWidget(
                  title: context.strings.allocatedFully,
                  count: 20,
                  content: _TableListWidget(count: 20),
                ),
              ],
            );
          },
          orElse: () => Center(child: LoadingWidget()),
        );
      },
    );*/
  }
}

class _TableListWidget extends StatelessWidget {
  const _TableListWidget({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return count > 0
        ? ListView.separated(
            itemCount: count,
            shrinkWrap: true,
            padding: EdgeInsets.only(top: 10),
            physics: NeverScrollableScrollPhysics(),
            separatorBuilder: (context, inex) {
              return Divider(height: 10, color: Colors.transparent);
            },
            itemBuilder: (context, index) {
              return CollapsibleWidget(
                title: (snapshot) => _TableInfoWidget(expanded: snapshot),
                content: _TableContentWidget(),
              );
            },
          )
        : SizedBox.shrink();
  }
}

class _TableInfoWidget extends StatelessWidget {
  const _TableInfoWidget({required this.expanded});

  final bool expanded;

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Table 20',
                style: context.textStyles.textStyle14.copyWith(
                  fontWeight: FontWeight.w500,
                  height: 1,
                ),
              ),
              SizedBox(height: 8),
              Text(
                '02/24',
                style: context.textStyles.textStyle12.copyWith(
                  fontWeight: FontWeight.w500,
                  color: AppColors.cTextBlue,
                  height: 1,
                ),
              ),
            ],
          ),
          Spacer(),
          Transform.rotate(
            angle: expanded ? math.pi / 2 : -math.pi / 2,
            child: Icon(
              Icons.arrow_back_ios_new_rounded,
              size: 16,
              color: AppColors.cInputIcon,
            ),
          ),
        ],
      ),
    );
  }
}

class _TableContentWidget extends StatelessWidget {
  const _TableContentWidget();

  @override
  Widget build(BuildContext context) {
    return BorderedContainerWidget(
      child: Column(
        children: [
          _TableDetailWidget(),
          SizedBox(height: 10),
          _TableDetailWidget(),
          SizedBox(height: 10),
          _TableDetailWidget(),
        ],
      ),
    );
  }
}

class _TableDetailWidget extends StatelessWidget {
  const _TableDetailWidget();

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Thomas Fischer',
                style: context.textStyles.textStyle14.copyWith(
                  fontWeight: FontWeight.w500,
                  height: 1,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Bride Family',
                style: context.textStyles.textStyle12.copyWith(height: 1),
              ),
            ],
          ),
          Spacer(),
          ContainerWidget(
            background: AppColors.bluePrimary,
            padding: EdgeInsets.symmetric(vertical: 4, horizontal: 10),
            child: Text(
              'Attending',
              style: context.textStyles.textStyle10.copyWith(
                fontWeight: FontWeight.w500,
                color: Colors.white,
                height: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
