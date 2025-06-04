import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class TabRelationshipWidget extends StatelessWidget {
  const TabRelationshipWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GuestsCubit>();

    return cubit.state.maybeWhen(
      success: () {
        return ValueListenableBuilder(
          valueListenable: cubit.relationship,
          builder: (_, snapshot, _) {
            return ListView(
              padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
              children: [
                GuestCounterWidget(
                  baseColor: AppColors.bluePrimary,
                  items: List.generate(snapshot.length, (index) {
                    return CountData(
                      guestCount: snapshot[index].count,
                      statusName: snapshot[index].groupValue.isNotEmpty
                          ? snapshot[index].groupValue
                          : context.strings.others,
                    );
                  }),
                ),
                SizedBox(height: 16),
                ListView.separated(
                  itemCount: snapshot.length,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  separatorBuilder: (_, __) => SizedBox(height: 16),
                  itemBuilder: (_, index) {
                    return CollapsibleSectionWidget(
                      title: snapshot[index].groupValue.isNotEmpty
                          ? snapshot[index].groupValue
                          : context.strings.others,
                      count: snapshot[index].count,
                      content: Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: _RelationshipListWidget(
                          items: snapshot[index].guests,
                          onTap: (item) {
                            cubit.onGuestDetails(context, id: item.id);
                          },
                        ),
                      ),
                    );
                  },
                ),
              ],
            );
          },
        );
      },
      failed: (error) {
        return NoDataFoundWidget(
          image: AppIcons.icNoGuestData,
          title: context.strings.noGuestTitle,
          description: context.strings.noGuestDescription,
        );
      },
      orElse: () => Center(child: LoadingWidget()),
    );
  }
}

class _RelationshipListWidget extends StatelessWidget {
  const _RelationshipListWidget({required this.items, required this.onTap});

  final List<Guest> items;
  final void Function(Guest item) onTap;

  @override
  Widget build(BuildContext context) {
    return BorderedContainerWidget(
      child: ListView.separated(
        itemCount: items.length,
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        separatorBuilder: (context, inex) {
          return Divider(height: 10, color: Colors.transparent);
        },
        itemBuilder: (context, index) {
          return InkWell(
            splashColor: Colors.transparent,
            onTap: () => onTap.call(items[index]),
            child: _GuestInfoWidget(item: items[index]),
          );
        },
      ),
    );
  }
}

class _GuestInfoWidget extends StatelessWidget {
  const _GuestInfoWidget({required this.item});

  final Guest item;

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.fullName,
                style: context.textStyles.textStyle14.copyWith(
                  fontWeight: FontWeight.w500,
                  height: 1,
                ),
              ),
              ...item.relationship != null
                  ? [
                      SizedBox(height: 8),
                      Text(
                        item.relationship?.name ?? '',
                        style: context.textStyles.textStyle12.copyWith(
                          height: 1,
                        ),
                      ),
                    ]
                  : [],
            ],
          ),
          Spacer(),
          ContainerWidget(
            background: AppColors.bluePrimary,
            padding: EdgeInsets.symmetric(vertical: 4, horizontal: 10),
            child: Text(
              item.status?.localizedValue(context) ?? '',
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
