import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class TabMenuWidget extends StatelessWidget {
  const TabMenuWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GuestsCubit>();
    return cubit.state.maybeWhen(
      success: () {
        return ValueListenableBuilder(
          valueListenable: cubit.menu,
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
                      guestCount: 29,
                      statusName: context.strings.nonVeg,
                    ),
                    CountData(guestCount: 4, statusName: context.strings.veg),
                  ],
                ),
                SizedBox(height: 16),
                CollapsibleSectionWidget(
                  title: context.strings.nonVeg,
                  count: 29,
                  content: _MenuListWidget(count: 29),
                ),
                SizedBox(height: 16),
                CollapsibleSectionWidget(
                  title: context.strings.veg,
                  count: 4,
                  content: _MenuListWidget(count: 13),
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

class _MenuListWidget extends StatelessWidget {
  const _MenuListWidget({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: count,
      shrinkWrap: true,
      padding: EdgeInsets.only(top: 10),
      physics: NeverScrollableScrollPhysics(),
      separatorBuilder: (context, inex) {
        return Divider(height: 10, color: Colors.transparent);
      },
      itemBuilder: (context, index) {
        return _GuestInfoWidget();
      },
    );
  }
}

class _GuestInfoWidget extends StatelessWidget {
  const _GuestInfoWidget();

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
