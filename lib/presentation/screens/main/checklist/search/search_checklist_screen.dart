import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:perfect_wedding_planner/index.dart';

class SearchChecklistScreen extends StatelessWidget {
  const SearchChecklistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const _SearchChecklistWidget()),
      body: Column(
        children: [
          const _ResentSearchWidget(),
          BlocBuilder<SearchChecklistCubit, SearchChecklistState>(
            builder: (context, state) {
              return state.maybeWhen(
                loading: () => Center(child: LoadingWidget()),
                success: (items) =>
                    _ChecklistsWidget(items: items, onTap: (item, index) {}),
                orElse: () => const SizedBox.shrink(),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _SearchChecklistWidget extends StatelessWidget {
  const _SearchChecklistWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SearchChecklistCubit>();

    return InputTextWidget(
      controller: cubit.search,
      onChanged: (value) {},
      hintText: context.strings.search,
      prefixIcon: Icon(Icons.search),
      textInputAction: TextInputAction.next,
    );
  }
}

class _ChecklistsWidget extends StatelessWidget {
  const _ChecklistsWidget({required this.items, required this.onTap});

  final List<Checklist> items;
  final void Function(Checklist item, int index) onTap;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ChecklistCubit>();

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
          child: _ChecklistTaskWidget(
            item: item,
            onSelect: (item) => onTap.call(item, index),
          ),
        );
      },
    );
  }
}

class _ChecklistTaskWidget extends StatelessWidget {
  const _ChecklistTaskWidget({required this.item, required this.onSelect});

  final Checklist item;
  final void Function(Checklist item) onSelect;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ChecklistCubit>();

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
                Text(
                  item.title,
                  style: context.textStyles.textStyle14.copyWith(
                    fontWeight: FontWeight.w500,
                    height: 1,
                  ),
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Text(
                      item.dueDate?.todMMMYyyy() ?? '',
                      style: context.textStyles.textStyle14.copyWith(
                        color: AppColors.cTextLight,
                        height: 1,
                      ),
                    ),
                    SizedBox(width: 5),
                    item.assign != null
                        ? ShortNameWidget(name: item.assign?.name ?? '')
                        : SizedBox.shrink(),
                    Spacer(),
                    item.priority.when(
                      low: () => SizedBox.shrink(),
                      medium: () => SizedBox.shrink(),
                      high: () {
                        return SvgPicture.asset(
                          AppIcons.icFlag,
                          height: 20,
                          width: 20,
                        );
                      },
                    ),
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

class _ResentSearchWidget extends StatelessWidget {
  const _ResentSearchWidget();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
            context.strings.recentSearch,
            style: context.textStyles.textStyle16.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        _ResentSearchDataWidget(),
      ],
    );
  }
}

class _ResentSearchDataWidget extends StatelessWidget {
  const _ResentSearchDataWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SearchChecklistCubit>();

    return ValueListenableBuilder<List<String>>(
      valueListenable: cubit.recentHistory,
      builder: (context, items, _) {
        return Expanded(
          flex: 2,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Wrap(
              spacing: 10,
              runSpacing: 8,
              children: items.reversed.map((recent) {
                return Chip(
                  label: Text(recent),
                  backgroundColor: Colors.green.shade50,
                  labelStyle: const TextStyle(color: Colors.black87),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                );
              }).toList(),
            ),
          ),
        );
      },
    );
  }
}
