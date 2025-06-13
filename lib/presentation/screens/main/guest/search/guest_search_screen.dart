import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class GuestSearchScreen extends StatelessWidget {
  const GuestSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GuestSearchCubit>();

    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        titleSpacing: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded),
          style: IconButton.styleFrom(minimumSize: Size(40, 40)),
          onPressed: context.pop,
        ),
        title: Padding(
          padding: const EdgeInsets.only(right: 20),
          child: SearchInputWidget(
            hintText: context.strings.guestSearchHint,
            onSearch: (value) {
              // Search API Call
            },
          ),
        ),
      ),
      body: Column(
        children: [const _ResentSearchWidget(), _SearchListWidget()],
      ),
    );
  }
}

class _SearchListWidget extends StatelessWidget {
  const _SearchListWidget();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GuestSearchCubit>();


    return Container();
    /*return Expanded(
      flex: 8,
      child: ListView.builder(
        itemCount: cubit.searchHistory.value.length,
        itemBuilder: (context, index) {
          return _SearchItemWidget(
            item: cubit.searchHistory.value[index],
          );
        },
      ),
    );*/
  }
}

class _SearchItemWidget extends StatelessWidget {
  const _SearchItemWidget({required this.item});

  final Guest item;

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      child: Row(
        children: [
          Text(
            item.fullName,
            style: context.textStyles.textStyle14.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            item.status?.when(
                  toInvite: () => context.strings.toInvite,
                  invited: () => context.strings.invited,
                  declined: () => context.strings.declined,
                  attending: () => context.strings.attending,
                ) ??
                '',
            style: context.textStyles.textStyle14.copyWith(),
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
    final cubit = context.read<GuestSearchCubit>();

    return SizedBox(
      height: 100,
      child: Column(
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
          ValueListenableBuilder<List<String>>(
            valueListenable: cubit.resentSearch,
            builder: (context, terms, _) {
              return Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Wrap(
                    spacing: 10,
                    runSpacing: 8,
                    children: terms.reversed.map((term) {
                      return Chip(
                        label: Text(term),
                        backgroundColor: Colors.blue.shade50,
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
          ),
        ],
      ),
    );
  }
}
